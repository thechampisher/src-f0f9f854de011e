package androidx.media3.effect;

import android.hardware.HardwareBuffer;
import androidx.media3.common.Format;
import androidx.media3.common.video.SyncFenceWrapper;
import com.google.common.base.Preconditions;
import com.google.common.util.concurrent.MoreExecutors;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
public final class HardwareBufferFrame {
    public static final HardwareBufferFrame END_OF_STREAM_FRAME = new Builder(null, MoreExecutors.directExecutor(), new ReleaseCallback() { // from class: androidx.media3.effect.HardwareBufferFrame$$ExternalSyntheticLambda0
        @Override // androidx.media3.effect.HardwareBufferFrame.ReleaseCallback
        public final void release(SyncFenceWrapper syncFenceWrapper) {
            HardwareBufferFrame.lambda$static$0(syncFenceWrapper);
        }
    }).setInternalFrame(new Object()).build();
    private static final String TAG = "HardwareBufferFrame";
    public final SyncFenceWrapper acquireFence;
    public final Format format;
    public final HardwareBuffer hardwareBuffer;
    public final Object internalFrame;
    private boolean isReleased;
    private final Metadata metadata;
    public final long presentationTimeUs;
    public final long releaseTimeNs;
    public final long sequencePresentationTimeUs;
    private final SharedState sharedState;

    public interface Metadata {
    }

    public interface ReleaseCallback {
        void release(SyncFenceWrapper syncFenceWrapper);
    }

    static /* synthetic */ void lambda$static$0(SyncFenceWrapper syncFenceWrapper) {
    }

    public static final class Builder {
        private SyncFenceWrapper acquireFence;
        private Format format;
        private final HardwareBuffer hardwareBuffer;
        private Object internalFrame;
        private Metadata metadata;
        private long presentationTimeUs;
        private final ReleaseCallback releaseCallback;
        private final Executor releaseExecutor;
        private long releaseTimeNs;
        private long sequencePresentationTimeUs;
        private SharedState sharedState;

        public Builder(HardwareBuffer hardwareBuffer, Executor executor, ReleaseCallback releaseCallback) {
            this.hardwareBuffer = hardwareBuffer;
            this.releaseExecutor = executor;
            this.releaseCallback = releaseCallback;
            this.metadata = new Metadata() { // from class: androidx.media3.effect.HardwareBufferFrame.Builder.1
            };
            this.presentationTimeUs = -9223372036854775807L;
            this.sequencePresentationTimeUs = -9223372036854775807L;
            this.format = new Format.Builder().build();
            this.releaseTimeNs = -9223372036854775807L;
        }

        private Builder(HardwareBufferFrame hardwareBufferFrame) {
            this(hardwareBufferFrame.hardwareBuffer, hardwareBufferFrame.sharedState.executor, hardwareBufferFrame.sharedState.callback);
            this.metadata = hardwareBufferFrame.metadata;
            this.presentationTimeUs = hardwareBufferFrame.presentationTimeUs;
            this.sequencePresentationTimeUs = hardwareBufferFrame.sequencePresentationTimeUs;
            this.format = hardwareBufferFrame.format;
            this.releaseTimeNs = hardwareBufferFrame.releaseTimeNs;
            this.acquireFence = hardwareBufferFrame.acquireFence;
            this.internalFrame = hardwareBufferFrame.internalFrame;
            this.sharedState = hardwareBufferFrame.sharedState;
        }

        public Builder setPresentationTimeUs(long j) {
            this.presentationTimeUs = j;
            return this;
        }

        public Builder setSequencePresentationTimeUs(long j) {
            this.sequencePresentationTimeUs = j;
            return this;
        }

        public Builder setFormat(Format format) {
            this.format = format;
            return this;
        }

        public Builder setReleaseTimeNs(long j) {
            this.releaseTimeNs = j;
            return this;
        }

        public Builder setMetadata(Metadata metadata) {
            this.metadata = metadata;
            return this;
        }

        public Builder setAcquireFence(SyncFenceWrapper syncFenceWrapper) {
            this.acquireFence = syncFenceWrapper;
            return this;
        }

        public Builder setInternalFrame(Object obj) {
            this.internalFrame = obj;
            return this;
        }

        public HardwareBufferFrame build() {
            return new HardwareBufferFrame(this);
        }
    }

    private HardwareBufferFrame(Builder builder) {
        Preconditions.checkArgument((builder.hardwareBuffer == null && builder.internalFrame == null) ? false : true);
        this.hardwareBuffer = builder.hardwareBuffer;
        this.presentationTimeUs = builder.presentationTimeUs;
        this.sequencePresentationTimeUs = builder.sequencePresentationTimeUs;
        this.releaseTimeNs = builder.releaseTimeNs;
        this.format = builder.format;
        this.metadata = builder.metadata;
        this.acquireFence = builder.acquireFence;
        this.internalFrame = builder.internalFrame;
        if (builder.sharedState != null) {
            this.sharedState = builder.sharedState;
        } else {
            this.sharedState = new SharedState(builder.releaseCallback, builder.releaseExecutor, builder.acquireFence);
        }
        this.isReleased = false;
    }

    private HardwareBufferFrame(HardwareBufferFrame hardwareBufferFrame, SharedState sharedState) {
        this.hardwareBuffer = hardwareBufferFrame.hardwareBuffer;
        this.presentationTimeUs = hardwareBufferFrame.presentationTimeUs;
        this.sequencePresentationTimeUs = hardwareBufferFrame.sequencePresentationTimeUs;
        this.releaseTimeNs = hardwareBufferFrame.releaseTimeNs;
        this.format = hardwareBufferFrame.format;
        this.metadata = hardwareBufferFrame.metadata;
        this.acquireFence = hardwareBufferFrame.acquireFence;
        this.internalFrame = hardwareBufferFrame.internalFrame;
        this.sharedState = sharedState;
        this.isReleased = false;
    }

    public Builder buildUpon() {
        return new Builder();
    }

    public Metadata getMetadata() {
        return this.metadata;
    }

    public void release(SyncFenceWrapper syncFenceWrapper) {
        synchronized (this) {
            if (this.isReleased) {
                closeFenceSilently(syncFenceWrapper);
            } else {
                this.isReleased = true;
                this.sharedState.release(syncFenceWrapper);
            }
        }
    }

    public synchronized HardwareBufferFrame retain() {
        if (this.isReleased) {
            throw new IllegalStateException("Cannot retain a frame that has already been released.");
        }
        this.sharedState.retain();
        return new HardwareBufferFrame(this, this.sharedState);
    }

    private static void closeFenceSilently(SyncFenceWrapper syncFenceWrapper) {
        if (syncFenceWrapper == null) {
            return;
        }
        syncFenceWrapper.close();
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class SharedState {
        private final SyncFenceWrapper acquireFence;
        private final ReleaseCallback callback;
        private final Executor executor;
        private int refCount;
        private final List<SyncFenceWrapper> releaseFences;

        private SharedState(ReleaseCallback releaseCallback, Executor executor, SyncFenceWrapper syncFenceWrapper) {
            this.refCount = 1;
            this.releaseFences = new ArrayList();
            this.callback = releaseCallback;
            this.executor = executor;
            this.acquireFence = syncFenceWrapper;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void retain() {
            int i = this.refCount;
            if (i <= 0) {
                throw new IllegalStateException("retain() called on a released HardwareBufferFrame.");
            }
            this.refCount = i + 1;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void release(SyncFenceWrapper syncFenceWrapper) {
            synchronized (this) {
                if (syncFenceWrapper != null) {
                    this.releaseFences.add(syncFenceWrapper);
                }
                int i = this.refCount - 1;
                this.refCount = i;
                if (i != 0) {
                    return;
                }
                final ArrayList arrayList = new ArrayList(this.releaseFences);
                SyncFenceWrapper syncFenceWrapper2 = this.acquireFence;
                if (syncFenceWrapper2 != null) {
                    arrayList.add(syncFenceWrapper2);
                }
                this.releaseFences.clear();
                this.executor.execute(new Runnable() { // from class: androidx.media3.effect.HardwareBufferFrame$SharedState$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m9554xe1b01c99(arrayList);
                    }
                });
            }
        }

        /* JADX INFO: renamed from: lambda$release$0$androidx-media3-effect-HardwareBufferFrame$SharedState, reason: not valid java name */
        /* synthetic */ void m9554xe1b01c99(List list) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                SyncFenceWrapper syncFenceWrapper = (SyncFenceWrapper) it.next();
                syncFenceWrapper.awaitForever();
                syncFenceWrapper.close();
            }
            this.callback.release(null);
        }
    }
}
