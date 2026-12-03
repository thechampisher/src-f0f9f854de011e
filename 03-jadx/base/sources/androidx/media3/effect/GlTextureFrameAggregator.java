package androidx.media3.effect;

import android.util.SparseArray;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.ThrowingRunnable;
import androidx.media3.common.util.Util;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.ImmutableSet;
import com.google.common.collect.UnmodifiableIterator;
import com.google.common.util.concurrent.ListeningExecutorService;
import java.util.Collection;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
final class GlTextureFrameAggregator implements AutoCloseable {
    private boolean allInputStreamsEnded;
    private final DefaultGlTextureFrameCompositingProcessor compositingProcessor;
    private final Consumer<VideoFrameProcessingException> errorConsumer;
    private final ListeningExecutorService glExecutorService;
    private boolean isClosed;
    private ImmutableSet<Integer> pendingSequenceIndices;
    private final SparseArray<InputFrameConsumer> sequenceConsumers = new SparseArray<>();

    public GlTextureFrameAggregator(DefaultGlTextureFrameCompositingProcessor defaultGlTextureFrameCompositingProcessor, ListeningExecutorService listeningExecutorService, Consumer<VideoFrameProcessingException> consumer) {
        this.compositingProcessor = defaultGlTextureFrameCompositingProcessor;
        this.glExecutorService = listeningExecutorService;
        this.errorConsumer = consumer;
    }

    public GlTextureFrameConsumer getInputConsumer(int i) {
        boolean zContains;
        ImmutableSet<Integer> immutableSet = this.pendingSequenceIndices;
        if (immutableSet == null) {
            zContains = Util.contains(this.sequenceConsumers, i) && this.sequenceConsumers.get(i).isActive;
        } else {
            zContains = immutableSet.contains(Integer.valueOf(i));
        }
        Preconditions.checkArgument(zContains, "sequenceIndex %s not configured", i);
        InputFrameConsumer inputFrameConsumer = this.sequenceConsumers.get(i);
        if (inputFrameConsumer != null) {
            return inputFrameConsumer;
        }
        InputFrameConsumer inputFrameConsumer2 = new InputFrameConsumer(i);
        this.sequenceConsumers.put(i, inputFrameConsumer2);
        return inputFrameConsumer2;
    }

    public void configureSequenceIndices(Set<Integer> set) {
        Preconditions.checkArgument(!set.isEmpty());
        if (this.isClosed) {
            return;
        }
        if (!isBatchPendingComposition()) {
            for (int i = 0; i < this.sequenceConsumers.size(); i++) {
                InputFrameConsumer inputFrameConsumerValueAt = this.sequenceConsumers.valueAt(i);
                if (inputFrameConsumerValueAt.isActive) {
                    Preconditions.checkState(set.contains(Integer.valueOf(this.sequenceConsumers.keyAt(i))) || inputFrameConsumerValueAt.pendingFrame == null, "Sequence disappeared while its frame is still pending composition");
                }
            }
        }
        this.pendingSequenceIndices = ImmutableSet.copyOf((Collection) set);
        if (isBatchPendingComposition()) {
            return;
        }
        applyPendingConfiguration();
    }

    @Override // java.lang.AutoCloseable
    public void close() throws VideoFrameProcessingException {
        if (this.isClosed) {
            return;
        }
        this.isClosed = true;
        this.allInputStreamsEnded = false;
        ImmutableList<GlTextureFrame> immutableListRetrieveAndClearPendingFrames = retrieveAndClearPendingFrames();
        this.sequenceConsumers.clear();
        releaseFrames(immutableListRetrieveAndClearPendingFrames);
    }

    private void applyPendingConfiguration() {
        ImmutableSet<Integer> immutableSet = this.pendingSequenceIndices;
        if (this.isClosed || immutableSet == null) {
            return;
        }
        boolean z = false;
        for (int size = this.sequenceConsumers.size() - 1; size >= 0; size--) {
            int iKeyAt = this.sequenceConsumers.keyAt(size);
            InputFrameConsumer inputFrameConsumerValueAt = this.sequenceConsumers.valueAt(size);
            if (!immutableSet.contains(Integer.valueOf(iKeyAt)) && inputFrameConsumerValueAt.isActive) {
                Preconditions.checkState(inputFrameConsumerValueAt.pendingWakeupListener == null);
                inputFrameConsumerValueAt.isActive = false;
                GlTextureFrame glTextureFrame = inputFrameConsumerValueAt.pendingFrame;
                if (glTextureFrame != null) {
                    inputFrameConsumerValueAt.pendingFrame = null;
                    try {
                        releaseFrames(ImmutableList.of(glTextureFrame));
                    } catch (VideoFrameProcessingException | RuntimeException e) {
                        this.errorConsumer.accept(VideoFrameProcessingException.from(e));
                    }
                }
                z = true;
            }
        }
        UnmodifiableIterator<Integer> it = immutableSet.iterator();
        while (it.hasNext()) {
            Integer next = it.next();
            InputFrameConsumer inputFrameConsumer = this.sequenceConsumers.get(next.intValue());
            if (inputFrameConsumer == null) {
                inputFrameConsumer = new InputFrameConsumer(next.intValue());
                this.sequenceConsumers.put(next.intValue(), inputFrameConsumer);
            }
            boolean z2 = inputFrameConsumer.isActive;
            inputFrameConsumer.isActive = true;
            if (!z2) {
                inputFrameConsumer.maybeInvokeWakeupListener();
            }
        }
        this.pendingSequenceIndices = null;
        if (z) {
            maybeSignalEndOfStream();
        }
        tryQueueToCompositingProcessor();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void maybeSignalEndOfStream() {
        if (this.allInputStreamsEnded) {
            return;
        }
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < this.sequenceConsumers.size(); i3++) {
            InputFrameConsumer inputFrameConsumerValueAt = this.sequenceConsumers.valueAt(i3);
            if (inputFrameConsumerValueAt.isActive) {
                i++;
                if (inputFrameConsumerValueAt.isEnded) {
                    i2++;
                }
            }
        }
        if (i <= 0 || i2 != i) {
            return;
        }
        this.allInputStreamsEnded = true;
        try {
            releaseFrames(retrieveAndClearPendingFrames());
        } catch (VideoFrameProcessingException | RuntimeException e) {
            this.errorConsumer.accept(VideoFrameProcessingException.from(e));
        }
        this.compositingProcessor.signalEndOfStream();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tryQueueToCompositingProcessor() {
        if (this.isClosed || !isBatchPendingComposition()) {
            return;
        }
        ImmutableList.Builder builder = new ImmutableList.Builder();
        for (int i = 0; i < this.sequenceConsumers.size(); i++) {
            InputFrameConsumer inputFrameConsumerValueAt = this.sequenceConsumers.valueAt(i);
            if (inputFrameConsumerValueAt.isActive) {
                builder.add((GlTextureFrame) Preconditions.checkNotNull(inputFrameConsumerValueAt.pendingFrame));
            }
        }
        try {
            if (this.compositingProcessor.queue(builder.build(), this.glExecutorService, new Runnable() { // from class: androidx.media3.effect.GlTextureFrameAggregator$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.tryQueueToCompositingProcessor();
                }
            })) {
                for (int i2 = 0; i2 < this.sequenceConsumers.size(); i2++) {
                    InputFrameConsumer inputFrameConsumerValueAt2 = this.sequenceConsumers.valueAt(i2);
                    if (inputFrameConsumerValueAt2.isActive) {
                        inputFrameConsumerValueAt2.pendingFrame = null;
                    }
                }
                for (int i3 = 0; i3 < this.sequenceConsumers.size(); i3++) {
                    InputFrameConsumer inputFrameConsumerValueAt3 = this.sequenceConsumers.valueAt(i3);
                    if (inputFrameConsumerValueAt3.isActive) {
                        inputFrameConsumerValueAt3.maybeInvokeWakeupListener();
                    }
                }
                if (this.pendingSequenceIndices != null) {
                    applyPendingConfiguration();
                }
                maybeSignalEndOfStream();
            }
        } catch (VideoFrameProcessingException | RuntimeException e) {
            try {
                releaseFrames(retrieveAndClearPendingFrames());
            } catch (VideoFrameProcessingException | RuntimeException e2) {
                e.addSuppressed(e2);
            }
            throw new IllegalStateException(e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isBatchPendingComposition() {
        int size = this.sequenceConsumers.size();
        if (size == 0) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            InputFrameConsumer inputFrameConsumerValueAt = this.sequenceConsumers.valueAt(i);
            if (inputFrameConsumerValueAt.isActive && inputFrameConsumerValueAt.pendingFrame == null) {
                return false;
            }
        }
        return true;
    }

    private ImmutableList<GlTextureFrame> retrieveAndClearPendingFrames() {
        ImmutableList.Builder builder = new ImmutableList.Builder();
        for (int i = 0; i < this.sequenceConsumers.size(); i++) {
            InputFrameConsumer inputFrameConsumerValueAt = this.sequenceConsumers.valueAt(i);
            GlTextureFrame glTextureFrame = inputFrameConsumerValueAt.pendingFrame;
            if (glTextureFrame != null) {
                inputFrameConsumerValueAt.pendingFrame = null;
                builder.add(glTextureFrame);
            }
        }
        return builder.build();
    }

    private void releaseFrames(List<GlTextureFrame> list) throws VideoFrameProcessingException {
        ImmutableList.Builder builder = new ImmutableList.Builder();
        for (int i = 0; i < list.size(); i++) {
            final GlTextureFrame glTextureFrame = list.get(i);
            builder.add(new ThrowingRunnable() { // from class: androidx.media3.effect.GlTextureFrameAggregator$$ExternalSyntheticLambda1
                @Override // androidx.media3.common.util.ThrowingRunnable
                public final void run() {
                    glTextureFrame.release(null);
                }
            });
        }
        FrameProcessorUtils.runAllAndAccumulateExceptions((ThrowingRunnable[]) builder.build().toArray(new ThrowingRunnable[0]));
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class InputFrameConsumer implements GlTextureFrameConsumer {
        private boolean isActive;
        private boolean isEnded;
        private GlTextureFrame pendingFrame;
        private Executor pendingWakeupExecutor;
        private Runnable pendingWakeupListener;
        private final int sequenceIndex;

        @Override // androidx.media3.effect.GlTextureFrameConsumer, java.lang.AutoCloseable
        public void close() {
        }

        InputFrameConsumer(int i) {
            this.sequenceIndex = i;
        }

        @Override // androidx.media3.effect.GlTextureFrameConsumer
        public boolean queue(GlTextureFrame glTextureFrame, Executor executor, Runnable runnable) {
            Preconditions.checkState(this.isActive || (GlTextureFrameAggregator.this.pendingSequenceIndices != null && GlTextureFrameAggregator.this.pendingSequenceIndices.contains(Integer.valueOf(this.sequenceIndex))), "Sequence is not active");
            if (GlTextureFrameAggregator.this.isClosed) {
                return false;
            }
            if (GlTextureFrameAggregator.this.isBatchPendingComposition() || this.pendingFrame != null) {
                this.pendingWakeupListener = runnable;
                this.pendingWakeupExecutor = executor;
                return false;
            }
            this.isEnded = false;
            GlTextureFrameAggregator.this.allInputStreamsEnded = false;
            this.pendingFrame = glTextureFrame;
            GlTextureFrameAggregator.this.tryQueueToCompositingProcessor();
            return true;
        }

        @Override // androidx.media3.effect.GlTextureFrameConsumer
        public void signalEndOfStream() {
            this.isEnded = true;
            if (GlTextureFrameAggregator.this.isBatchPendingComposition()) {
                return;
            }
            GlTextureFrameAggregator.this.maybeSignalEndOfStream();
        }

        void maybeInvokeWakeupListener() {
            Executor executor;
            final Runnable runnable = this.pendingWakeupListener;
            if (runnable == null || (executor = this.pendingWakeupExecutor) == null) {
                return;
            }
            this.pendingWakeupListener = null;
            this.pendingWakeupExecutor = null;
            executor.execute(new Runnable() { // from class: androidx.media3.effect.GlTextureFrameAggregator$InputFrameConsumer$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9553x67f4681d(runnable);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$maybeInvokeWakeupListener$0$androidx-media3-effect-GlTextureFrameAggregator$InputFrameConsumer, reason: not valid java name */
        /* synthetic */ void m9553x67f4681d(Runnable runnable) {
            try {
                runnable.run();
            } catch (RuntimeException e) {
                GlTextureFrameAggregator.this.errorConsumer.accept(VideoFrameProcessingException.from(e));
            }
        }
    }
}
