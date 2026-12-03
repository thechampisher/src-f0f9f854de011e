package androidx.media3.exoplayer.video;

import androidx.media3.container.ObuParser;
import com.google.common.base.Ascii;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes6.dex */
public final class Av1ObuUtil {
    private static final byte[] expectedAv1Hdr10PlusPayloadPrefix = {-75, 0, 60, 0, 1, 4};

    private Av1ObuUtil() {
    }

    public static void stripAllT35Metadata(ByteBuffer byteBuffer) {
        stripT35Metadata(byteBuffer, false);
    }

    public static void stripNonHdr10PlusT35Metadata(ByteBuffer byteBuffer) {
        stripT35Metadata(byteBuffer, true);
    }

    private static void stripT35Metadata(ByteBuffer byteBuffer, boolean z) {
        for (ObuParser.Obu obu : ObuParser.split(byteBuffer.asReadOnlyBuffer())) {
            if (obu.type == 5) {
                try {
                    ObuParser.Metadata metadata = ObuParser.Metadata.parse(obu);
                    if (metadata.type == 4 && (!z || !isHdr10PlusMetadata(metadata.payload))) {
                        byteBuffer.put(obu.payload.position(), Ascii.US);
                    }
                } catch (BufferUnderflowException unused) {
                }
            }
        }
    }

    private static boolean isHdr10PlusMetadata(ByteBuffer byteBuffer) {
        if (byteBuffer.remaining() < expectedAv1Hdr10PlusPayloadPrefix.length) {
            return false;
        }
        int iPosition = byteBuffer.position();
        int i = 0;
        while (true) {
            byte[] bArr = expectedAv1Hdr10PlusPayloadPrefix;
            if (i >= bArr.length) {
                return true;
            }
            if (byteBuffer.get(iPosition + i) != bArr[i]) {
                return false;
            }
            i++;
        }
    }
}
