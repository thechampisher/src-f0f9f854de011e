package androidx.media3.effect;

import androidx.media3.common.GlObjectsProvider;
import androidx.media3.common.GlTextureInfo;
import androidx.media3.common.VideoCompositorSettings;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Size;
import androidx.media3.common.util.ThrowingRunnable;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.ImmutableMap;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
final class DefaultGlTextureFrameCompositingProcessor implements AutoCloseable {
    private final CompositorGlProgram compositorGlProgram;
    private final GlTextureFrameConsumer downstreamConsumer;
    private final Consumer<VideoFrameProcessingException> errorConsumer;
    private final Executor glExecutor;
    private final GlObjectsProvider glObjectsProvider;
    private boolean inputStreamEnded;
    private final Object lock = new Object();
    private final TexturePool outputTexturePool;
    private GlTextureFrame pendingOutputFrame;
    private Executor pendingWakeupExecutor;
    private Runnable pendingWakeupListener;

    public interface CompositorGlProgram {
        void drawFrame(List<GlCompositionFrame> list, GlTextureInfo glTextureInfo) throws VideoFrameProcessingException, GlUtil.GlException;

        void release() throws VideoFrameProcessingException;
    }

    public DefaultGlTextureFrameCompositingProcessor(GlObjectsProvider glObjectsProvider, TexturePool texturePool, Consumer<VideoFrameProcessingException> consumer, CompositorGlProgram compositorGlProgram, Executor executor, GlTextureFrameConsumer glTextureFrameConsumer) {
        this.glObjectsProvider = glObjectsProvider;
        this.outputTexturePool = texturePool;
        this.errorConsumer = consumer;
        this.compositorGlProgram = compositorGlProgram;
        this.glExecutor = executor;
        this.downstreamConsumer = glTextureFrameConsumer;
    }

    /* JADX WARN: Code duplicated, block: B:42:0x0132 A[Catch: all -> 0x0128, TRY_ENTER, TryCatch #4 {all -> 0x0128, blocks: (B:20:0x00a4, B:21:0x00b9, B:42:0x0132, B:43:0x0137, B:44:0x013b), top: B:59:0x00a4 }] */
    public boolean queue(List<GlTextureFrame> list, Executor executor, Runnable runnable) throws VideoFrameProcessingException {
        GlTextureInfo glTextureInfoUseTexture;
        Preconditions.checkArgument(!list.isEmpty());
        int i = 0;
        if (this.pendingOutputFrame != null || (list.size() > 1 && this.outputTexturePool.isConfigured() && this.outputTexturePool.freeTextureCount() == 0)) {
            synchronized (this.lock) {
                this.pendingWakeupListener = runnable;
                this.pendingWakeupExecutor = executor;
            }
            return false;
        }
        this.inputStreamEnded = false;
        if (list.size() == 1) {
            return this.downstreamConsumer.queue(list.get(0), executor, runnable);
        }
        GlTextureFrame glTextureFrame = list.get(0);
        VideoCompositorSettings videoCompositorSettings = (VideoCompositorSettings) Preconditions.checkNotNull(glTextureFrame.getMetadata().get(DefaultGlFrameProcessor.KEY_COMPOSITOR_SETTINGS));
        ImmutableList.Builder builder = new ImmutableList.Builder();
        ImmutableList.Builder builder2 = new ImmutableList.Builder();
        long j = glTextureFrame.presentationTimeUs;
        for (int i2 = 0; i2 < list.size(); i2++) {
            GlTextureFrame glTextureFrame2 = list.get(i2);
            GlTextureInfo glTextureInfo = glTextureFrame2.glTextureInfo;
            builder.add(new GlCompositionFrame(glTextureInfo, videoCompositorSettings.getOverlaySettings(((Integer) Preconditions.checkNotNull(glTextureFrame2.getMetadata().get(DefaultGlFrameProcessor.KEY_COMPOSITION_SEQUENCE_INDEX))).intValue(), j)));
            builder2.add(new Size(glTextureInfo.width, glTextureInfo.height));
        }
        Size outputSize = videoCompositorSettings.getOutputSize(builder2.build());
        try {
            try {
                this.outputTexturePool.ensureConfigured(this.glObjectsProvider, outputSize.getWidth(), outputSize.getHeight());
                glTextureInfoUseTexture = this.outputTexturePool.useTexture();
                try {
                    ((CompositorGlProgram) Preconditions.checkNotNull(this.compositorGlProgram)).drawFrame(builder.build(), glTextureInfoUseTexture);
                    this.pendingOutputFrame = new GlTextureFrame.Builder(glTextureInfoUseTexture, this.glExecutor, new Consumer() { // from class: androidx.media3.effect.DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda4
                        @Override // androidx.media3.common.util.Consumer
                        public final void accept(Object obj) {
                            this.f$0.m9492xf4454f68((GlTextureInfo) obj);
                        }
                    }).setPresentationTimeUs(j).setMetadata(stripKeys(glTextureFrame.getMetadata(), DefaultGlFrameProcessor.KEY_COMPOSITION_SEQUENCE_INDEX, DefaultGlFrameProcessor.KEY_COMPOSITOR_SETTINGS)).setFormat(glTextureFrame.format.buildUpon().setWidth(glTextureInfoUseTexture.width).setHeight(glTextureInfoUseTexture.height).build()).build();
                    while (i < list.size()) {
                        list.get(i).release(null);
                        i++;
                    }
                    tryQueueToDownstream();
                    return true;
                } catch (VideoFrameProcessingException e) {
                    e = e;
                    if (glTextureInfoUseTexture != null) {
                        this.outputTexturePool.freeTexture(glTextureInfoUseTexture);
                    }
                    throw VideoFrameProcessingException.from(e);
                } catch (GlUtil.GlException e2) {
                    e = e2;
                    if (glTextureInfoUseTexture != null) {
                        this.outputTexturePool.freeTexture(glTextureInfoUseTexture);
                    }
                    throw VideoFrameProcessingException.from(e);
                } catch (RuntimeException e3) {
                    e = e3;
                    if (glTextureInfoUseTexture != null) {
                        this.outputTexturePool.freeTexture(glTextureInfoUseTexture);
                    }
                    throw VideoFrameProcessingException.from(e);
                }
            } catch (Throwable th) {
                while (i < list.size()) {
                    list.get(i).release(null);
                    i++;
                }
                throw th;
            }
        } catch (VideoFrameProcessingException | GlUtil.GlException | RuntimeException e4) {
            e = e4;
            glTextureInfoUseTexture = null;
        }
    }

    /* JADX INFO: renamed from: lambda$queue$0$androidx-media3-effect-DefaultGlTextureFrameCompositingProcessor, reason: not valid java name */
    /* synthetic */ void m9492xf4454f68(GlTextureInfo glTextureInfo) {
        try {
            this.outputTexturePool.freeTexture(glTextureInfo);
            maybeInvokeWakeupListener();
        } catch (RuntimeException e) {
            this.errorConsumer.accept(VideoFrameProcessingException.from(e));
        }
    }

    public void signalEndOfStream() {
        this.inputStreamEnded = true;
        if (this.pendingOutputFrame == null) {
            this.downstreamConsumer.signalEndOfStream();
        }
    }

    @Override // java.lang.AutoCloseable
    public void close() throws VideoFrameProcessingException {
        this.inputStreamEnded = false;
        final CompositorGlProgram compositorGlProgram = this.compositorGlProgram;
        Objects.requireNonNull(compositorGlProgram);
        final TexturePool texturePool = this.outputTexturePool;
        Objects.requireNonNull(texturePool);
        FrameProcessorUtils.runAllAndAccumulateExceptions(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda0
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws VideoFrameProcessingException {
                compositorGlProgram.release();
            }
        }, new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda1
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws Exception {
                this.f$0.m9490x97f64d40();
            }
        }, new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda2
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws GlUtil.GlException {
                texturePool.deleteAllTextures();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$close$1$androidx-media3-effect-DefaultGlTextureFrameCompositingProcessor, reason: not valid java name */
    /* synthetic */ void m9490x97f64d40() throws Exception {
        GlTextureFrame glTextureFrame = this.pendingOutputFrame;
        if (glTextureFrame != null) {
            glTextureFrame.release(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tryQueueToDownstream() {
        GlTextureFrame glTextureFrame = this.pendingOutputFrame;
        if (glTextureFrame == null) {
            return;
        }
        try {
            if (this.downstreamConsumer.queue(glTextureFrame, this.glExecutor, new Runnable() { // from class: androidx.media3.effect.DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.tryQueueToDownstream();
                }
            })) {
                this.pendingOutputFrame = null;
                maybeInvokeWakeupListener();
                if (this.inputStreamEnded) {
                    this.downstreamConsumer.signalEndOfStream();
                }
            }
        } catch (VideoFrameProcessingException | RuntimeException e) {
            GlTextureFrame glTextureFrame2 = this.pendingOutputFrame;
            if (glTextureFrame2 != null) {
                glTextureFrame2.release(null);
                this.pendingOutputFrame = null;
            }
            this.errorConsumer.accept(VideoFrameProcessingException.from(e));
        }
    }

    private void maybeInvokeWakeupListener() {
        Executor executor;
        synchronized (this.lock) {
            final Runnable runnable = this.pendingWakeupListener;
            if (runnable != null && (executor = this.pendingWakeupExecutor) != null) {
                this.pendingWakeupListener = null;
                this.pendingWakeupExecutor = null;
                executor.execute(new Runnable() { // from class: androidx.media3.effect.DefaultGlTextureFrameCompositingProcessor$$ExternalSyntheticLambda5
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m9491x3e2ca0c4(runnable);
                    }
                });
            }
        }
    }

    /* JADX INFO: renamed from: lambda$maybeInvokeWakeupListener$2$androidx-media3-effect-DefaultGlTextureFrameCompositingProcessor, reason: not valid java name */
    /* synthetic */ void m9491x3e2ca0c4(Runnable runnable) {
        try {
            runnable.run();
        } catch (RuntimeException e) {
            this.errorConsumer.accept(VideoFrameProcessingException.from(e));
        }
    }

    private static ImmutableMap<String, Object> stripKeys(Map<String, Object> map, String... strArr) {
        HashMap map2 = new HashMap(map);
        for (String str : strArr) {
            map2.remove(str);
        }
        return ImmutableMap.copyOf((Map) map2);
    }
}
