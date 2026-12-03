package androidx.media3.extractor.mp4;

import androidx.media3.common.util.ParsableByteArray;
import androidx.media3.extractor.ExtractorInput;
import androidx.media3.extractor.SniffFailure;
import java.io.IOException;

/* JADX INFO: loaded from: classes6.dex */
public final class Sniffer {
    public static final int BRAND_QUICKTIME = 1903435808;
    private static final int[] COMPATIBLE_BRANDS = {1769172845, 1769172786, 1769172787, 1769172788, 1769172789, 1769172790, 1769172793, 1635148593, 1752589105, 1751479857, 1635135537, 1836069937, 1836069938, 862401121, 862401122, 862417462, 862417718, 862414134, 862414646, 1295275552, 1295270176, 1714714144, 1801741417, 1295275600, BRAND_QUICKTIME, 1297305174, 1684175153, 1769172332, 1885955686};
    private static final int SEARCH_LENGTH = 4096;

    public static SniffFailure sniffFragmented(ExtractorInput extractorInput) throws IOException {
        return sniffInternal(extractorInput, true);
    }

    public static SniffFailure sniffUnfragmented(ExtractorInput extractorInput) throws IOException {
        return sniffInternal(extractorInput, false);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x015f  */
    /* JADX WARN: Code duplicated, block: B:102:0x0162  */
    /* JADX WARN: Code duplicated, block: B:104:0x0166 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:105:0x0168  */
    /* JADX WARN: Code duplicated, block: B:107:0x016b  */
    /* JADX WARN: Code duplicated, block: B:109:0x016e A[RETURN] */
    /* JADX WARN: Multi-variable type inference failed */
    private static SniffFailure sniffInternal(ExtractorInput extractorInput, boolean z) throws IOException {
        SniffFailure sniffFailure;
        int i;
        long j;
        int i2;
        int i3;
        int i4;
        boolean z2;
        int[] iArr;
        long length = extractorInput.getLength();
        long j2 = -1;
        long j3 = 4096;
        if (length != -1 && length <= 4096) {
            j3 = length;
        }
        int i5 = (int) j3;
        ParsableByteArray parsableByteArray = new ParsableByteArray(64);
        int i6 = 0;
        int i7 = 0;
        boolean z3 = false;
        while (true) {
            if (i7 < i5) {
                parsableByteArray.reset(8);
                if (extractorInput.peekFully(parsableByteArray.getData(), i6, 8, true)) {
                    long unsignedInt = parsableByteArray.readUnsignedInt();
                    int i8 = parsableByteArray.readInt();
                    if (unsignedInt == 1) {
                        extractorInput.peekFully(parsableByteArray.getData(), 8, 8);
                        i2 = 16;
                        parsableByteArray.setLimit(16);
                        j = parsableByteArray.readLong();
                    } else {
                        if (unsignedInt == 0) {
                            long length2 = extractorInput.getLength();
                            if (length2 != j2) {
                                unsignedInt = (length2 - extractorInput.getPeekPosition()) + ((long) 8);
                            }
                        }
                        j = unsignedInt;
                        i2 = 8;
                    }
                    long j4 = i2;
                    if (j < j4) {
                        sniffFailure = null;
                        if (i8 != 1718773093 || i2 != 8) {
                            return new AtomSizeTooSmallSniffFailure(i8, j, i2);
                        }
                        j = j4;
                    } else {
                        sniffFailure = null;
                    }
                    int i9 = i7 + i2;
                    if (i8 == 1836019574 || i8 == 1970628964) {
                        i5 += (int) j;
                        i3 = i8;
                        if (length != -1 && i5 > length) {
                            i5 = (int) length;
                        }
                        if (i3 == 1836019574) {
                            i7 = i9;
                            j2 = -1;
                            i6 = 0;
                        }
                    } else {
                        i3 = i8;
                    }
                    if (i3 == 1953653099 || i3 == 1835297121 || i3 == 1835626086) {
                        i6 = 0;
                        i7 = i9;
                    } else if (i3 == 1836019558 || i3 == 1836475768) {
                        i = 1;
                    } else {
                        if (i3 == 1835295092) {
                            z3 = true;
                        }
                        if ((i3 != 1937007212 || j <= 1000000) && (((long) i9) + j) - j4 < i5) {
                            int i10 = (int) (j - j4);
                            i7 = i9 + i10;
                            if (i3 != 1718909296) {
                                i4 = 0;
                                if (i10 != 0) {
                                    extractorInput.advancePeekPosition(i10);
                                }
                            } else {
                                if (i10 < 8) {
                                    return new AtomSizeTooSmallSniffFailure(i3, i10, 8);
                                }
                                parsableByteArray.reset(i10);
                                i4 = 0;
                                extractorInput.peekFully(parsableByteArray.getData(), 0, i10);
                                int i11 = parsableByteArray.readInt();
                                if (isCompatibleBrand(i11)) {
                                    z3 = true;
                                }
                                parsableByteArray.skipBytes(4);
                                int iBytesLeft = parsableByteArray.bytesLeft() / 4;
                                if (!z3 && iBytesLeft > 0) {
                                    int[] iArr2 = new int[iBytesLeft];
                                    int i12 = 0;
                                    while (true) {
                                        if (i12 >= iBytesLeft) {
                                            z2 = z3;
                                            iArr = iArr2;
                                            break;
                                        }
                                        int i13 = parsableByteArray.readInt();
                                        iArr2[i12] = i13;
                                        if (isCompatibleBrand(i13)) {
                                            z2 = true;
                                            iArr = iArr2;
                                            break;
                                        }
                                        i12++;
                                    }
                                } else {
                                    z2 = z3;
                                    iArr = sniffFailure;
                                }
                                if (!z2) {
                                    return new UnsupportedBrandsSniffFailure(i11, iArr);
                                }
                                z3 = z2;
                            }
                            i6 = i4;
                        } else {
                            i = 0;
                        }
                    }
                    length = length;
                    j2 = -1;
                }
                if (!z3) {
                    return NoDeclaredBrandSniffFailure.INSTANCE;
                }
                if (z != i) {
                    return sniffFailure;
                }
                if (i != 0) {
                    return IncorrectFragmentationSniffFailure.FILE_FRAGMENTED;
                }
                return IncorrectFragmentationSniffFailure.FILE_NOT_FRAGMENTED;
            }
            sniffFailure = null;
            i = i6;
            if (!z3) {
                return NoDeclaredBrandSniffFailure.INSTANCE;
            }
            if (z != i) {
                return sniffFailure;
            }
            if (i != 0) {
                return IncorrectFragmentationSniffFailure.FILE_FRAGMENTED;
            }
            return IncorrectFragmentationSniffFailure.FILE_NOT_FRAGMENTED;
        }
    }

    private static boolean isCompatibleBrand(int i) {
        if ((i >>> 8) == 3368816) {
            return true;
        }
        for (int i2 : COMPATIBLE_BRANDS) {
            if (i2 == i) {
                return true;
            }
        }
        return false;
    }

    private Sniffer() {
    }
}
