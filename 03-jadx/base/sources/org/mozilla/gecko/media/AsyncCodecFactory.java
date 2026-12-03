package org.mozilla.gecko.media;

import java.io.IOException;

/* JADX INFO: loaded from: classes8.dex */
public final class AsyncCodecFactory {
    public static AsyncCodec create(String str) throws IOException {
        return new LollipopAsyncCodec(str);
    }
}
