package androidx.media3.effect;

import androidx.media3.common.VideoFrameProcessingException;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
public interface GlTextureFrameConsumer extends AutoCloseable {

    public interface GlTextureFrameProcessor extends GlTextureFrameConsumer {
        void setOutput(GlTextureFrameConsumer glTextureFrameConsumer);
    }

    @Override // java.lang.AutoCloseable
    void close() throws VideoFrameProcessingException;

    boolean queue(GlTextureFrame glTextureFrame, Executor executor, Runnable runnable) throws VideoFrameProcessingException;

    void signalEndOfStream();
}
