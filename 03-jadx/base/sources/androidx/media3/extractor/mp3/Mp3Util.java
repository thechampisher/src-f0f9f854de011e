package androidx.media3.extractor.mp3;

import androidx.collection.SieveCacheKt;
import androidx.media3.common.C;
import androidx.media3.common.util.Util;
import java.math.RoundingMode;

/* JADX INFO: loaded from: classes6.dex */
class Mp3Util {
    static int computeAverageBitrate(long j, long j2) {
        if (j > 0 && j2 > 0) {
            long jScaleLargeValue = Util.scaleLargeValue(j, 8000000L, j2, RoundingMode.HALF_UP);
            if (jScaleLargeValue > 0 && jScaleLargeValue <= SieveCacheKt.NodeLinkMask) {
                return (int) jScaleLargeValue;
            }
        }
        return C.RATE_UNSET_INT;
    }

    private Mp3Util() {
    }
}
