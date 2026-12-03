package androidx.media3.effect;

import android.content.Context;
import android.opengl.GLES20;
import android.util.SparseArray;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.GlObjectsProvider;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.ThrowingRunnable;
import androidx.media3.common.video.AsyncFrame;
import androidx.media3.common.video.Frame;
import androidx.media3.common.video.FrameProcessor;
import androidx.media3.common.video.FrameWriter;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.util.concurrent.ListeningExecutorService;
import com.google.common.util.concurrent.MoreExecutors;
import java.util.Collections;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Objects;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes6.dex */
public final class DefaultGlFrameProcessor implements FrameProcessor {
    private static final int DEFAULT_COMPOSITOR_CAPACITY = 2;
    public static final String KEY_COMPOSITION_EFFECTS = "KEY_COMPOSITION_EFFECTS";
    public static final String KEY_COMPOSITION_SEQUENCE_INDEX = "KEY_COMPOSITION_SEQUENCE_INDEX";
    public static final String KEY_COMPOSITOR_SETTINGS = "KEY_COMPOSITOR_SETTINGS";
    public static final String KEY_FRAME_DISCONTINUITY_NUMBER = "KEY_FRAME_DISCONTINUITY_NUMBER";
    public static final String KEY_ITEM_EFFECTS = "KEY_ITEM_EFFECTS";
    private static final String TAG = "GlFrameProcessor";
    private final Set<Integer> activeSequenceIndices;
    private boolean closed;
    private final DefaultGlTextureFrameCompositingProcessor compositingProcessor;
    private final Context context;
    private final SparseArray<GlTextureFrame> convertedGlTextureFrames;
    private final Consumer<VideoFrameProcessingException> errorConsumer;
    private final GlTextureFrameAggregator frameAggregator;
    private final GlTextureFrameConsumer frameWriterGlTextureFrameConsumer;
    private final ListeningExecutorService glExecutorService;
    private final GlObjectsProvider glObjectsProvider;
    private final Set<GlTextureFrame> glTextureFramesQueuedDownstream;
    private final HardwareBufferConverter hardwareBufferConverter;
    private final FrameProcessor.Listener listener;
    private final Executor listenerExecutor;
    private final Object lock;
    private List<AsyncFrame> pendingFrames;
    private final GlTextureFrameProcessorChain postProcessingChain;
    private final SparseArray<GlTextureFrameProcessorChain> preProcessingChains;
    private boolean shouldSignalEos;
    private boolean shouldTriggerWakeupListener;

    interface HardwareBufferConverter extends AutoCloseable {
        @Override // java.lang.AutoCloseable
        void close() throws VideoFrameProcessingException;

        GlTextureFrame convert(androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame, Executor executor, Executor executor2, FrameProcessor.Listener listener) throws VideoFrameProcessingException;

        void releaseGlResources(androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame) throws VideoFrameProcessingException;
    }

    public static final class Factory implements FrameProcessor.Factory {
        private final DefaultGlTextureFrameCompositingProcessor.CompositorGlProgram compositorGlProgram;
        private final TexturePool compositorTexturePool;
        private final Context context;
        private final GlTextureFrameConsumer frameWriterGlTextureFrameConsumer;
        private final ExecutorService glExecutorService;
        private final GlObjectsProvider glObjectsProvider;
        private final HardwareBufferConverter hardwareBufferConverter;
        private final HardwareBufferJniWrapper hardwareBufferJniWrapper;

        public Factory(Context context, GlObjectsProvider glObjectsProvider, HardwareBufferJniWrapper hardwareBufferJniWrapper, ListeningExecutorService listeningExecutorService) {
            this.context = context.getApplicationContext();
            this.glObjectsProvider = glObjectsProvider;
            this.hardwareBufferJniWrapper = hardwareBufferJniWrapper;
            this.glExecutorService = listeningExecutorService;
            this.hardwareBufferConverter = null;
            this.frameWriterGlTextureFrameConsumer = null;
            this.compositorGlProgram = new DefaultCompositorGlProgram(context);
            this.compositorTexturePool = new TexturePool(false, 2);
        }

        Factory(Context context, GlObjectsProvider glObjectsProvider, ListeningExecutorService listeningExecutorService, HardwareBufferConverter hardwareBufferConverter, GlTextureFrameConsumer glTextureFrameConsumer, DefaultGlTextureFrameCompositingProcessor.CompositorGlProgram compositorGlProgram, TexturePool texturePool) {
            this.context = context;
            this.glObjectsProvider = glObjectsProvider;
            this.glExecutorService = listeningExecutorService;
            this.hardwareBufferConverter = hardwareBufferConverter;
            this.frameWriterGlTextureFrameConsumer = glTextureFrameConsumer;
            this.compositorGlProgram = compositorGlProgram;
            this.compositorTexturePool = texturePool;
            this.hardwareBufferJniWrapper = null;
        }

        @Override // androidx.media3.common.video.FrameProcessor.Factory
        public DefaultGlFrameProcessor create(FrameWriter frameWriter, final Executor executor, final FrameProcessor.Listener listener) {
            Object frameWriterGlTextureFrameConsumer = this.frameWriterGlTextureFrameConsumer;
            if (frameWriterGlTextureFrameConsumer == null && this.hardwareBufferJniWrapper != null) {
                frameWriterGlTextureFrameConsumer = new FrameWriterGlTextureFrameConsumer(this.context, frameWriter, this.hardwareBufferJniWrapper);
            }
            Object hardwareBufferToGlTextureConverter = this.hardwareBufferConverter;
            if (hardwareBufferToGlTextureConverter == null && this.hardwareBufferJniWrapper != null) {
                hardwareBufferToGlTextureConverter = new HardwareBufferToGlTextureConverter(this.context, this.hardwareBufferJniWrapper, ColorInfo.SDR_BT709_LIMITED, new Consumer() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda0
                    @Override // androidx.media3.common.util.Consumer
                    public final void accept(Object obj) {
                        executor.execute(new Runnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$Factory$$ExternalSyntheticLambda1
                            @Override // java.lang.Runnable
                            public final void run() {
                                listener.onError(videoFrameProcessingException);
                            }
                        });
                    }
                });
            }
            return new DefaultGlFrameProcessor(this.context, MoreExecutors.listeningDecorator(this.glExecutorService), this.glObjectsProvider, (HardwareBufferConverter) Preconditions.checkNotNull(hardwareBufferToGlTextureConverter), (GlTextureFrameConsumer) Preconditions.checkNotNull(frameWriterGlTextureFrameConsumer), this.compositorGlProgram, this.compositorTexturePool, executor, listener);
        }
    }

    private DefaultGlFrameProcessor(Context context, ListeningExecutorService listeningExecutorService, GlObjectsProvider glObjectsProvider, HardwareBufferConverter hardwareBufferConverter, GlTextureFrameConsumer glTextureFrameConsumer, DefaultGlTextureFrameCompositingProcessor.CompositorGlProgram compositorGlProgram, TexturePool texturePool, final Executor executor, final FrameProcessor.Listener listener) {
        this.context = context;
        this.glObjectsProvider = glObjectsProvider;
        this.glExecutorService = listeningExecutorService;
        this.hardwareBufferConverter = hardwareBufferConverter;
        this.frameWriterGlTextureFrameConsumer = glTextureFrameConsumer;
        this.listenerExecutor = executor;
        this.listener = listener;
        Consumer<VideoFrameProcessingException> consumer = new Consumer() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda5
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                executor.execute(new Runnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        listener.onError(videoFrameProcessingException);
                    }
                });
            }
        };
        this.errorConsumer = consumer;
        this.glTextureFramesQueuedDownstream = Collections.newSetFromMap(new IdentityHashMap());
        this.convertedGlTextureFrames = new SparseArray<>();
        GlTextureFrameProcessorChain glTextureFrameProcessorChain = new GlTextureFrameProcessorChain(context, glObjectsProvider, listeningExecutorService, consumer, glTextureFrameConsumer, KEY_COMPOSITION_EFFECTS);
        this.postProcessingChain = glTextureFrameProcessorChain;
        DefaultGlTextureFrameCompositingProcessor defaultGlTextureFrameCompositingProcessor = new DefaultGlTextureFrameCompositingProcessor(glObjectsProvider, texturePool, consumer, compositorGlProgram, listeningExecutorService, glTextureFrameProcessorChain);
        this.compositingProcessor = defaultGlTextureFrameCompositingProcessor;
        this.frameAggregator = new GlTextureFrameAggregator(defaultGlTextureFrameCompositingProcessor, listeningExecutorService, consumer);
        this.preProcessingChains = new SparseArray<>();
        this.lock = new Object();
        this.activeSequenceIndices = new HashSet();
    }

    @Override // androidx.media3.common.video.FrameProcessor
    public boolean queue(final List<AsyncFrame> list) {
        Preconditions.checkArgument(!list.isEmpty());
        synchronized (this.lock) {
            if (this.closed) {
                return false;
            }
            if (this.pendingFrames != null) {
                this.shouldTriggerWakeupListener = true;
                return false;
            }
            this.pendingFrames = list;
            submitToGlExecutor(new Callable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda6
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return this.f$0.m9487lambda$queue$2$androidxmedia3effectDefaultGlFrameProcessor(list);
                }
            });
            return true;
        }
    }

    /* JADX INFO: renamed from: lambda$queue$2$androidx-media3-effect-DefaultGlFrameProcessor, reason: not valid java name */
    /* synthetic */ Void m9487lambda$queue$2$androidxmedia3effectDefaultGlFrameProcessor(List list) throws Exception {
        try {
            synchronized (this.lock) {
                if (this.closed) {
                    return null;
                }
                this.activeSequenceIndices.clear();
                for (int i = 0; i < list.size(); i++) {
                    this.activeSequenceIndices.add(Integer.valueOf(extractSequenceIndex(((AsyncFrame) list.get(i)).frame)));
                }
                this.frameAggregator.configureSequenceIndices(this.activeSequenceIndices);
                convertToGlTextureFrames(list);
                for (int i2 = 0; i2 < list.size(); i2++) {
                    m9488xb6da166b(extractSequenceIndex(((AsyncFrame) list.get(i2)).frame));
                }
                return null;
            }
        } catch (VideoFrameProcessingException | RuntimeException e) {
            handleError(e);
        }
    }

    @Override // androidx.media3.common.video.FrameProcessor
    public void signalEndOfStream() {
        submitToGlExecutor(new Callable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda12
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m9489x8b1d7151();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$signalEndOfStream$3$androidx-media3-effect-DefaultGlFrameProcessor, reason: not valid java name */
    /* synthetic */ Void m9489x8b1d7151() throws Exception {
        synchronized (this.lock) {
            if (this.pendingFrames != null) {
                this.shouldSignalEos = true;
                return null;
            }
            for (int i = 0; i < this.preProcessingChains.size(); i++) {
                this.preProcessingChains.valueAt(i).signalEndOfStream();
            }
            return null;
        }
    }

    @Override // androidx.media3.common.video.FrameProcessor, java.lang.AutoCloseable
    public void close() {
        synchronized (this.lock) {
            this.closed = true;
            this.pendingFrames = null;
        }
        submitToGlExecutor(new Callable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda14
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m9484lambda$close$4$androidxmedia3effectDefaultGlFrameProcessor();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$close$4$androidx-media3-effect-DefaultGlFrameProcessor, reason: not valid java name */
    /* synthetic */ Void m9484lambda$close$4$androidxmedia3effectDefaultGlFrameProcessor() throws Exception {
        ImmutableList.Builder builder = ImmutableList.builder();
        builder.addAll((Iterable) getReleaseUnqueuedFramesActions());
        final HardwareBufferConverter hardwareBufferConverter = this.hardwareBufferConverter;
        Objects.requireNonNull(hardwareBufferConverter);
        builder.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda15
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws VideoFrameProcessingException {
                hardwareBufferConverter.close();
            }
        });
        for (int i = 0; i < this.preProcessingChains.size(); i++) {
            final GlTextureFrameProcessorChain glTextureFrameProcessorChainValueAt = this.preProcessingChains.valueAt(i);
            Objects.requireNonNull(glTextureFrameProcessorChainValueAt);
            builder.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda1
                @Override // androidx.media3.common.util.ThrowingRunnable
                public final void run() throws VideoFrameProcessingException {
                    glTextureFrameProcessorChainValueAt.close();
                }
            });
        }
        final GlTextureFrameAggregator glTextureFrameAggregator = this.frameAggregator;
        Objects.requireNonNull(glTextureFrameAggregator);
        ImmutableList.Builder builderAdd = builder.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda2
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws VideoFrameProcessingException {
                glTextureFrameAggregator.close();
            }
        });
        final DefaultGlTextureFrameCompositingProcessor defaultGlTextureFrameCompositingProcessor = this.compositingProcessor;
        Objects.requireNonNull(defaultGlTextureFrameCompositingProcessor);
        ImmutableList.Builder builderAdd2 = builderAdd.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda3
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws VideoFrameProcessingException {
                defaultGlTextureFrameCompositingProcessor.close();
            }
        });
        final GlTextureFrameProcessorChain glTextureFrameProcessorChain = this.postProcessingChain;
        Objects.requireNonNull(glTextureFrameProcessorChain);
        ImmutableList.Builder builderAdd3 = builderAdd2.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda1
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws VideoFrameProcessingException {
                glTextureFrameProcessorChain.close();
            }
        });
        final GlTextureFrameConsumer glTextureFrameConsumer = this.frameWriterGlTextureFrameConsumer;
        Objects.requireNonNull(glTextureFrameConsumer);
        builderAdd3.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda4
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws VideoFrameProcessingException {
                glTextureFrameConsumer.close();
            }
        });
        FrameProcessorUtils.runAllAndAccumulateExceptions((ThrowingRunnable[]) builder.build().toArray(new ThrowingRunnable[0]));
        return null;
    }

    private void submitToGlExecutor(Callable<Void> callable) {
        FrameProcessorUtils.submitToGlExecutor(callable, this.glExecutorService, this.errorConsumer);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: queueOrRetry, reason: merged with bridge method [inline-methods] */
    public void m9488xb6da166b(final int i) {
        synchronized (this.lock) {
            if (this.closed) {
                return;
            }
            GlTextureFrame glTextureFrame = this.convertedGlTextureFrames.get(i);
            if (glTextureFrame == null) {
                Log.d(TAG, "Converted GL frame not found for sequence=" + i);
                return;
            }
            try {
                GlTextureFrameProcessorChain glTextureFrameProcessorChain = this.preProcessingChains.get(i);
                if (glTextureFrameProcessorChain == null) {
                    GlTextureFrameProcessorChain glTextureFrameProcessorChain2 = new GlTextureFrameProcessorChain(this.context, this.glObjectsProvider, this.glExecutorService, this.errorConsumer, this.frameAggregator.getInputConsumer(i), KEY_ITEM_EFFECTS);
                    this.preProcessingChains.put(i, glTextureFrameProcessorChain2);
                    glTextureFrameProcessorChain = glTextureFrameProcessorChain2;
                }
                if (glTextureFrameProcessorChain.queue(glTextureFrame, this.glExecutorService, new Runnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda13
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m9488xb6da166b(i);
                    }
                })) {
                    this.glTextureFramesQueuedDownstream.add(glTextureFrame);
                    onFramesQueued();
                }
            } catch (VideoFrameProcessingException | RuntimeException e) {
                handleError(e);
            }
        }
    }

    private void convertToGlTextureFrames(List<AsyncFrame> list) throws VideoFrameProcessingException {
        for (int i = 0; i < list.size(); i++) {
            AsyncFrame asyncFrame = list.get(i);
            Frame frame = asyncFrame.frame;
            int iExtractSequenceIndex = extractSequenceIndex(frame);
            if (!FrameProcessorUtils.waitAndCloseFence(asyncFrame)) {
                GLES20.glFinish();
            }
            this.convertedGlTextureFrames.put(iExtractSequenceIndex, (GlTextureFrame) Preconditions.checkNotNull(this.hardwareBufferConverter.convert((androidx.media3.common.video.HardwareBufferFrame) frame, this.glExecutorService, this.listenerExecutor, this.listener)));
        }
    }

    private void handleError(final Exception exc) {
        synchronized (this.lock) {
            this.pendingFrames = null;
        }
        Objects.requireNonNull(exc);
        FrameProcessorUtils.runAllAndAccumulateExceptions(new Consumer() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda8
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                exc.addSuppressed((VideoFrameProcessingException) obj);
            }
        }, (ThrowingRunnable[]) getReleaseUnqueuedFramesActions().toArray(new ThrowingRunnable[0]));
        this.convertedGlTextureFrames.clear();
        this.glTextureFramesQueuedDownstream.clear();
        this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9486x6b608918(exc);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$handleError$6$androidx-media3-effect-DefaultGlFrameProcessor, reason: not valid java name */
    /* synthetic */ void m9486x6b608918(Exception exc) {
        this.listener.onError(VideoFrameProcessingException.from(exc));
    }

    private void onFramesQueued() {
        boolean z;
        int i;
        boolean z2;
        synchronized (this.lock) {
            if (((List) Preconditions.checkNotNull(this.pendingFrames)).size() != this.glTextureFramesQueuedDownstream.size()) {
                return;
            }
            this.convertedGlTextureFrames.clear();
            this.glTextureFramesQueuedDownstream.clear();
            synchronized (this.lock) {
                this.pendingFrames = null;
                z = true;
                if (this.shouldTriggerWakeupListener) {
                    this.shouldTriggerWakeupListener = false;
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (this.shouldSignalEos) {
                    this.shouldSignalEos = false;
                } else {
                    z = false;
                }
            }
            if (z) {
                for (i = 0; i < this.preProcessingChains.size(); i++) {
                    this.preProcessingChains.valueAt(i).signalEndOfStream();
                }
            }
            if (z2) {
                Executor executor = this.listenerExecutor;
                final FrameProcessor.Listener listener = this.listener;
                Objects.requireNonNull(listener);
                executor.execute(new Runnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda11
                    @Override // java.lang.Runnable
                    public final void run() {
                        listener.onWakeup();
                    }
                });
            }
        }
    }

    private static int extractSequenceIndex(Frame frame) {
        Preconditions.checkArgument(frame.getMetadata().containsKey(KEY_COMPOSITION_SEQUENCE_INDEX), "Frame metadata must contain KEY_COMPOSITION_SEQUENCE_INDEX");
        return ((Integer) Preconditions.checkNotNull(frame.getMetadata().get(KEY_COMPOSITION_SEQUENCE_INDEX))).intValue();
    }

    private ImmutableList<ThrowingRunnable<?>> getReleaseUnqueuedFramesActions() {
        ImmutableList.Builder builder = ImmutableList.builder();
        for (int i = 0; i < this.convertedGlTextureFrames.size(); i++) {
            final GlTextureFrame glTextureFrameValueAt = this.convertedGlTextureFrames.valueAt(i);
            if (!this.glTextureFramesQueuedDownstream.contains(glTextureFrameValueAt)) {
                builder.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda0
                    @Override // androidx.media3.common.util.ThrowingRunnable
                    public final void run() {
                        glTextureFrameValueAt.release(null);
                    }
                });
            }
        }
        builder.add(new ThrowingRunnable() { // from class: androidx.media3.effect.DefaultGlFrameProcessor$$ExternalSyntheticLambda7
            @Override // androidx.media3.common.util.ThrowingRunnable
            public final void run() throws Exception {
                this.f$0.m9485x71fd5c1c();
            }
        });
        return builder.build();
    }

    /* JADX INFO: renamed from: lambda$getReleaseUnqueuedFramesActions$8$androidx-media3-effect-DefaultGlFrameProcessor, reason: not valid java name */
    /* synthetic */ void m9485x71fd5c1c() throws Exception {
        this.convertedGlTextureFrames.clear();
        this.glTextureFramesQueuedDownstream.clear();
    }
}
