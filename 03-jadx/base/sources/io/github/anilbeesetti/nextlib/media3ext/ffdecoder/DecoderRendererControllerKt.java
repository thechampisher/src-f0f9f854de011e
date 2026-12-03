package io.github.anilbeesetti.nextlib.media3ext.ffdecoder;

import androidx.media3.exoplayer.mediacodec.MediaCodecInfo;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DecoderRendererController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0001H\u0000\u001a\f\u0010\u0004\u001a\u00020\u0005*\u00020\u0006H\u0003¨\u0006\u0007"}, d2 = {"enables", "", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;", "ffmpeg", "decoderPriority", "", "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;", "media3ext"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class DecoderRendererControllerKt {
    public static final boolean enables(DecoderMode decoderMode, boolean z) {
        Intrinsics.checkNotNullParameter(decoderMode, "<this>");
        if (decoderMode != DecoderMode.AUTO) {
            if ((decoderMode == DecoderMode.FFMPEG) != z) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int decoderPriority(MediaCodecInfo mediaCodecInfo) {
        if (mediaCodecInfo.hardwareAccelerated) {
            return 0;
        }
        return mediaCodecInfo.softwareOnly ? 1 : 2;
    }
}
