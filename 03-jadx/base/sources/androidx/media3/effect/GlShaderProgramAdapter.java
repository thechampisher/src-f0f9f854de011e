package androidx.media3.effect;

import androidx.media3.common.Format;
import androidx.media3.common.GlObjectsProvider;
import androidx.media3.common.GlTextureInfo;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableMap;
import com.google.common.util.concurrent.MoreExecutors;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;
import java.util.Queue;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
final class GlShaderProgramAdapter implements GlTextureFrameConsumer.GlTextureFrameProcessor, GlShaderProgram.InputListener, GlShaderProgram.OutputListener {
    private Format currentFormat;
    private int currentStreamDiscontinuityNumber;
    private GlTextureFrameConsumer downstreamConsumer;
    private final Consumer<VideoFrameProcessingException> errorConsumer;
    private final Executor glExecutor;
    private final GlObjectsProvider glObjectsProvider;
    private final GlShaderProgram glShaderProgram;
    private final Map<Integer, GlTextureFrame> inFlightFrames;
    private boolean inputStreamEnded;
    private ImmutableMap<String, Object> lastQueuedMetadata;
    private final Queue<GlTextureFrame> pendingOutputFrames;
    private Executor pendingWakeupExecutor;
    private Runnable pendingWakeupListener;
    private boolean receivedEosSignal;
    private int shaderInputCapacity;

    public GlShaderProgramAdapter(GlShaderProgram glShaderProgram, GlObjectsProvider glObjectsProvider, Executor executor, final Consumer<VideoFrameProcessingException> consumer) {
        this.glShaderProgram = glShaderProgram;
        this.glObjectsProvider = glObjectsProvider;
        this.glExecutor = executor;
        this.errorConsumer = consumer;
        glShaderProgram.setInputListener(this);
        glShaderProgram.setOutputListener(this);
        Executor executorDirectExecutor = MoreExecutors.directExecutor();
        Objects.requireNonNull(consumer);
        glShaderProgram.setErrorListener(executorDirectExecutor, new GlShaderProgram.ErrorListener() { // from class: androidx.media3.effect.GlShaderProgramAdapter$$ExternalSyntheticLambda0
            @Override // androidx.media3.effect.GlShaderProgram.ErrorListener
            public final void onError(VideoFrameProcessingException videoFrameProcessingException) {
                consumer.accept(videoFrameProcessingException);
            }
        });
        this.inFlightFrames = new HashMap();
        this.pendingOutputFrames = new ArrayDeque();
        this.currentStreamDiscontinuityNumber = -1;
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer.GlTextureFrameProcessor
    public void setOutput(GlTextureFrameConsumer glTextureFrameConsumer) {
        Preconditions.checkState(this.inFlightFrames.isEmpty());
        this.downstreamConsumer = glTextureFrameConsumer;
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer
    public boolean queue(GlTextureFrame glTextureFrame, Executor executor, Runnable runnable) {
        Preconditions.checkArgument(!Objects.equals(executor, MoreExecutors.directExecutor()), "wakeupListener must not be executed on a direct executor");
        int iIntValue = ((Integer) glTextureFrame.getMetadata().getOrDefault(DefaultGlFrameProcessor.KEY_FRAME_DISCONTINUITY_NUMBER, -1)).intValue();
        if (iIntValue != -1) {
            int i = this.currentStreamDiscontinuityNumber;
            if (i > iIntValue) {
                glTextureFrame.release(null);
                return true;
            }
            if (i < iIntValue) {
                flushInternal();
                this.currentStreamDiscontinuityNumber = iIntValue;
            }
        }
        if (this.currentFormat == null) {
            this.currentFormat = glTextureFrame.format;
            this.inputStreamEnded = false;
        }
        if (!glTextureFrame.format.equals(this.currentFormat)) {
            this.pendingWakeupListener = runnable;
            this.pendingWakeupExecutor = executor;
            if (!this.inputStreamEnded) {
                this.inputStreamEnded = true;
                this.glShaderProgram.signalEndOfCurrentInputStream();
            }
            return false;
        }
        int i2 = this.shaderInputCapacity;
        if (i2 > 0) {
            this.shaderInputCapacity = i2 - 1;
            this.inFlightFrames.put(Integer.valueOf(glTextureFrame.glTextureInfo.texId), glTextureFrame);
            this.lastQueuedMetadata = glTextureFrame.getMetadata();
            this.glShaderProgram.queueInputFrame(this.glObjectsProvider, glTextureFrame.glTextureInfo, glTextureFrame.presentationTimeUs);
            return true;
        }
        this.pendingWakeupListener = runnable;
        this.pendingWakeupExecutor = executor;
        return false;
    }

    @Override // androidx.media3.effect.GlShaderProgram.InputListener
    public void onReadyToAcceptInputFrame() {
        this.shaderInputCapacity++;
        maybeInvokePendingWakeupListener();
    }

    @Override // androidx.media3.effect.GlShaderProgram.InputListener
    public void onInputFrameProcessed(GlTextureInfo glTextureInfo) {
        ((GlTextureFrame) Preconditions.checkNotNull(this.inFlightFrames.remove(Integer.valueOf(glTextureInfo.texId)))).release(null);
    }

    @Override // androidx.media3.effect.GlShaderProgram.OutputListener
    public void onOutputFrameAvailable(GlTextureInfo glTextureInfo, long j) {
        Format format = (Format) Preconditions.checkNotNull(this.currentFormat);
        Executor executorDirectExecutor = MoreExecutors.directExecutor();
        final GlShaderProgram glShaderProgram = this.glShaderProgram;
        Objects.requireNonNull(glShaderProgram);
        this.pendingOutputFrames.add(new GlTextureFrame.Builder(glTextureInfo, executorDirectExecutor, new Consumer() { // from class: androidx.media3.effect.GlShaderProgramAdapter$$ExternalSyntheticLambda2
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                glShaderProgram.releaseOutputFrame((GlTextureInfo) obj);
            }
        }).setPresentationTimeUs(j).setFormat(format.buildUpon().setWidth(glTextureInfo.width).setHeight(glTextureInfo.height).build()).setMetadata((Map) Preconditions.checkNotNull(this.lastQueuedMetadata)).build());
        tryQueueFramesDownstream();
    }

    @Override // androidx.media3.effect.GlShaderProgram.OutputListener
    public void onCurrentOutputStreamEnded() {
        GlTextureFrameConsumer glTextureFrameConsumer;
        this.receivedEosSignal = true;
        this.currentFormat = null;
        if (this.pendingOutputFrames.isEmpty() && (glTextureFrameConsumer = this.downstreamConsumer) != null) {
            glTextureFrameConsumer.signalEndOfStream();
        }
        maybeInvokePendingWakeupListener();
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer
    public void signalEndOfStream() {
        if (this.inputStreamEnded) {
            return;
        }
        this.glShaderProgram.signalEndOfCurrentInputStream();
        this.inputStreamEnded = true;
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer, java.lang.AutoCloseable
    public void close() throws VideoFrameProcessingException {
        try {
            this.glShaderProgram.release();
        } finally {
            releasePendingFrames();
            this.receivedEosSignal = false;
        }
    }

    private void maybeInvokePendingWakeupListener() {
        Executor executor;
        final Runnable runnable = this.pendingWakeupListener;
        if (runnable == null || (executor = this.pendingWakeupExecutor) == null) {
            return;
        }
        this.pendingWakeupListener = null;
        this.pendingWakeupExecutor = null;
        executor.execute(new Runnable() { // from class: androidx.media3.effect.GlShaderProgramAdapter$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9551x2bdc8746(runnable);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$maybeInvokePendingWakeupListener$0$androidx-media3-effect-GlShaderProgramAdapter, reason: not valid java name */
    /* synthetic */ void m9551x2bdc8746(Runnable runnable) {
        try {
            runnable.run();
        } catch (RuntimeException e) {
            this.errorConsumer.accept(VideoFrameProcessingException.from(e));
        }
    }

    private void flushInternal() {
        this.shaderInputCapacity = 0;
        releasePendingFrames();
        this.glShaderProgram.flush();
        this.receivedEosSignal = false;
    }

    private void releasePendingFrames() {
        if (!this.inFlightFrames.isEmpty()) {
            Iterator<GlTextureFrame> it = this.inFlightFrames.values().iterator();
            while (it.hasNext()) {
                it.next().release(null);
            }
            this.inFlightFrames.clear();
        }
        while (!this.pendingOutputFrames.isEmpty()) {
            this.pendingOutputFrames.remove().release(null);
        }
        this.pendingWakeupListener = null;
        this.pendingWakeupExecutor = null;
        this.currentFormat = null;
        this.inputStreamEnded = false;
        this.lastQueuedMetadata = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tryQueueFramesDownstream() {
        GlTextureFrameConsumer glTextureFrameConsumer;
        Preconditions.checkNotNull(this.downstreamConsumer);
        while (!this.pendingOutputFrames.isEmpty()) {
            try {
                if (!this.downstreamConsumer.queue((GlTextureFrame) Preconditions.checkNotNull(this.pendingOutputFrames.peek()), this.glExecutor, new Runnable() { // from class: androidx.media3.effect.GlShaderProgramAdapter$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.tryQueueFramesDownstream();
                    }
                })) {
                    break;
                } else {
                    this.pendingOutputFrames.remove();
                }
            } catch (VideoFrameProcessingException | RuntimeException e) {
                this.errorConsumer.accept(VideoFrameProcessingException.from(e));
                return;
            }
        }
        if (this.pendingOutputFrames.isEmpty() && this.receivedEosSignal && (glTextureFrameConsumer = this.downstreamConsumer) != null) {
            glTextureFrameConsumer.signalEndOfStream();
        }
    }
}
