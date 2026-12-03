package androidx.media3.common.video;

import androidx.media3.common.VideoFrameProcessingException;
import java.util.List;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
public interface FrameProcessor extends AutoCloseable {

    public interface Factory {
        FrameProcessor create(FrameWriter frameWriter, Executor executor, Listener listener);
    }

    public interface Listener {
        void onError(VideoFrameProcessingException videoFrameProcessingException);

        void onFrameProcessed(Frame frame, SyncFenceWrapper syncFenceWrapper);

        void onWakeup();
    }

    @Override // java.lang.AutoCloseable
    void close();

    boolean queue(List<AsyncFrame> list);

    void signalEndOfStream();
}
