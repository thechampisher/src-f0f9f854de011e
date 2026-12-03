package org.webrtc;

import java.io.IOException;

/* JADX INFO: loaded from: classes9.dex */
interface MediaCodecWrapperFactory {
    MediaCodecWrapper createByCodecName(String str) throws IOException;
}
