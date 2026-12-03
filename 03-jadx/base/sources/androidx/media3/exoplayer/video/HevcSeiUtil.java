package androidx.media3.exoplayer.video;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes6.dex */
public final class HevcSeiUtil {
    private static final int SEI_PAYLOAD_TYPE_ITU_T_T35 = 4;
    static final int SEI_PAYLOAD_TYPE_UNSPECIFIED = 254;

    private HevcSeiUtil() {
    }

    public static void stripAllT35Metadata(ByteBuffer byteBuffer) {
        int iFindNalUnit;
        int iPosition = byteBuffer.position();
        int iLimit = byteBuffer.limit();
        if (iLimit - iPosition < 4) {
            return;
        }
        while (iPosition < iLimit) {
            int iFindNalUnit2 = findNalUnit(byteBuffer, iPosition, iLimit);
            if (iFindNalUnit2 == iLimit || (iFindNalUnit = iFindNalUnit2 + 3) >= iLimit) {
                return;
            }
            int i = (byteBuffer.get(iFindNalUnit) & 126) >> 1;
            if (i >= 0 && i <= 31) {
                return;
            }
            if (i == 39) {
                int i2 = iFindNalUnit2 + 5;
                iFindNalUnit = findNalUnit(byteBuffer, i2, iLimit);
                int i3 = 0;
                while (i2 < iFindNalUnit) {
                    int i4 = 0;
                    while (i2 < iFindNalUnit) {
                        int i5 = byteBuffer.get(i2) & 255;
                        if (i5 != 3 || i3 < 2) {
                            i3 = i5 == 0 ? i3 + 1 : 0;
                            int i6 = i2 + 1;
                            i4 += i5;
                            if (i5 != 255) {
                                if (i4 == 4) {
                                    byteBuffer.put(i2, (byte) -2);
                                }
                                i2 = i6;
                                break;
                            }
                            i2 = i6;
                        } else {
                            i2++;
                            i3 = 0;
                        }
                    }
                    if (i2 >= iFindNalUnit) {
                        break;
                    }
                    int i7 = 0;
                    while (i2 < iFindNalUnit) {
                        int i8 = byteBuffer.get(i2) & 255;
                        if (i8 != 3 || i3 < 2) {
                            i3 = i8 == 0 ? i3 + 1 : 0;
                            i2++;
                            i7 += i8;
                            if (i8 != 255) {
                                break;
                            }
                        } else {
                            i2++;
                            i3 = 0;
                        }
                    }
                    int i9 = 0;
                    while (i9 < i7 && i2 < iFindNalUnit) {
                        int i10 = i2 + 1;
                        int i11 = byteBuffer.get(i2) & 255;
                        if (i11 != 3 || i3 < 2) {
                            if (i11 == 0) {
                                i3++;
                            }
                            i9++;
                            i2 = i10;
                        } else {
                            i9--;
                        }
                        i3 = 0;
                        i9++;
                        i2 = i10;
                    }
                }
            }
            iPosition = iFindNalUnit;
        }
    }

    private static int findNalUnit(ByteBuffer byteBuffer, int i, int i2) {
        int i3 = 0;
        while (i < i2) {
            int i4 = byteBuffer.get(i) & 255;
            if (i3 >= 2 && i4 == 1) {
                return i - 2;
            }
            i3 = i4 == 0 ? i3 + 1 : 0;
            i++;
        }
        return i2;
    }
}
