package androidx.media3.decoder;

import androidx.media3.decoder.DecoderException;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
public interface Decoder<I, O, E extends DecoderException> {

    public interface Callback {
        void onInputBufferAvailable();

        void onOutputBufferAvailable();
    }

    I dequeueInputBuffer() throws DecoderException;

    O dequeueOutputBuffer() throws DecoderException;

    void flush();

    String getName();

    void queueInputBuffer(I i) throws DecoderException;

    void release();

    default void setCallback(Callback callback, Executor executor) {
    }

    void setOutputStartTimeUs(long j);
}
