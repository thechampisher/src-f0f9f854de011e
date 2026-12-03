package androidx.media3.common.video;

import androidx.media3.common.Format;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
public interface FrameWriter extends AutoCloseable {

    public interface Info {
        boolean isSupported(Format format, long j);
    }

    @Override // java.lang.AutoCloseable
    void close();

    void configure(Format format, long j);

    AsyncFrame dequeueInputFrame(Executor executor, Runnable runnable);

    Info getInfo();

    void queueInputFrame(Frame frame, SyncFenceWrapper syncFenceWrapper);

    void signalEndOfStream();
}
