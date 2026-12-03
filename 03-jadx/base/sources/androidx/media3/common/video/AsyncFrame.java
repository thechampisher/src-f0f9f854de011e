package androidx.media3.common.video;

/* JADX INFO: loaded from: classes6.dex */
public final class AsyncFrame {
    public final SyncFenceWrapper acquireFence;
    public final Frame frame;

    public AsyncFrame(Frame frame, SyncFenceWrapper syncFenceWrapper) {
        this.frame = frame;
        this.acquireFence = syncFenceWrapper;
    }
}
