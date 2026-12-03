package org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4;

import android.util.Pair;
import androidx.collection.SieveCacheKt;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.mozilla.thirdparty.com.google.android.exoplayer2.Format;
import org.mozilla.thirdparty.com.google.android.exoplayer2.ParserException;
import org.mozilla.thirdparty.com.google.android.exoplayer2.audio.Ac3Util;
import org.mozilla.thirdparty.com.google.android.exoplayer2.audio.Ac4Util;
import org.mozilla.thirdparty.com.google.android.exoplayer2.drm.DrmInitData;
import org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.GaplessInfoHolder;
import org.mozilla.thirdparty.com.google.android.exoplayer2.metadata.Metadata;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Assertions;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.CodecSpecificDataUtil;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Log;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.MimeTypes;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.ParsableByteArray;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Util;
import org.mozilla.thirdparty.com.google.android.exoplayer2.video.AvcConfig;
import org.mozilla.thirdparty.com.google.android.exoplayer2.video.DolbyVisionConfig;
import org.mozilla.thirdparty.com.google.android.exoplayer2.video.HevcConfig;

/* JADX INFO: loaded from: classes8.dex */
final class AtomParsers {
    private static final int MAX_GAPLESS_TRIM_SIZE_SAMPLES = 4;
    private static final String TAG = "AtomParsers";
    private static final int TYPE_clcp = 1668047728;
    private static final int TYPE_mdta = 1835299937;
    private static final int TYPE_meta = 1835365473;
    private static final int TYPE_sbtl = 1935832172;
    private static final int TYPE_soun = 1936684398;
    private static final int TYPE_subt = 1937072756;
    private static final int TYPE_text = 1952807028;
    private static final int TYPE_vide = 1986618469;
    private static final byte[] opusMagic = Util.getUtf8Bytes("OpusHead");

    private interface SampleSizeBox {
        int getSampleCount();

        boolean isFixedSampleSize();

        int readNextSampleSize();
    }

    private static int getTrackTypeForHdlr(int i) {
        if (i == TYPE_soun) {
            return 1;
        }
        if (i == TYPE_vide) {
            return 2;
        }
        if (i == TYPE_text || i == TYPE_sbtl || i == TYPE_subt || i == TYPE_clcp) {
            return 3;
        }
        return i == 1835365473 ? 4 : -1;
    }

    public static Track parseTrak(Atom.ContainerAtom containerAtom, Atom.LeafAtom leafAtom, long j, DrmInitData drmInitData, boolean z, boolean z2) throws ParserException {
        long[] jArr;
        long[] jArr2;
        Atom.ContainerAtom containerAtomOfType = containerAtom.getContainerAtomOfType(1835297121);
        int trackTypeForHdlr = getTrackTypeForHdlr(parseHdlr(containerAtomOfType.getLeafAtomOfType(1751411826).data));
        if (trackTypeForHdlr == -1) {
            return null;
        }
        TkhdData tkhd = parseTkhd(containerAtom.getLeafAtomOfType(1953196132).data);
        long j2 = j == -9223372036854775807L ? tkhd.duration : j;
        long mvhd = parseMvhd(leafAtom.data);
        long jScaleLargeTimestamp = j2 != -9223372036854775807L ? Util.scaleLargeTimestamp(j2, 1000000L, mvhd) : -9223372036854775807L;
        Atom.ContainerAtom containerAtomOfType2 = containerAtomOfType.getContainerAtomOfType(1835626086).getContainerAtomOfType(1937007212);
        Pair<Long, String> mdhd = parseMdhd(containerAtomOfType.getLeafAtomOfType(1835296868).data);
        StsdData stsd = parseStsd(containerAtomOfType2.getLeafAtomOfType(1937011556).data, tkhd.id, tkhd.rotationDegrees, (String) mdhd.second, drmInitData, z2);
        if (z) {
            jArr = null;
            jArr2 = null;
        } else {
            Pair<long[], long[]> edts = parseEdts(containerAtom.getContainerAtomOfType(1701082227));
            long[] jArr3 = (long[]) edts.first;
            jArr2 = (long[]) edts.second;
            jArr = jArr3;
        }
        if (stsd.format == null) {
            return null;
        }
        return new Track(tkhd.id, trackTypeForHdlr, ((Long) mdhd.first).longValue(), mvhd, jScaleLargeTimestamp, stsd.format, stsd.requiredSampleTransformation, stsd.trackEncryptionBoxes, stsd.nalUnitLengthFieldLength, jArr, jArr2);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0217  */
    /* JADX WARN: Code duplicated, block: B:103:0x0227  */
    /* JADX WARN: Code duplicated, block: B:106:0x023c A[LOOP:9: B:104:0x0236->B:106:0x023c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:110:0x027f  */
    /* JADX WARN: Code duplicated, block: B:112:0x028d  */
    /* JADX WARN: Code duplicated, block: B:114:0x0298  */
    /* JADX WARN: Code duplicated, block: B:120:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:122:0x02ed  */
    /* JADX WARN: Code duplicated, block: B:124:0x02f1  */
    /* JADX WARN: Code duplicated, block: B:132:0x0322  */
    /* JADX WARN: Code duplicated, block: B:142:0x035c  */
    /* JADX WARN: Code duplicated, block: B:143:0x035e  */
    /* JADX WARN: Code duplicated, block: B:147:0x0374  */
    /* JADX WARN: Code duplicated, block: B:149:0x0380  */
    /* JADX WARN: Code duplicated, block: B:152:0x03ab  */
    /* JADX WARN: Code duplicated, block: B:157:0x03ba  */
    /* JADX WARN: Code duplicated, block: B:158:0x03bd  */
    /* JADX WARN: Code duplicated, block: B:160:0x03c3  */
    /* JADX WARN: Code duplicated, block: B:164:0x03e3  */
    /* JADX WARN: Code duplicated, block: B:165:0x03e5  */
    /* JADX WARN: Code duplicated, block: B:168:0x03ea  */
    /* JADX WARN: Code duplicated, block: B:169:0x03ed  */
    /* JADX WARN: Code duplicated, block: B:171:0x03f0  */
    /* JADX WARN: Code duplicated, block: B:172:0x03f3  */
    /* JADX WARN: Code duplicated, block: B:174:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:175:0x03f8  */
    /* JADX WARN: Code duplicated, block: B:177:0x03fc  */
    /* JADX WARN: Code duplicated, block: B:178:0x03ff  */
    /* JADX WARN: Code duplicated, block: B:182:0x040a  */
    /* JADX WARN: Code duplicated, block: B:184:0x0416  */
    /* JADX WARN: Code duplicated, block: B:186:0x0423  */
    /* JADX WARN: Code duplicated, block: B:188:0x0452  */
    /* JADX WARN: Code duplicated, block: B:197:0x01ae A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:198:0x012f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:200:0x019b A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:203:0x012b A[EDGE_INSN: B:203:0x012b->B:55:0x012b BREAK  A[LOOP:1: B:51:0x0114->B:54:0x011c], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:206:0x01c8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:207:0x01bf A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:212:0x03b5 A[ADDED_TO_REGION, EDGE_INSN: B:212:0x03b5->B:155:0x03b5 BREAK  A[LOOP:6: B:150:0x03a5->B:154:0x03b0], REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:217:0x0458 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:37:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:47:0x00df  */
    /* JADX WARN: Code duplicated, block: B:50:0x010e  */
    /* JADX WARN: Code duplicated, block: B:52:0x0116  */
    /* JADX WARN: Code duplicated, block: B:54:0x011c A[LOOP:1: B:51:0x0114->B:54:0x011c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:58:0x0148 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:59:0x014a  */
    /* JADX WARN: Code duplicated, block: B:61:0x014e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:66:0x0169  */
    /* JADX WARN: Code duplicated, block: B:69:0x0171  */
    /* JADX WARN: Code duplicated, block: B:70:0x0174  */
    /* JADX WARN: Code duplicated, block: B:73:0x017a  */
    /* JADX WARN: Code duplicated, block: B:75:0x0180  */
    /* JADX WARN: Code duplicated, block: B:78:0x018d A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:84:0x01b9  */
    /* JADX WARN: Code duplicated, block: B:87:0x01c2 A[LOOP:3: B:83:0x01b7->B:87:0x01c2, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:90:0x01cc A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:97:0x01da  */
    /* JADX WARN: Code duplicated, block: B:99:0x0214  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v17 */
    /* JADX WARN: Type inference failed for: r11v12 */
    /* JADX WARN: Type inference failed for: r11v13, types: [int] */
    /* JADX WARN: Type inference failed for: r11v14, types: [int] */
    /* JADX WARN: Type inference failed for: r11v15, types: [int] */
    /* JADX WARN: Type inference failed for: r11v34 */
    /* JADX WARN: Type inference failed for: r12v10 */
    /* JADX WARN: Type inference failed for: r12v11 */
    /* JADX WARN: Type inference failed for: r12v27 */
    /* JADX WARN: Type inference failed for: r12v28 */
    /* JADX WARN: Type inference failed for: r12v8 */
    /* JADX WARN: Type inference failed for: r12v9 */
    /* JADX WARN: Type inference failed for: r25v11, types: [boolean] */
    /* JADX WARN: Type inference failed for: r25v12 */
    /* JADX WARN: Type inference failed for: r25v7 */
    /* JADX WARN: Type inference failed for: r25v8 */
    /* JADX WARN: Type inference failed for: r25v9 */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v30 */
    /* JADX WARN: Type inference failed for: r3v31 */
    /* JADX WARN: Type inference failed for: r3v8, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v12 */
    /* JADX WARN: Type inference failed for: r8v11, types: [int] */
    /* JADX WARN: Type inference failed for: r8v27 */
    /* JADX WARN: Type inference failed for: r8v28 */
    public static TrackSampleTable parseStbl(Track track, Atom.ContainerAtom containerAtom, GaplessInfoHolder gaplessInfoHolder) throws ParserException {
        SampleSizeBox stz2SampleSizeBox;
        boolean z;
        int unsignedIntToInt;
        int unsignedIntToInt2;
        boolean z2;
        int i;
        boolean z3;
        Track track2;
        int i2;
        long j;
        long[] jArr;
        int[] iArr;
        long[] jArrCopyOf;
        int[] iArrCopyOf;
        int i3;
        long[] jArrCopyOf2;
        int[] iArrCopyOf2;
        long j2;
        int i4;
        long[] jArr2;
        int[] iArr2;
        int[] iArr3;
        long jScaleLargeTimestamp;
        int i5;
        long[] jArr3;
        Track track3;
        int i6;
        int i7;
        boolean z4;
        int[] iArr4;
        int[] iArr5;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int[] iArr6;
        int[] iArr7;
        boolean z5;
        boolean z6;
        boolean z7;
        long[] jArr4;
        int[] iArr8;
        boolean z8;
        int[] iArr9;
        long[] jArr5;
        ?? r11;
        long j3;
        ?? r12;
        ?? r8;
        ?? r3;
        boolean z9;
        long j4;
        int i13;
        int i14;
        boolean z10;
        int i15;
        long j5;
        int[] iArr10;
        int[] iArr11;
        boolean z11;
        int i16;
        int i17;
        int i18;
        long j6;
        long jScaleLargeTimestamp2;
        boolean zCanApplyEditWithGaplessInfo;
        long jScaleLargeTimestamp3;
        long jScaleLargeTimestamp4;
        int i19;
        ParsableByteArray parsableByteArray;
        int unsignedIntToInt3;
        int i20;
        int i21;
        int unsignedIntToInt4;
        SampleSizeBox sampleSizeBox;
        ParsableByteArray parsableByteArray2;
        int i22;
        int i23;
        int i24;
        int i25;
        long j7;
        long j8;
        int i26;
        int i27;
        String str;
        long j9;
        int i28;
        ?? MoveNext;
        int i29;
        int nextSampleSize;
        int i30;
        int unsignedIntToInt5;
        Atom.LeafAtom leafAtomOfType = containerAtom.getLeafAtomOfType(1937011578);
        if (leafAtomOfType != null) {
            stz2SampleSizeBox = new StszSampleSizeBox(leafAtomOfType);
        } else {
            Atom.LeafAtom leafAtomOfType2 = containerAtom.getLeafAtomOfType(1937013298);
            if (leafAtomOfType2 == null) {
                throw new ParserException("Track has no sample table size information");
            }
            stz2SampleSizeBox = new Stz2SampleSizeBox(leafAtomOfType2);
        }
        int sampleCount = stz2SampleSizeBox.getSampleCount();
        if (sampleCount == 0) {
            return new TrackSampleTable(track, new long[0], new int[0], 0, new long[0], new int[0], -9223372036854775807L);
        }
        Atom.LeafAtom leafAtomOfType3 = containerAtom.getLeafAtomOfType(1937007471);
        if (leafAtomOfType3 == null) {
            leafAtomOfType3 = containerAtom.getLeafAtomOfType(1668232756);
            z = true;
        } else {
            z = false;
        }
        ParsableByteArray parsableByteArray3 = leafAtomOfType3.data;
        ParsableByteArray parsableByteArray4 = containerAtom.getLeafAtomOfType(1937011555).data;
        ParsableByteArray parsableByteArray5 = containerAtom.getLeafAtomOfType(1937011827).data;
        Atom.LeafAtom leafAtomOfType4 = containerAtom.getLeafAtomOfType(1937011571);
        ParsableByteArray parsableByteArray6 = null;
        ParsableByteArray parsableByteArray7 = leafAtomOfType4 != null ? leafAtomOfType4.data : null;
        Atom.LeafAtom leafAtomOfType5 = containerAtom.getLeafAtomOfType(1668576371);
        ParsableByteArray parsableByteArray8 = leafAtomOfType5 != null ? leafAtomOfType5.data : null;
        ChunkIterator chunkIterator = new ChunkIterator(parsableByteArray4, parsableByteArray3, z);
        parsableByteArray5.setPosition(12);
        int unsignedIntToInt6 = parsableByteArray5.readUnsignedIntToInt() - 1;
        int unsignedIntToInt7 = parsableByteArray5.readUnsignedIntToInt();
        int unsignedIntToInt8 = parsableByteArray5.readUnsignedIntToInt();
        if (parsableByteArray8 != null) {
            parsableByteArray8.setPosition(12);
            unsignedIntToInt = parsableByteArray8.readUnsignedIntToInt();
        } else {
            unsignedIntToInt = 0;
        }
        int unsignedIntToInt9 = -1;
        if (parsableByteArray7 != null) {
            parsableByteArray7.setPosition(12);
            unsignedIntToInt2 = parsableByteArray7.readUnsignedIntToInt();
            unsignedIntToInt9 = unsignedIntToInt2 > 0 ? parsableByteArray7.readUnsignedIntToInt() - 1 : -1;
            if (stz2SampleSizeBox.isFixedSampleSize()) {
                z2 = false;
                if (!"audio/raw".equals(track.format.sampleMimeType) && unsignedIntToInt6 == 0 && unsignedIntToInt == 0 && unsignedIntToInt2 == 0) {
                    z3 = true;
                    i = 1;
                }
                if (!z3) {
                    jArrCopyOf = new long[sampleCount];
                    i2 = i;
                    iArrCopyOf = new int[sampleCount];
                    j = 0;
                    jArrCopyOf2 = new long[sampleCount];
                    iArrCopyOf2 = new int[sampleCount];
                    i19 = unsignedIntToInt6;
                    parsableByteArray = parsableByteArray8;
                    unsignedIntToInt3 = unsignedIntToInt9;
                    i20 = unsignedIntToInt;
                    i21 = unsignedIntToInt8;
                    unsignedIntToInt4 = unsignedIntToInt7;
                    sampleSizeBox = stz2SampleSizeBox;
                    parsableByteArray2 = parsableByteArray6;
                    i22 = z2 ? 1 : 0;
                    i23 = i22;
                    i3 = i23 == true ? 1 : 0;
                    i24 = i3 == true ? 1 : 0;
                    i25 = i24;
                    j7 = 0;
                    j8 = 0;
                    while (true) {
                        if (i22 < sampleCount) {
                            i26 = i24;
                            i22 = sampleCount;
                            break;
                        }
                        j9 = j8;
                        i28 = i24;
                        MoveNext = i2;
                        while (i28 == 0) {
                            MoveNext = chunkIterator.moveNext();
                            if (MoveNext != 0) {
                                break;
                            }
                            j9 = chunkIterator.offset;
                            i28 = chunkIterator.numSamples;
                            sampleCount = sampleCount;
                            MoveNext = MoveNext;
                        }
                        i29 = sampleCount;
                        if (MoveNext == 0) {
                            Log.w(TAG, "Unexpected end of chunk data");
                            jArrCopyOf = Arrays.copyOf(jArrCopyOf, i22 == true ? 1 : 0);
                            iArrCopyOf = Arrays.copyOf(iArrCopyOf, i22 == true ? 1 : 0);
                            jArrCopyOf2 = Arrays.copyOf(jArrCopyOf2, i22 == true ? 1 : 0);
                            iArrCopyOf2 = Arrays.copyOf(iArrCopyOf2, i22 == true ? 1 : 0);
                            i26 = i28;
                            break;
                        }
                        if (parsableByteArray != null) {
                            unsignedIntToInt5 = i25 == true ? 1 : 0;
                            while (unsignedIntToInt5 == 0 && i20 > 0) {
                                unsignedIntToInt5 = parsableByteArray.readUnsignedIntToInt();
                                i23 = parsableByteArray.readInt();
                                i20--;
                            }
                            i25 = unsignedIntToInt5 - 1;
                        }
                        jArrCopyOf[i22 == true ? 1 : 0] = j9;
                        nextSampleSize = sampleSizeBox.readNextSampleSize();
                        iArrCopyOf[i22 == true ? 1 : 0] = nextSampleSize;
                        if (nextSampleSize > i3) {
                            i3 = nextSampleSize;
                        }
                        jArrCopyOf2[i22 == true ? 1 : 0] = j7 + ((long) i23);
                        if (parsableByteArray2 == null) {
                            i30 = i2;
                        } else {
                            i30 = z2 ? 1 : 0;
                        }
                        iArrCopyOf2[i22 == true ? 1 : 0] = i30;
                        if (i22 == unsignedIntToInt3) {
                            iArrCopyOf2[i22 == true ? 1 : 0] = i2;
                            unsignedIntToInt2--;
                            if (unsignedIntToInt2 > 0) {
                                unsignedIntToInt3 = parsableByteArray2.readUnsignedIntToInt() - 1;
                            }
                        }
                        j7 += (long) i21;
                        unsignedIntToInt4--;
                        if (unsignedIntToInt4 != 0 && i19 > 0) {
                            i19--;
                            unsignedIntToInt4 = parsableByteArray5.readUnsignedIntToInt();
                            i21 = parsableByteArray5.readInt();
                        }
                        long j10 = j9 + ((long) iArrCopyOf[i22 == true ? 1 : 0]);
                        i24 = i28 - 1;
                        i22 = (i22 == true ? 1 : 0) + 1;
                        sampleCount = i29;
                        j8 = j10;
                    }
                    long j11 = j7 + ((long) i23);
                    while (true) {
                        if (i20 > 0) {
                            i27 = i2;
                            break;
                        }
                        if (parsableByteArray.readUnsignedIntToInt() != 0) {
                            i27 = z2 ? 1 : 0;
                            break;
                        }
                        parsableByteArray.readInt();
                        i20--;
                    }
                    if (unsignedIntToInt2 != 0 && unsignedIntToInt4 == 0 && i26 == 0 && i19 == 0 && i25 == 0 && i27 != 0) {
                        track2 = track;
                    } else {
                        StringBuilder sb = new StringBuilder("Inconsistent stbl box for track ");
                        track2 = track;
                        sb.append(track2.id);
                        sb.append(": remainingSynchronizationSamples ");
                        sb.append(unsignedIntToInt2);
                        sb.append(", remainingSamplesAtTimestampDelta ");
                        sb.append(unsignedIntToInt4);
                        sb.append(", remainingSamplesInChunk ");
                        sb.append(i26);
                        sb.append(", remainingTimestampDeltaChanges ");
                        sb.append(i19);
                        sb.append(", remainingSamplesAtTimestampOffset ");
                        sb.append(i25 == true ? 1 : 0 ? 1 : 0);
                        if (i27 == 0) {
                            str = ", ctts invalid";
                        } else {
                            str = "";
                        }
                        sb.append(str);
                        Log.w(TAG, sb.toString());
                    }
                    i4 = i22;
                    j2 = j11;
                } else {
                    track2 = track;
                    i2 = i;
                    j = 0;
                    jArr = new long[chunkIterator.length];
                    iArr = new int[chunkIterator.length];
                    while (chunkIterator.moveNext()) {
                        jArr[chunkIterator.index] = chunkIterator.offset;
                        iArr[chunkIterator.index] = chunkIterator.numSamples;
                    }
                    FixedSampleSizeRechunker.Results resultsRechunk = FixedSampleSizeRechunker.rechunk(Util.getPcmFrameSize(track2.format.pcmEncoding, track2.format.channelCount), jArr, iArr, unsignedIntToInt8);
                    jArrCopyOf = resultsRechunk.offsets;
                    iArrCopyOf = resultsRechunk.sizes;
                    i3 = resultsRechunk.maximumSize;
                    jArrCopyOf2 = resultsRechunk.timestamps;
                    iArrCopyOf2 = resultsRechunk.flags;
                    j2 = resultsRechunk.duration;
                    i4 = sampleCount;
                }
                jArr2 = jArrCopyOf2;
                iArr2 = iArrCopyOf2;
                iArr3 = iArrCopyOf;
                jScaleLargeTimestamp = Util.scaleLargeTimestamp(j2, 1000000L, track2.timescale);
                if (track2.editListDurations == null) {
                    Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track2.timescale);
                    return new TrackSampleTable(track2, jArrCopyOf, iArr3, i3 == true ? 1 : 0, jArr2, iArr2, jScaleLargeTimestamp);
                }
                i5 = i4;
                jArr3 = jArrCopyOf;
                track3 = track2;
                i6 = i3;
                i7 = i2;
                if (track3.editListDurations.length == i7 && track3.type == i7 && jArr2.length >= 2) {
                    j6 = track3.editListMediaTimes[z2 ? 1 : 0];
                    jScaleLargeTimestamp2 = j6 + Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], track3.timescale, track3.movieTimescale);
                    long j12 = j2;
                    zCanApplyEditWithGaplessInfo = canApplyEditWithGaplessInfo(jArr2, j12, j6, jScaleLargeTimestamp2);
                    jArr2 = jArr2;
                    j2 = j12;
                    if (zCanApplyEditWithGaplessInfo) {
                        jScaleLargeTimestamp3 = Util.scaleLargeTimestamp(j6 - jArr2[z2 ? 1 : 0], track3.format.sampleRate, track3.timescale);
                        jScaleLargeTimestamp4 = Util.scaleLargeTimestamp(j2 - jScaleLargeTimestamp2, track3.format.sampleRate, track3.timescale);
                        if ((jScaleLargeTimestamp3 == j || jScaleLargeTimestamp4 != j) && jScaleLargeTimestamp3 <= SieveCacheKt.NodeLinkMask && jScaleLargeTimestamp4 <= SieveCacheKt.NodeLinkMask) {
                            gaplessInfoHolder.encoderDelay = (int) jScaleLargeTimestamp3;
                            gaplessInfoHolder.encoderPadding = (int) jScaleLargeTimestamp4;
                            Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track3.timescale);
                            return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], 1000000L, track3.movieTimescale));
                        }
                    }
                }
                if (track3.editListDurations.length != 1 && track3.editListDurations[z2 ? 1 : 0] == j) {
                    long j13 = track3.editListMediaTimes[z2 ? 1 : 0];
                    for (int i31 = z2 ? 1 : 0; i31 < jArr2.length; i31++) {
                        jArr2[i31] = Util.scaleLargeTimestamp(jArr2[i31] - j13, 1000000L, track3.timescale);
                    }
                    return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(j2 - j13, 1000000L, track3.timescale));
                }
                if (track3.type == 1) {
                    z4 = true;
                } else {
                    z4 = z2 ? 1 : 0;
                }
                iArr4 = new int[track3.editListDurations.length];
                iArr5 = new int[track3.editListDurations.length];
                i8 = z2 ? 1 : 0;
                i9 = i8;
                i10 = i9 == true ? 1 : 0;
                i11 = i10;
                while (i8 < track3.editListDurations.length) {
                    i15 = i9;
                    j5 = track3.editListMediaTimes[i8];
                    if (j5 != -1) {
                        iArr10 = iArr4;
                        iArr11 = iArr5;
                        long jScaleLargeTimestamp5 = Util.scaleLargeTimestamp(track3.editListDurations[i8], track3.timescale, track3.movieTimescale);
                        iArr10[i8] = Util.binarySearchFloor(jArr2, j5, true, true);
                        long j14 = j5 + jScaleLargeTimestamp5;
                        z11 = z2;
                        iArr11[i8] = Util.binarySearchCeil(jArr2, j14, z4, z11);
                        while (true) {
                            i16 = iArr10[i8];
                            i17 = iArr11[i8];
                            if (i16 >= i17 || (iArr2[i16] & 1) != 0) {
                                break;
                            }
                            iArr10[i8] = i16 + 1;
                        }
                        i10 += i17 - i16;
                        if (i11 != i16) {
                            i18 = 1;
                        } else {
                            i18 = z11 ? 1 : 0;
                        }
                        i9 = (i15 == true ? 1 : 0) | i18;
                        i11 = i17;
                    } else {
                        iArr10 = iArr4;
                        iArr11 = iArr5;
                        z11 = z2;
                        i9 = i15 == true ? 1 : 0;
                    }
                    i8++;
                    i6 = i6;
                    z2 = z11;
                    iArr4 = iArr10;
                    iArr5 = iArr11;
                }
                i12 = i6;
                iArr6 = iArr4;
                iArr7 = iArr5;
                int i32 = i9;
                z5 = z2;
                if (i10 != i5) {
                    z6 = true;
                } else {
                    z6 = z5;
                }
                z7 = (i32 == true ? 1 : 0) | z6;
                if (z7 != 0) {
                    jArr4 = new long[i10];
                } else {
                    jArr4 = jArr3;
                }
                if (z7 != 0) {
                    iArr8 = new int[i10];
                } else {
                    iArr8 = iArr3;
                }
                if (z7 != 0) {
                    z8 = z5;
                } else {
                    z8 = i12 == true ? 1 : 0;
                }
                if (z7 != 0) {
                    iArr9 = new int[i10];
                } else {
                    iArr9 = iArr2;
                }
                jArr5 = new long[i10];
                r11 = z5;
                j3 = j;
                z9 = z7;
                r3 = iArr3;
                r8 = z5;
                r12 = z8;
                while (r8 < track3.editListDurations.length) {
                    j4 = track3.editListMediaTimes[r8];
                    i13 = iArr6[r8];
                    i14 = iArr7[r8];
                    z10 = z9;
                    if (z9 != 0) {
                        int i33 = i14 - i13;
                        System.arraycopy(jArr3, i13, jArr4, r11, i33);
                        System.arraycopy(r3, i13, iArr8, r11, i33);
                        System.arraycopy(iArr2, i13, iArr9, r11, i33);
                    }
                    while (i13 < i14) {
                        long[] jArr6 = jArr3;
                        ?? r0 = r3;
                        long[] jArr7 = jArr4;
                        long[] jArr8 = jArr2;
                        long j15 = j;
                        jArr5[r11] = Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale) + Util.scaleLargeTimestamp(Math.max(j15, jArr2[i13] - j4), 1000000L, track3.timescale);
                        if (z10 == 0 && iArr8[r11] > r12) {
                            r12 = r0[i13];
                        }
                        r11++;
                        i13++;
                        r3 = r0;
                        j = j15;
                        jArr2 = jArr8;
                        jArr3 = jArr6;
                        jArr4 = jArr7;
                    }
                    j3 += track3.editListDurations[r8];
                    jArr2 = jArr2;
                    jArr3 = jArr3;
                    jArr4 = jArr4;
                    z9 = z10;
                    r3 = r3;
                    r8++;
                    r11 = r11;
                    r12 = r12;
                }
                return new TrackSampleTable(track3, jArr4, iArr8, r12 == true ? 1 : 0, jArr5, iArr9, Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale));
            }
            z2 = false;
            i = 1;
            z3 = z2 ? 1 : 0;
            if (!z3) {
                jArrCopyOf = new long[sampleCount];
                i2 = i;
                iArrCopyOf = new int[sampleCount];
                j = 0;
                jArrCopyOf2 = new long[sampleCount];
                iArrCopyOf2 = new int[sampleCount];
                i19 = unsignedIntToInt6;
                parsableByteArray = parsableByteArray8;
                unsignedIntToInt3 = unsignedIntToInt9;
                i20 = unsignedIntToInt;
                i21 = unsignedIntToInt8;
                unsignedIntToInt4 = unsignedIntToInt7;
                sampleSizeBox = stz2SampleSizeBox;
                parsableByteArray2 = parsableByteArray6;
                i22 = z2 ? 1 : 0;
                i23 = i22;
                i3 = i23 == true ? 1 : 0;
                i24 = i3 == true ? 1 : 0;
                i25 = i24;
                j7 = 0;
                j8 = 0;
                while (true) {
                    if (i22 < sampleCount) {
                        i26 = i24;
                        i22 = sampleCount;
                        break;
                    }
                    j9 = j8;
                    i28 = i24;
                    MoveNext = i2;
                    while (i28 == 0) {
                        MoveNext = chunkIterator.moveNext();
                        if (MoveNext != 0) {
                            break;
                            break;
                        }
                        j9 = chunkIterator.offset;
                        i28 = chunkIterator.numSamples;
                        sampleCount = sampleCount;
                        MoveNext = MoveNext;
                    }
                    i29 = sampleCount;
                    if (MoveNext == 0) {
                        Log.w(TAG, "Unexpected end of chunk data");
                        jArrCopyOf = Arrays.copyOf(jArrCopyOf, i22 == true ? 1 : 0);
                        iArrCopyOf = Arrays.copyOf(iArrCopyOf, i22 == true ? 1 : 0);
                        jArrCopyOf2 = Arrays.copyOf(jArrCopyOf2, i22 == true ? 1 : 0);
                        iArrCopyOf2 = Arrays.copyOf(iArrCopyOf2, i22 == true ? 1 : 0);
                        i26 = i28;
                        break;
                    }
                    if (parsableByteArray != null) {
                        unsignedIntToInt5 = i25 == true ? 1 : 0;
                        while (unsignedIntToInt5 == 0) {
                            unsignedIntToInt5 = parsableByteArray.readUnsignedIntToInt();
                            i23 = parsableByteArray.readInt();
                            i20--;
                        }
                        i25 = unsignedIntToInt5 - 1;
                    }
                    jArrCopyOf[i22 == true ? 1 : 0] = j9;
                    nextSampleSize = sampleSizeBox.readNextSampleSize();
                    iArrCopyOf[i22 == true ? 1 : 0] = nextSampleSize;
                    if (nextSampleSize > i3) {
                        i3 = nextSampleSize;
                    }
                    jArrCopyOf2[i22 == true ? 1 : 0] = j7 + ((long) i23);
                    if (parsableByteArray2 == null) {
                        i30 = i2;
                    } else {
                        i30 = z2 ? 1 : 0;
                    }
                    iArrCopyOf2[i22 == true ? 1 : 0] = i30;
                    if (i22 == unsignedIntToInt3) {
                        iArrCopyOf2[i22 == true ? 1 : 0] = i2;
                        unsignedIntToInt2--;
                        if (unsignedIntToInt2 > 0) {
                            unsignedIntToInt3 = parsableByteArray2.readUnsignedIntToInt() - 1;
                        }
                    }
                    j7 += (long) i21;
                    unsignedIntToInt4--;
                    if (unsignedIntToInt4 != 0) {
                    }
                    long j16 = j9 + ((long) iArrCopyOf[i22 == true ? 1 : 0]);
                    i24 = i28 - 1;
                    i22 = (i22 == true ? 1 : 0) + 1;
                    sampleCount = i29;
                    j8 = j16;
                }
                long j17 = j7 + ((long) i23);
                while (true) {
                    if (i20 > 0) {
                        i27 = i2;
                        break;
                    }
                    if (parsableByteArray.readUnsignedIntToInt() != 0) {
                        i27 = z2 ? 1 : 0;
                        break;
                    }
                    parsableByteArray.readInt();
                    i20--;
                }
                if (unsignedIntToInt2 != 0) {
                    StringBuilder sb2 = new StringBuilder("Inconsistent stbl box for track ");
                    track2 = track;
                    sb2.append(track2.id);
                    sb2.append(": remainingSynchronizationSamples ");
                    sb2.append(unsignedIntToInt2);
                    sb2.append(", remainingSamplesAtTimestampDelta ");
                    sb2.append(unsignedIntToInt4);
                    sb2.append(", remainingSamplesInChunk ");
                    sb2.append(i26);
                    sb2.append(", remainingTimestampDeltaChanges ");
                    sb2.append(i19);
                    sb2.append(", remainingSamplesAtTimestampOffset ");
                    sb2.append(i25 == true ? 1 : 0 ? 1 : 0);
                    if (i27 == 0) {
                        str = ", ctts invalid";
                    } else {
                        str = "";
                    }
                    sb2.append(str);
                    Log.w(TAG, sb2.toString());
                } else {
                    StringBuilder sb3 = new StringBuilder("Inconsistent stbl box for track ");
                    track2 = track;
                    sb3.append(track2.id);
                    sb3.append(": remainingSynchronizationSamples ");
                    sb3.append(unsignedIntToInt2);
                    sb3.append(", remainingSamplesAtTimestampDelta ");
                    sb3.append(unsignedIntToInt4);
                    sb3.append(", remainingSamplesInChunk ");
                    sb3.append(i26);
                    sb3.append(", remainingTimestampDeltaChanges ");
                    sb3.append(i19);
                    sb3.append(", remainingSamplesAtTimestampOffset ");
                    sb3.append(i25 == true ? 1 : 0 ? 1 : 0);
                    if (i27 == 0) {
                        str = ", ctts invalid";
                    } else {
                        str = "";
                    }
                    sb3.append(str);
                    Log.w(TAG, sb3.toString());
                }
                i4 = i22;
                j2 = j17;
            } else {
                track2 = track;
                i2 = i;
                j = 0;
                jArr = new long[chunkIterator.length];
                iArr = new int[chunkIterator.length];
                while (chunkIterator.moveNext()) {
                    jArr[chunkIterator.index] = chunkIterator.offset;
                    iArr[chunkIterator.index] = chunkIterator.numSamples;
                }
                FixedSampleSizeRechunker.Results resultsRechunk2 = FixedSampleSizeRechunker.rechunk(Util.getPcmFrameSize(track2.format.pcmEncoding, track2.format.channelCount), jArr, iArr, unsignedIntToInt8);
                jArrCopyOf = resultsRechunk2.offsets;
                iArrCopyOf = resultsRechunk2.sizes;
                i3 = resultsRechunk2.maximumSize;
                jArrCopyOf2 = resultsRechunk2.timestamps;
                iArrCopyOf2 = resultsRechunk2.flags;
                j2 = resultsRechunk2.duration;
                i4 = sampleCount;
            }
            jArr2 = jArrCopyOf2;
            iArr2 = iArrCopyOf2;
            iArr3 = iArrCopyOf;
            jScaleLargeTimestamp = Util.scaleLargeTimestamp(j2, 1000000L, track2.timescale);
            if (track2.editListDurations == null) {
                Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track2.timescale);
                return new TrackSampleTable(track2, jArrCopyOf, iArr3, i3 == true ? 1 : 0, jArr2, iArr2, jScaleLargeTimestamp);
            }
            i5 = i4;
            jArr3 = jArrCopyOf;
            track3 = track2;
            i6 = i3;
            i7 = i2;
            if (track3.editListDurations.length == i7) {
                j6 = track3.editListMediaTimes[z2 ? 1 : 0];
                jScaleLargeTimestamp2 = j6 + Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], track3.timescale, track3.movieTimescale);
                long j18 = j2;
                zCanApplyEditWithGaplessInfo = canApplyEditWithGaplessInfo(jArr2, j18, j6, jScaleLargeTimestamp2);
                jArr2 = jArr2;
                j2 = j18;
                if (zCanApplyEditWithGaplessInfo) {
                    jScaleLargeTimestamp3 = Util.scaleLargeTimestamp(j6 - jArr2[z2 ? 1 : 0], track3.format.sampleRate, track3.timescale);
                    jScaleLargeTimestamp4 = Util.scaleLargeTimestamp(j2 - jScaleLargeTimestamp2, track3.format.sampleRate, track3.timescale);
                    if (jScaleLargeTimestamp3 == j) {
                        gaplessInfoHolder.encoderDelay = (int) jScaleLargeTimestamp3;
                        gaplessInfoHolder.encoderPadding = (int) jScaleLargeTimestamp4;
                        Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track3.timescale);
                        return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], 1000000L, track3.movieTimescale));
                    }
                    gaplessInfoHolder.encoderDelay = (int) jScaleLargeTimestamp3;
                    gaplessInfoHolder.encoderPadding = (int) jScaleLargeTimestamp4;
                    Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track3.timescale);
                    return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], 1000000L, track3.movieTimescale));
                }
            }
            if (track3.editListDurations.length != 1) {
            }
            if (track3.type == 1) {
                z4 = true;
            } else {
                z4 = z2 ? 1 : 0;
            }
            iArr4 = new int[track3.editListDurations.length];
            iArr5 = new int[track3.editListDurations.length];
            i8 = z2 ? 1 : 0;
            i9 = i8;
            i10 = i9 == true ? 1 : 0;
            i11 = i10;
            while (i8 < track3.editListDurations.length) {
                i15 = i9;
                j5 = track3.editListMediaTimes[i8];
                if (j5 != -1) {
                    iArr10 = iArr4;
                    iArr11 = iArr5;
                    long jScaleLargeTimestamp6 = Util.scaleLargeTimestamp(track3.editListDurations[i8], track3.timescale, track3.movieTimescale);
                    iArr10[i8] = Util.binarySearchFloor(jArr2, j5, true, true);
                    long j19 = j5 + jScaleLargeTimestamp6;
                    z11 = z2;
                    iArr11[i8] = Util.binarySearchCeil(jArr2, j19, z4, z11);
                    while (true) {
                        i16 = iArr10[i8];
                        i17 = iArr11[i8];
                        if (i16 >= i17) {
                            break;
                        }
                        break;
                        break;
                        iArr10[i8] = i16 + 1;
                    }
                    i10 += i17 - i16;
                    if (i11 != i16) {
                        i18 = 1;
                    } else {
                        i18 = z11 ? 1 : 0;
                    }
                    i9 = (i15 == true ? 1 : 0) | i18;
                    i11 = i17;
                } else {
                    iArr10 = iArr4;
                    iArr11 = iArr5;
                    z11 = z2;
                    i9 = i15 == true ? 1 : 0;
                }
                i8++;
                i6 = i6;
                z2 = z11;
                iArr4 = iArr10;
                iArr5 = iArr11;
            }
            i12 = i6;
            iArr6 = iArr4;
            iArr7 = iArr5;
            int i34 = i9;
            z5 = z2;
            if (i10 != i5) {
                z6 = true;
            } else {
                z6 = z5;
            }
            z7 = (i34 == true ? 1 : 0) | z6;
            if (z7 != 0) {
                jArr4 = new long[i10];
            } else {
                jArr4 = jArr3;
            }
            if (z7 != 0) {
                iArr8 = new int[i10];
            } else {
                iArr8 = iArr3;
            }
            if (z7 != 0) {
                z8 = z5;
            } else {
                z8 = i12 == true ? 1 : 0;
            }
            if (z7 != 0) {
                iArr9 = new int[i10];
            } else {
                iArr9 = iArr2;
            }
            jArr5 = new long[i10];
            r11 = z5;
            j3 = j;
            z9 = z7;
            r3 = iArr3;
            r8 = z5;
            r12 = z8;
            while (r8 < track3.editListDurations.length) {
                j4 = track3.editListMediaTimes[r8];
                i13 = iArr6[r8];
                i14 = iArr7[r8];
                z10 = z9;
                if (z9 != 0) {
                    int i35 = i14 - i13;
                    System.arraycopy(jArr3, i13, jArr4, r11, i35);
                    System.arraycopy(r3, i13, iArr8, r11, i35);
                    System.arraycopy(iArr2, i13, iArr9, r11, i35);
                }
                while (i13 < i14) {
                    long[] jArr9 = jArr3;
                    ?? r1 = r3;
                    long[] jArr10 = jArr4;
                    long[] jArr11 = jArr2;
                    long j110 = j;
                    jArr5[r11] = Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale) + Util.scaleLargeTimestamp(Math.max(j110, jArr2[i13] - j4), 1000000L, track3.timescale);
                    if (z10 == 0) {
                    }
                    r11++;
                    i13++;
                    r3 = r1;
                    j = j110;
                    jArr2 = jArr11;
                    jArr3 = jArr9;
                    jArr4 = jArr10;
                }
                j3 += track3.editListDurations[r8];
                jArr2 = jArr2;
                jArr3 = jArr3;
                jArr4 = jArr4;
                z9 = z10;
                r3 = r3;
                r8++;
                r11 = r11;
                r12 = r12;
            }
            return new TrackSampleTable(track3, jArr4, iArr8, r12 == true ? 1 : 0, jArr5, iArr9, Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale));
        }
        unsignedIntToInt2 = 0;
        parsableByteArray6 = parsableByteArray7;
        if (stz2SampleSizeBox.isFixedSampleSize()) {
            z2 = false;
            if (!"audio/raw".equals(track.format.sampleMimeType)) {
            }
            if (!z3) {
                jArrCopyOf = new long[sampleCount];
                i2 = i;
                iArrCopyOf = new int[sampleCount];
                j = 0;
                jArrCopyOf2 = new long[sampleCount];
                iArrCopyOf2 = new int[sampleCount];
                i19 = unsignedIntToInt6;
                parsableByteArray = parsableByteArray8;
                unsignedIntToInt3 = unsignedIntToInt9;
                i20 = unsignedIntToInt;
                i21 = unsignedIntToInt8;
                unsignedIntToInt4 = unsignedIntToInt7;
                sampleSizeBox = stz2SampleSizeBox;
                parsableByteArray2 = parsableByteArray6;
                i22 = z2 ? 1 : 0;
                i23 = i22;
                i3 = i23 == true ? 1 : 0;
                i24 = i3 == true ? 1 : 0;
                i25 = i24;
                j7 = 0;
                j8 = 0;
                while (true) {
                    if (i22 < sampleCount) {
                        i26 = i24;
                        i22 = sampleCount;
                        break;
                    }
                    j9 = j8;
                    i28 = i24;
                    MoveNext = i2;
                    while (i28 == 0) {
                        MoveNext = chunkIterator.moveNext();
                        if (MoveNext != 0) {
                            break;
                            break;
                        }
                        j9 = chunkIterator.offset;
                        i28 = chunkIterator.numSamples;
                        sampleCount = sampleCount;
                        MoveNext = MoveNext;
                    }
                    i29 = sampleCount;
                    if (MoveNext == 0) {
                        Log.w(TAG, "Unexpected end of chunk data");
                        jArrCopyOf = Arrays.copyOf(jArrCopyOf, i22 == true ? 1 : 0);
                        iArrCopyOf = Arrays.copyOf(iArrCopyOf, i22 == true ? 1 : 0);
                        jArrCopyOf2 = Arrays.copyOf(jArrCopyOf2, i22 == true ? 1 : 0);
                        iArrCopyOf2 = Arrays.copyOf(iArrCopyOf2, i22 == true ? 1 : 0);
                        i26 = i28;
                        break;
                    }
                    if (parsableByteArray != null) {
                        unsignedIntToInt5 = i25 == true ? 1 : 0;
                        while (unsignedIntToInt5 == 0) {
                            unsignedIntToInt5 = parsableByteArray.readUnsignedIntToInt();
                            i23 = parsableByteArray.readInt();
                            i20--;
                        }
                        i25 = unsignedIntToInt5 - 1;
                    }
                    jArrCopyOf[i22 == true ? 1 : 0] = j9;
                    nextSampleSize = sampleSizeBox.readNextSampleSize();
                    iArrCopyOf[i22 == true ? 1 : 0] = nextSampleSize;
                    if (nextSampleSize > i3) {
                        i3 = nextSampleSize;
                    }
                    jArrCopyOf2[i22 == true ? 1 : 0] = j7 + ((long) i23);
                    if (parsableByteArray2 == null) {
                        i30 = i2;
                    } else {
                        i30 = z2 ? 1 : 0;
                    }
                    iArrCopyOf2[i22 == true ? 1 : 0] = i30;
                    if (i22 == unsignedIntToInt3) {
                        iArrCopyOf2[i22 == true ? 1 : 0] = i2;
                        unsignedIntToInt2--;
                        if (unsignedIntToInt2 > 0) {
                            unsignedIntToInt3 = parsableByteArray2.readUnsignedIntToInt() - 1;
                        }
                    }
                    j7 += (long) i21;
                    unsignedIntToInt4--;
                    if (unsignedIntToInt4 != 0) {
                    }
                    long j111 = j9 + ((long) iArrCopyOf[i22 == true ? 1 : 0]);
                    i24 = i28 - 1;
                    i22 = (i22 == true ? 1 : 0) + 1;
                    sampleCount = i29;
                    j8 = j111;
                }
                long j112 = j7 + ((long) i23);
                while (true) {
                    if (i20 > 0) {
                        i27 = i2;
                        break;
                    }
                    if (parsableByteArray.readUnsignedIntToInt() != 0) {
                        i27 = z2 ? 1 : 0;
                        break;
                    }
                    parsableByteArray.readInt();
                    i20--;
                }
                if (unsignedIntToInt2 != 0) {
                    StringBuilder sb4 = new StringBuilder("Inconsistent stbl box for track ");
                    track2 = track;
                    sb4.append(track2.id);
                    sb4.append(": remainingSynchronizationSamples ");
                    sb4.append(unsignedIntToInt2);
                    sb4.append(", remainingSamplesAtTimestampDelta ");
                    sb4.append(unsignedIntToInt4);
                    sb4.append(", remainingSamplesInChunk ");
                    sb4.append(i26);
                    sb4.append(", remainingTimestampDeltaChanges ");
                    sb4.append(i19);
                    sb4.append(", remainingSamplesAtTimestampOffset ");
                    sb4.append(i25 == true ? 1 : 0 ? 1 : 0);
                    if (i27 == 0) {
                        str = ", ctts invalid";
                    } else {
                        str = "";
                    }
                    sb4.append(str);
                    Log.w(TAG, sb4.toString());
                } else {
                    StringBuilder sb5 = new StringBuilder("Inconsistent stbl box for track ");
                    track2 = track;
                    sb5.append(track2.id);
                    sb5.append(": remainingSynchronizationSamples ");
                    sb5.append(unsignedIntToInt2);
                    sb5.append(", remainingSamplesAtTimestampDelta ");
                    sb5.append(unsignedIntToInt4);
                    sb5.append(", remainingSamplesInChunk ");
                    sb5.append(i26);
                    sb5.append(", remainingTimestampDeltaChanges ");
                    sb5.append(i19);
                    sb5.append(", remainingSamplesAtTimestampOffset ");
                    sb5.append(i25 == true ? 1 : 0 ? 1 : 0);
                    if (i27 == 0) {
                        str = ", ctts invalid";
                    } else {
                        str = "";
                    }
                    sb5.append(str);
                    Log.w(TAG, sb5.toString());
                }
                i4 = i22;
                j2 = j112;
            } else {
                track2 = track;
                i2 = i;
                j = 0;
                jArr = new long[chunkIterator.length];
                iArr = new int[chunkIterator.length];
                while (chunkIterator.moveNext()) {
                    jArr[chunkIterator.index] = chunkIterator.offset;
                    iArr[chunkIterator.index] = chunkIterator.numSamples;
                }
                FixedSampleSizeRechunker.Results resultsRechunk3 = FixedSampleSizeRechunker.rechunk(Util.getPcmFrameSize(track2.format.pcmEncoding, track2.format.channelCount), jArr, iArr, unsignedIntToInt8);
                jArrCopyOf = resultsRechunk3.offsets;
                iArrCopyOf = resultsRechunk3.sizes;
                i3 = resultsRechunk3.maximumSize;
                jArrCopyOf2 = resultsRechunk3.timestamps;
                iArrCopyOf2 = resultsRechunk3.flags;
                j2 = resultsRechunk3.duration;
                i4 = sampleCount;
            }
            jArr2 = jArrCopyOf2;
            iArr2 = iArrCopyOf2;
            iArr3 = iArrCopyOf;
            jScaleLargeTimestamp = Util.scaleLargeTimestamp(j2, 1000000L, track2.timescale);
            if (track2.editListDurations == null) {
                Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track2.timescale);
                return new TrackSampleTable(track2, jArrCopyOf, iArr3, i3 == true ? 1 : 0, jArr2, iArr2, jScaleLargeTimestamp);
            }
            i5 = i4;
            jArr3 = jArrCopyOf;
            track3 = track2;
            i6 = i3;
            i7 = i2;
            if (track3.editListDurations.length == i7) {
                j6 = track3.editListMediaTimes[z2 ? 1 : 0];
                jScaleLargeTimestamp2 = j6 + Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], track3.timescale, track3.movieTimescale);
                long j113 = j2;
                zCanApplyEditWithGaplessInfo = canApplyEditWithGaplessInfo(jArr2, j113, j6, jScaleLargeTimestamp2);
                jArr2 = jArr2;
                j2 = j113;
                if (zCanApplyEditWithGaplessInfo) {
                    jScaleLargeTimestamp3 = Util.scaleLargeTimestamp(j6 - jArr2[z2 ? 1 : 0], track3.format.sampleRate, track3.timescale);
                    jScaleLargeTimestamp4 = Util.scaleLargeTimestamp(j2 - jScaleLargeTimestamp2, track3.format.sampleRate, track3.timescale);
                    if (jScaleLargeTimestamp3 == j) {
                        gaplessInfoHolder.encoderDelay = (int) jScaleLargeTimestamp3;
                        gaplessInfoHolder.encoderPadding = (int) jScaleLargeTimestamp4;
                        Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track3.timescale);
                        return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], 1000000L, track3.movieTimescale));
                    }
                    gaplessInfoHolder.encoderDelay = (int) jScaleLargeTimestamp3;
                    gaplessInfoHolder.encoderPadding = (int) jScaleLargeTimestamp4;
                    Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track3.timescale);
                    return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], 1000000L, track3.movieTimescale));
                }
            }
            if (track3.editListDurations.length != 1) {
            }
            if (track3.type == 1) {
                z4 = true;
            } else {
                z4 = z2 ? 1 : 0;
            }
            iArr4 = new int[track3.editListDurations.length];
            iArr5 = new int[track3.editListDurations.length];
            i8 = z2 ? 1 : 0;
            i9 = i8;
            i10 = i9 == true ? 1 : 0;
            i11 = i10;
            while (i8 < track3.editListDurations.length) {
                i15 = i9;
                j5 = track3.editListMediaTimes[i8];
                if (j5 != -1) {
                    iArr10 = iArr4;
                    iArr11 = iArr5;
                    long jScaleLargeTimestamp7 = Util.scaleLargeTimestamp(track3.editListDurations[i8], track3.timescale, track3.movieTimescale);
                    iArr10[i8] = Util.binarySearchFloor(jArr2, j5, true, true);
                    long j114 = j5 + jScaleLargeTimestamp7;
                    z11 = z2;
                    iArr11[i8] = Util.binarySearchCeil(jArr2, j114, z4, z11);
                    while (true) {
                        i16 = iArr10[i8];
                        i17 = iArr11[i8];
                        if (i16 >= i17) {
                            break;
                            break;
                        }
                        break;
                        break;
                        iArr10[i8] = i16 + 1;
                    }
                    i10 += i17 - i16;
                    if (i11 != i16) {
                        i18 = 1;
                    } else {
                        i18 = z11 ? 1 : 0;
                    }
                    i9 = (i15 == true ? 1 : 0) | i18;
                    i11 = i17;
                } else {
                    iArr10 = iArr4;
                    iArr11 = iArr5;
                    z11 = z2;
                    i9 = i15 == true ? 1 : 0;
                }
                i8++;
                i6 = i6;
                z2 = z11;
                iArr4 = iArr10;
                iArr5 = iArr11;
            }
            i12 = i6;
            iArr6 = iArr4;
            iArr7 = iArr5;
            int i36 = i9;
            z5 = z2;
            if (i10 != i5) {
                z6 = true;
            } else {
                z6 = z5;
            }
            z7 = (i36 == true ? 1 : 0) | z6;
            if (z7 != 0) {
                jArr4 = new long[i10];
            } else {
                jArr4 = jArr3;
            }
            if (z7 != 0) {
                iArr8 = new int[i10];
            } else {
                iArr8 = iArr3;
            }
            if (z7 != 0) {
                z8 = z5;
            } else {
                z8 = i12 == true ? 1 : 0;
            }
            if (z7 != 0) {
                iArr9 = new int[i10];
            } else {
                iArr9 = iArr2;
            }
            jArr5 = new long[i10];
            r11 = z5;
            j3 = j;
            z9 = z7;
            r3 = iArr3;
            r8 = z5;
            r12 = z8;
            while (r8 < track3.editListDurations.length) {
                j4 = track3.editListMediaTimes[r8];
                i13 = iArr6[r8];
                i14 = iArr7[r8];
                z10 = z9;
                if (z9 != 0) {
                    int i37 = i14 - i13;
                    System.arraycopy(jArr3, i13, jArr4, r11, i37);
                    System.arraycopy(r3, i13, iArr8, r11, i37);
                    System.arraycopy(iArr2, i13, iArr9, r11, i37);
                }
                while (i13 < i14) {
                    long[] jArr12 = jArr3;
                    ?? r2 = r3;
                    long[] jArr13 = jArr4;
                    long[] jArr14 = jArr2;
                    long j115 = j;
                    jArr5[r11] = Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale) + Util.scaleLargeTimestamp(Math.max(j115, jArr2[i13] - j4), 1000000L, track3.timescale);
                    if (z10 == 0) {
                    }
                    r11++;
                    i13++;
                    r3 = r2;
                    j = j115;
                    jArr2 = jArr14;
                    jArr3 = jArr12;
                    jArr4 = jArr13;
                }
                j3 += track3.editListDurations[r8];
                jArr2 = jArr2;
                jArr3 = jArr3;
                jArr4 = jArr4;
                z9 = z10;
                r3 = r3;
                r8++;
                r11 = r11;
                r12 = r12;
            }
            return new TrackSampleTable(track3, jArr4, iArr8, r12 == true ? 1 : 0, jArr5, iArr9, Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale));
        }
        z2 = false;
        i = 1;
        z3 = z2 ? 1 : 0;
        if (!z3) {
            jArrCopyOf = new long[sampleCount];
            i2 = i;
            iArrCopyOf = new int[sampleCount];
            j = 0;
            jArrCopyOf2 = new long[sampleCount];
            iArrCopyOf2 = new int[sampleCount];
            i19 = unsignedIntToInt6;
            parsableByteArray = parsableByteArray8;
            unsignedIntToInt3 = unsignedIntToInt9;
            i20 = unsignedIntToInt;
            i21 = unsignedIntToInt8;
            unsignedIntToInt4 = unsignedIntToInt7;
            sampleSizeBox = stz2SampleSizeBox;
            parsableByteArray2 = parsableByteArray6;
            i22 = z2 ? 1 : 0;
            i23 = i22;
            i3 = i23 == true ? 1 : 0;
            i24 = i3 == true ? 1 : 0;
            i25 = i24;
            j7 = 0;
            j8 = 0;
            while (true) {
                if (i22 < sampleCount) {
                    i26 = i24;
                    i22 = sampleCount;
                    break;
                }
                j9 = j8;
                i28 = i24;
                MoveNext = i2;
                while (i28 == 0) {
                    MoveNext = chunkIterator.moveNext();
                    if (MoveNext != 0) {
                        break;
                        break;
                    }
                    j9 = chunkIterator.offset;
                    i28 = chunkIterator.numSamples;
                    sampleCount = sampleCount;
                    MoveNext = MoveNext;
                }
                i29 = sampleCount;
                if (MoveNext == 0) {
                    Log.w(TAG, "Unexpected end of chunk data");
                    jArrCopyOf = Arrays.copyOf(jArrCopyOf, i22 == true ? 1 : 0);
                    iArrCopyOf = Arrays.copyOf(iArrCopyOf, i22 == true ? 1 : 0);
                    jArrCopyOf2 = Arrays.copyOf(jArrCopyOf2, i22 == true ? 1 : 0);
                    iArrCopyOf2 = Arrays.copyOf(iArrCopyOf2, i22 == true ? 1 : 0);
                    i26 = i28;
                    break;
                }
                if (parsableByteArray != null) {
                    unsignedIntToInt5 = i25 == true ? 1 : 0;
                    while (unsignedIntToInt5 == 0) {
                        unsignedIntToInt5 = parsableByteArray.readUnsignedIntToInt();
                        i23 = parsableByteArray.readInt();
                        i20--;
                    }
                    i25 = unsignedIntToInt5 - 1;
                }
                jArrCopyOf[i22 == true ? 1 : 0] = j9;
                nextSampleSize = sampleSizeBox.readNextSampleSize();
                iArrCopyOf[i22 == true ? 1 : 0] = nextSampleSize;
                if (nextSampleSize > i3) {
                    i3 = nextSampleSize;
                }
                jArrCopyOf2[i22 == true ? 1 : 0] = j7 + ((long) i23);
                if (parsableByteArray2 == null) {
                    i30 = i2;
                } else {
                    i30 = z2 ? 1 : 0;
                }
                iArrCopyOf2[i22 == true ? 1 : 0] = i30;
                if (i22 == unsignedIntToInt3) {
                    iArrCopyOf2[i22 == true ? 1 : 0] = i2;
                    unsignedIntToInt2--;
                    if (unsignedIntToInt2 > 0) {
                        unsignedIntToInt3 = parsableByteArray2.readUnsignedIntToInt() - 1;
                    }
                }
                j7 += (long) i21;
                unsignedIntToInt4--;
                if (unsignedIntToInt4 != 0) {
                }
                long j116 = j9 + ((long) iArrCopyOf[i22 == true ? 1 : 0]);
                i24 = i28 - 1;
                i22 = (i22 == true ? 1 : 0) + 1;
                sampleCount = i29;
                j8 = j116;
            }
            long j117 = j7 + ((long) i23);
            while (true) {
                if (i20 > 0) {
                    i27 = i2;
                    break;
                }
                if (parsableByteArray.readUnsignedIntToInt() != 0) {
                    i27 = z2 ? 1 : 0;
                    break;
                }
                parsableByteArray.readInt();
                i20--;
            }
            if (unsignedIntToInt2 != 0) {
                StringBuilder sb6 = new StringBuilder("Inconsistent stbl box for track ");
                track2 = track;
                sb6.append(track2.id);
                sb6.append(": remainingSynchronizationSamples ");
                sb6.append(unsignedIntToInt2);
                sb6.append(", remainingSamplesAtTimestampDelta ");
                sb6.append(unsignedIntToInt4);
                sb6.append(", remainingSamplesInChunk ");
                sb6.append(i26);
                sb6.append(", remainingTimestampDeltaChanges ");
                sb6.append(i19);
                sb6.append(", remainingSamplesAtTimestampOffset ");
                sb6.append(i25 == true ? 1 : 0 ? 1 : 0);
                if (i27 == 0) {
                    str = ", ctts invalid";
                } else {
                    str = "";
                }
                sb6.append(str);
                Log.w(TAG, sb6.toString());
            } else {
                StringBuilder sb7 = new StringBuilder("Inconsistent stbl box for track ");
                track2 = track;
                sb7.append(track2.id);
                sb7.append(": remainingSynchronizationSamples ");
                sb7.append(unsignedIntToInt2);
                sb7.append(", remainingSamplesAtTimestampDelta ");
                sb7.append(unsignedIntToInt4);
                sb7.append(", remainingSamplesInChunk ");
                sb7.append(i26);
                sb7.append(", remainingTimestampDeltaChanges ");
                sb7.append(i19);
                sb7.append(", remainingSamplesAtTimestampOffset ");
                sb7.append(i25 == true ? 1 : 0 ? 1 : 0);
                if (i27 == 0) {
                    str = ", ctts invalid";
                } else {
                    str = "";
                }
                sb7.append(str);
                Log.w(TAG, sb7.toString());
            }
            i4 = i22;
            j2 = j117;
        } else {
            track2 = track;
            i2 = i;
            j = 0;
            jArr = new long[chunkIterator.length];
            iArr = new int[chunkIterator.length];
            while (chunkIterator.moveNext()) {
                jArr[chunkIterator.index] = chunkIterator.offset;
                iArr[chunkIterator.index] = chunkIterator.numSamples;
            }
            FixedSampleSizeRechunker.Results resultsRechunk4 = FixedSampleSizeRechunker.rechunk(Util.getPcmFrameSize(track2.format.pcmEncoding, track2.format.channelCount), jArr, iArr, unsignedIntToInt8);
            jArrCopyOf = resultsRechunk4.offsets;
            iArrCopyOf = resultsRechunk4.sizes;
            i3 = resultsRechunk4.maximumSize;
            jArrCopyOf2 = resultsRechunk4.timestamps;
            iArrCopyOf2 = resultsRechunk4.flags;
            j2 = resultsRechunk4.duration;
            i4 = sampleCount;
        }
        jArr2 = jArrCopyOf2;
        iArr2 = iArrCopyOf2;
        iArr3 = iArrCopyOf;
        jScaleLargeTimestamp = Util.scaleLargeTimestamp(j2, 1000000L, track2.timescale);
        if (track2.editListDurations == null) {
            Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track2.timescale);
            return new TrackSampleTable(track2, jArrCopyOf, iArr3, i3 == true ? 1 : 0, jArr2, iArr2, jScaleLargeTimestamp);
        }
        i5 = i4;
        jArr3 = jArrCopyOf;
        track3 = track2;
        i6 = i3;
        i7 = i2;
        if (track3.editListDurations.length == i7) {
            j6 = track3.editListMediaTimes[z2 ? 1 : 0];
            jScaleLargeTimestamp2 = j6 + Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], track3.timescale, track3.movieTimescale);
            long j118 = j2;
            zCanApplyEditWithGaplessInfo = canApplyEditWithGaplessInfo(jArr2, j118, j6, jScaleLargeTimestamp2);
            jArr2 = jArr2;
            j2 = j118;
            if (zCanApplyEditWithGaplessInfo) {
                jScaleLargeTimestamp3 = Util.scaleLargeTimestamp(j6 - jArr2[z2 ? 1 : 0], track3.format.sampleRate, track3.timescale);
                jScaleLargeTimestamp4 = Util.scaleLargeTimestamp(j2 - jScaleLargeTimestamp2, track3.format.sampleRate, track3.timescale);
                if (jScaleLargeTimestamp3 == j) {
                    gaplessInfoHolder.encoderDelay = (int) jScaleLargeTimestamp3;
                    gaplessInfoHolder.encoderPadding = (int) jScaleLargeTimestamp4;
                    Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track3.timescale);
                    return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], 1000000L, track3.movieTimescale));
                }
                gaplessInfoHolder.encoderDelay = (int) jScaleLargeTimestamp3;
                gaplessInfoHolder.encoderPadding = (int) jScaleLargeTimestamp4;
                Util.scaleLargeTimestampsInPlace(jArr2, 1000000L, track3.timescale);
                return new TrackSampleTable(track3, jArr3, iArr3, i6 == true ? 1 : 0, jArr2, iArr2, Util.scaleLargeTimestamp(track3.editListDurations[z2 ? 1 : 0], 1000000L, track3.movieTimescale));
            }
        }
        if (track3.editListDurations.length != 1) {
        }
        if (track3.type == 1) {
            z4 = true;
        } else {
            z4 = z2 ? 1 : 0;
        }
        iArr4 = new int[track3.editListDurations.length];
        iArr5 = new int[track3.editListDurations.length];
        i8 = z2 ? 1 : 0;
        i9 = i8;
        i10 = i9 == true ? 1 : 0;
        i11 = i10;
        while (i8 < track3.editListDurations.length) {
            i15 = i9;
            j5 = track3.editListMediaTimes[i8];
            if (j5 != -1) {
                iArr10 = iArr4;
                iArr11 = iArr5;
                long jScaleLargeTimestamp8 = Util.scaleLargeTimestamp(track3.editListDurations[i8], track3.timescale, track3.movieTimescale);
                iArr10[i8] = Util.binarySearchFloor(jArr2, j5, true, true);
                long j119 = j5 + jScaleLargeTimestamp8;
                z11 = z2;
                iArr11[i8] = Util.binarySearchCeil(jArr2, j119, z4, z11);
                while (true) {
                    i16 = iArr10[i8];
                    i17 = iArr11[i8];
                    if (i16 >= i17) {
                        break;
                        break;
                    }
                    break;
                    break;
                    iArr10[i8] = i16 + 1;
                }
                i10 += i17 - i16;
                if (i11 != i16) {
                    i18 = 1;
                } else {
                    i18 = z11 ? 1 : 0;
                }
                i9 = (i15 == true ? 1 : 0) | i18;
                i11 = i17;
            } else {
                iArr10 = iArr4;
                iArr11 = iArr5;
                z11 = z2;
                i9 = i15 == true ? 1 : 0;
            }
            i8++;
            i6 = i6;
            z2 = z11;
            iArr4 = iArr10;
            iArr5 = iArr11;
        }
        i12 = i6;
        iArr6 = iArr4;
        iArr7 = iArr5;
        int i38 = i9;
        z5 = z2;
        if (i10 != i5) {
            z6 = true;
        } else {
            z6 = z5;
        }
        z7 = (i38 == true ? 1 : 0) | z6;
        if (z7 != 0) {
            jArr4 = new long[i10];
        } else {
            jArr4 = jArr3;
        }
        if (z7 != 0) {
            iArr8 = new int[i10];
        } else {
            iArr8 = iArr3;
        }
        if (z7 != 0) {
            z8 = z5;
        } else {
            z8 = i12 == true ? 1 : 0;
        }
        if (z7 != 0) {
            iArr9 = new int[i10];
        } else {
            iArr9 = iArr2;
        }
        jArr5 = new long[i10];
        r11 = z5;
        j3 = j;
        z9 = z7;
        r3 = iArr3;
        r8 = z5;
        r12 = z8;
        while (r8 < track3.editListDurations.length) {
            j4 = track3.editListMediaTimes[r8];
            i13 = iArr6[r8];
            i14 = iArr7[r8];
            z10 = z9;
            if (z9 != 0) {
                int i39 = i14 - i13;
                System.arraycopy(jArr3, i13, jArr4, r11, i39);
                System.arraycopy(r3, i13, iArr8, r11, i39);
                System.arraycopy(iArr2, i13, iArr9, r11, i39);
            }
            while (i13 < i14) {
                long[] jArr15 = jArr3;
                ?? r4 = r3;
                long[] jArr16 = jArr4;
                long[] jArr17 = jArr2;
                long j1110 = j;
                jArr5[r11] = Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale) + Util.scaleLargeTimestamp(Math.max(j1110, jArr2[i13] - j4), 1000000L, track3.timescale);
                if (z10 == 0) {
                }
                r11++;
                i13++;
                r3 = r4;
                j = j1110;
                jArr2 = jArr17;
                jArr3 = jArr15;
                jArr4 = jArr16;
            }
            j3 += track3.editListDurations[r8];
            jArr2 = jArr2;
            jArr3 = jArr3;
            jArr4 = jArr4;
            z9 = z10;
            r3 = r3;
            r8++;
            r11 = r11;
            r12 = r12;
        }
        return new TrackSampleTable(track3, jArr4, iArr8, r12 == true ? 1 : 0, jArr5, iArr9, Util.scaleLargeTimestamp(j3, 1000000L, track3.movieTimescale));
    }

    public static Metadata parseUdta(Atom.LeafAtom leafAtom, boolean z) {
        if (z) {
            return null;
        }
        ParsableByteArray parsableByteArray = leafAtom.data;
        parsableByteArray.setPosition(8);
        while (parsableByteArray.bytesLeft() >= 8) {
            int position = parsableByteArray.getPosition();
            int i = parsableByteArray.readInt();
            if (parsableByteArray.readInt() == 1835365473) {
                parsableByteArray.setPosition(position);
                return parseUdtaMeta(parsableByteArray, position + i);
            }
            parsableByteArray.setPosition(position + i);
        }
        return null;
    }

    public static Metadata parseMdtaFromMeta(Atom.ContainerAtom containerAtom) {
        Atom.LeafAtom leafAtomOfType = containerAtom.getLeafAtomOfType(1751411826);
        Atom.LeafAtom leafAtomOfType2 = containerAtom.getLeafAtomOfType(1801812339);
        Atom.LeafAtom leafAtomOfType3 = containerAtom.getLeafAtomOfType(1768715124);
        if (leafAtomOfType == null || leafAtomOfType2 == null || leafAtomOfType3 == null || parseHdlr(leafAtomOfType.data) != TYPE_mdta) {
            return null;
        }
        ParsableByteArray parsableByteArray = leafAtomOfType2.data;
        parsableByteArray.setPosition(12);
        int i = parsableByteArray.readInt();
        String[] strArr = new String[i];
        for (int i2 = 0; i2 < i; i2++) {
            int i3 = parsableByteArray.readInt();
            parsableByteArray.skipBytes(4);
            strArr[i2] = parsableByteArray.readString(i3 - 8);
        }
        ParsableByteArray parsableByteArray2 = leafAtomOfType3.data;
        parsableByteArray2.setPosition(8);
        ArrayList arrayList = new ArrayList();
        while (parsableByteArray2.bytesLeft() > 8) {
            int position = parsableByteArray2.getPosition();
            int i4 = parsableByteArray2.readInt();
            int i5 = parsableByteArray2.readInt() - 1;
            if (i5 >= 0 && i5 < i) {
                MdtaMetadataEntry mdtaMetadataEntryFromIlst = MetadataUtil.parseMdtaMetadataEntryFromIlst(parsableByteArray2, position + i4, strArr[i5]);
                if (mdtaMetadataEntryFromIlst != null) {
                    arrayList.add(mdtaMetadataEntryFromIlst);
                }
            } else {
                Log.w(TAG, "Skipped metadata with unknown key index: " + i5);
            }
            parsableByteArray2.setPosition(position + i4);
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return new Metadata(arrayList);
    }

    private static Metadata parseUdtaMeta(ParsableByteArray parsableByteArray, int i) {
        parsableByteArray.skipBytes(12);
        while (parsableByteArray.getPosition() < i) {
            int position = parsableByteArray.getPosition();
            int i2 = parsableByteArray.readInt();
            if (parsableByteArray.readInt() == 1768715124) {
                parsableByteArray.setPosition(position);
                return parseIlst(parsableByteArray, position + i2);
            }
            parsableByteArray.setPosition(position + i2);
        }
        return null;
    }

    private static Metadata parseIlst(ParsableByteArray parsableByteArray, int i) {
        parsableByteArray.skipBytes(8);
        ArrayList arrayList = new ArrayList();
        while (parsableByteArray.getPosition() < i) {
            Metadata.Entry ilstElement = MetadataUtil.parseIlstElement(parsableByteArray);
            if (ilstElement != null) {
                arrayList.add(ilstElement);
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return new Metadata(arrayList);
    }

    private static long parseMvhd(ParsableByteArray parsableByteArray) {
        parsableByteArray.setPosition(8);
        parsableByteArray.skipBytes(Atom.parseFullAtomVersion(parsableByteArray.readInt()) != 0 ? 16 : 8);
        return parsableByteArray.readUnsignedInt();
    }

    private static TkhdData parseTkhd(ParsableByteArray parsableByteArray) {
        long j;
        parsableByteArray.setPosition(8);
        int fullAtomVersion = Atom.parseFullAtomVersion(parsableByteArray.readInt());
        parsableByteArray.skipBytes(fullAtomVersion == 0 ? 8 : 16);
        int i = parsableByteArray.readInt();
        parsableByteArray.skipBytes(4);
        int position = parsableByteArray.getPosition();
        int i2 = fullAtomVersion == 0 ? 4 : 8;
        int i3 = 0;
        int i4 = 0;
        while (true) {
            j = -9223372036854775807L;
            if (i4 < i2) {
                if (parsableByteArray.data[position + i4] != -1) {
                    long unsignedInt = fullAtomVersion == 0 ? parsableByteArray.readUnsignedInt() : parsableByteArray.readUnsignedLongToLong();
                    if (unsignedInt == 0) {
                        break;
                    }
                    j = unsignedInt;
                    break;
                }
                i4++;
            } else {
                parsableByteArray.skipBytes(i2);
                break;
            }
        }
        parsableByteArray.skipBytes(16);
        int i5 = parsableByteArray.readInt();
        int i6 = parsableByteArray.readInt();
        parsableByteArray.skipBytes(4);
        int i7 = parsableByteArray.readInt();
        int i8 = parsableByteArray.readInt();
        if (i5 == 0 && i6 == 65536 && i7 == -65536 && i8 == 0) {
            i3 = 90;
        } else if (i5 == 0 && i6 == -65536 && i7 == 65536 && i8 == 0) {
            i3 = 270;
        } else if (i5 == -65536 && i6 == 0 && i7 == 0 && i8 == -65536) {
            i3 = 180;
        }
        return new TkhdData(i, j, i3);
    }

    private static int parseHdlr(ParsableByteArray parsableByteArray) {
        parsableByteArray.setPosition(16);
        return parsableByteArray.readInt();
    }

    private static Pair<Long, String> parseMdhd(ParsableByteArray parsableByteArray) {
        parsableByteArray.setPosition(8);
        int fullAtomVersion = Atom.parseFullAtomVersion(parsableByteArray.readInt());
        parsableByteArray.skipBytes(fullAtomVersion == 0 ? 8 : 16);
        long unsignedInt = parsableByteArray.readUnsignedInt();
        parsableByteArray.skipBytes(fullAtomVersion == 0 ? 4 : 8);
        int unsignedShort = parsableByteArray.readUnsignedShort();
        return Pair.create(Long.valueOf(unsignedInt), "" + ((char) (((unsignedShort >> 10) & 31) + 96)) + ((char) (((unsignedShort >> 5) & 31) + 96)) + ((char) ((unsignedShort & 31) + 96)));
    }

    private static StsdData parseStsd(ParsableByteArray parsableByteArray, int i, int i2, String str, DrmInitData drmInitData, boolean z) throws ParserException {
        parsableByteArray.setPosition(12);
        int i3 = parsableByteArray.readInt();
        StsdData stsdData = new StsdData(i3);
        int i4 = 0;
        while (i4 < i3) {
            int position = parsableByteArray.getPosition();
            int i5 = parsableByteArray.readInt();
            Assertions.checkArgument(i5 > 0, "childAtomSize should be positive");
            int i6 = parsableByteArray.readInt();
            if (i6 == 1635148593 || i6 == 1635148595 || i6 == 1701733238 || i6 == 1836070006 || i6 == 1752589105 || i6 == 1751479857 || i6 == 1932670515 || i6 == 1987063864 || i6 == 1987063865 || i6 == 1635135537 || i6 == 1685479798 || i6 == 1685479729 || i6 == 1685481573 || i6 == 1685481521) {
                StsdData stsdData2 = stsdData;
                int i7 = i4;
                parseVideoSampleEntry(parsableByteArray, i6, position, i5, i, i2, drmInitData, stsdData2, i7);
                stsdData = stsdData2;
                i4 = i7;
            } else if (i6 == 1836069985 || i6 == 1701733217 || i6 == 1633889587 || i6 == 1700998451 || i6 == 1633889588 || i6 == 1685353315 || i6 == 1685353317 || i6 == 1685353320 || i6 == 1685353324 || i6 == 1935764850 || i6 == 1935767394 || i6 == 1819304813 || i6 == 1936684916 || i6 == 1953984371 || i6 == 778924083 || i6 == 1634492771 || i6 == 1634492791 || i6 == 1970037111 || i6 == 1332770163 || i6 == 1716281667) {
                StsdData stsdData3 = stsdData;
                parseAudioSampleEntry(parsableByteArray, i6, position, i5, i, str, z, drmInitData, stsdData3, i4);
                stsdData = stsdData3;
            } else if (i6 == 1414810956 || i6 == 1954034535 || i6 == 2004251764 || i6 == 1937010800 || i6 == 1664495672) {
                parseTextSampleEntry(parsableByteArray, i6, position, i5, i, str, stsdData);
            } else if (i6 == 1667329389) {
                stsdData.format = Format.createSampleFormat(Integer.toString(i), "application/x-camera-motion", null, -1, null);
            }
            parsableByteArray.setPosition(position + i5);
            i4++;
        }
        return stsdData;
    }

    private static void parseTextSampleEntry(ParsableByteArray parsableByteArray, int i, int i2, int i3, int i4, String str, StsdData stsdData) throws ParserException {
        parsableByteArray.setPosition(i2 + 16);
        String str2 = "application/ttml+xml";
        List listSingletonList = null;
        long j = Long.MAX_VALUE;
        if (i != 1414810956) {
            if (i == 1954034535) {
                int i5 = i3 - 16;
                byte[] bArr = new byte[i5];
                parsableByteArray.readBytes(bArr, 0, i5);
                listSingletonList = Collections.singletonList(bArr);
                str2 = "application/x-quicktime-tx3g";
            } else if (i == 2004251764) {
                str2 = "application/x-mp4-vtt";
            } else if (i == 1937010800) {
                j = 0;
            } else if (i == 1664495672) {
                stsdData.requiredSampleTransformation = 1;
                str2 = "application/x-mp4-cea-608";
            } else {
                throw new IllegalStateException();
            }
        }
        stsdData.format = Format.createTextSampleFormat(Integer.toString(i4), str2, null, -1, 0, str, -1, null, j, listSingletonList);
    }

    /* JADX WARN: Code duplicated, block: B:91:0x0174 A[PHI: r15
      0x0174: PHI (r15v13 int) = (r15v12 int), (r15v14 int) binds: [B:85:0x0169, B:87:0x016c] A[DONT_GENERATE, DONT_INLINE]] */
    private static void parseVideoSampleEntry(ParsableByteArray parsableByteArray, int i, int i2, int i3, int i4, int i5, DrmInitData drmInitData, StsdData stsdData, int i6) throws ParserException {
        String str;
        List<byte[]> list;
        DrmInitData drmInitDataCopyWithSchemeType = drmInitData;
        parsableByteArray.setPosition(i2 + 16);
        parsableByteArray.skipBytes(16);
        int unsignedShort = parsableByteArray.readUnsignedShort();
        int unsignedShort2 = parsableByteArray.readUnsignedShort();
        parsableByteArray.skipBytes(50);
        int position = parsableByteArray.getPosition();
        String str2 = null;
        int iIntValue = i;
        if (iIntValue == 1701733238) {
            Pair<Integer, TrackEncryptionBox> sampleEntryEncryptionData = parseSampleEntryEncryptionData(parsableByteArray, i2, i3);
            if (sampleEntryEncryptionData != null) {
                iIntValue = ((Integer) sampleEntryEncryptionData.first).intValue();
                drmInitDataCopyWithSchemeType = drmInitDataCopyWithSchemeType == null ? null : drmInitDataCopyWithSchemeType.copyWithSchemeType(((TrackEncryptionBox) sampleEntryEncryptionData.second).schemeType);
                stsdData.trackEncryptionBoxes[i6] = (TrackEncryptionBox) sampleEntryEncryptionData.second;
            }
            parsableByteArray.setPosition(position);
        }
        DrmInitData drmInitData2 = drmInitDataCopyWithSchemeType;
        float paspFromParent = 1.0f;
        String str3 = null;
        List<byte[]> listSingletonList = null;
        byte[] projFromParent = null;
        int i7 = -1;
        boolean z = false;
        while (position - i2 < i3) {
            parsableByteArray.setPosition(position);
            int position2 = parsableByteArray.getPosition();
            int i8 = parsableByteArray.readInt();
            if (i8 == 0 && parsableByteArray.getPosition() - i2 == i3) {
                break;
            }
            Assertions.checkArgument(i8 > 0, "childAtomSize should be positive");
            int i9 = parsableByteArray.readInt();
            if (i9 == 1635148611) {
                Assertions.checkState(str3 == null);
                parsableByteArray.setPosition(position2 + 8);
                AvcConfig avcConfig = AvcConfig.parse(parsableByteArray);
                list = avcConfig.initializationData;
                stsdData.nalUnitLengthFieldLength = avcConfig.nalUnitLengthFieldLength;
                if (!z) {
                    paspFromParent = avcConfig.pixelWidthAspectRatio;
                }
                str = "video/avc";
            } else {
                if (i9 == 1752589123) {
                    Assertions.checkState(str3 == null);
                    parsableByteArray.setPosition(position2 + 8);
                    HevcConfig hevcConfig = HevcConfig.parse(parsableByteArray);
                    list = hevcConfig.initializationData;
                    stsdData.nalUnitLengthFieldLength = hevcConfig.nalUnitLengthFieldLength;
                    str = "video/hevc";
                } else if (i9 == 1685480259 || i9 == 1685485123) {
                    DolbyVisionConfig dolbyVisionConfig = DolbyVisionConfig.parse(parsableByteArray);
                    if (dolbyVisionConfig != null) {
                        str2 = dolbyVisionConfig.codecs;
                        str3 = "video/dolby-vision";
                    }
                } else {
                    if (i9 == 1987076931) {
                        Assertions.checkState(str3 == null);
                        str = iIntValue == 1987063864 ? "video/x-vnd.on2.vp8" : "video/x-vnd.on2.vp9";
                    } else if (i9 == 1635135811) {
                        Assertions.checkState(str3 == null);
                        str = "video/av01";
                    } else if (i9 == 1681012275) {
                        Assertions.checkState(str3 == null);
                        str = "video/3gpp";
                    } else if (i9 == 1702061171) {
                        Assertions.checkState(str3 == null);
                        Pair<String, byte[]> esdsFromParent = parseEsdsFromParent(parsableByteArray, position2);
                        str3 = (String) esdsFromParent.first;
                        listSingletonList = Collections.singletonList((byte[]) esdsFromParent.second);
                    } else if (i9 == 1885434736) {
                        paspFromParent = parsePaspFromParent(parsableByteArray, position2);
                        z = true;
                    } else if (i9 == 1937126244) {
                        projFromParent = parseProjFromParent(parsableByteArray, position2, i8);
                    } else if (i9 == 1936995172) {
                        int unsignedByte = parsableByteArray.readUnsignedByte();
                        parsableByteArray.skipBytes(3);
                        if (unsignedByte == 0) {
                            int unsignedByte2 = parsableByteArray.readUnsignedByte();
                            if (unsignedByte2 != 0) {
                                int i10 = 1;
                                if (unsignedByte2 != 1) {
                                    i10 = 2;
                                    if (unsignedByte2 == 2) {
                                        i7 = i10;
                                    } else if (unsignedByte2 == 3) {
                                        i7 = 3;
                                    }
                                } else {
                                    i7 = i10;
                                }
                            } else {
                                i7 = 0;
                            }
                        }
                    }
                    str3 = str;
                }
                position += i8;
            }
            listSingletonList = list;
            str3 = str;
            position += i8;
        }
        if (str3 == null) {
            return;
        }
        stsdData.format = Format.createVideoSampleFormat(Integer.toString(i4), str3, str2, -1, -1, unsignedShort, unsignedShort2, -1.0f, listSingletonList, i5, paspFromParent, projFromParent, i7, null, drmInitData2);
    }

    private static Pair<long[], long[]> parseEdts(Atom.ContainerAtom containerAtom) {
        Atom.LeafAtom leafAtomOfType;
        if (containerAtom == null || (leafAtomOfType = containerAtom.getLeafAtomOfType(1701606260)) == null) {
            return Pair.create(null, null);
        }
        ParsableByteArray parsableByteArray = leafAtomOfType.data;
        parsableByteArray.setPosition(8);
        int fullAtomVersion = Atom.parseFullAtomVersion(parsableByteArray.readInt());
        int unsignedIntToInt = parsableByteArray.readUnsignedIntToInt();
        long[] jArr = new long[unsignedIntToInt];
        long[] jArr2 = new long[unsignedIntToInt];
        for (int i = 0; i < unsignedIntToInt; i++) {
            jArr[i] = fullAtomVersion == 1 ? parsableByteArray.readUnsignedLongToLong() : parsableByteArray.readUnsignedInt();
            jArr2[i] = fullAtomVersion == 1 ? parsableByteArray.readLong() : parsableByteArray.readInt();
            if (parsableByteArray.readShort() != 1) {
                throw new IllegalArgumentException("Unsupported media rate.");
            }
            parsableByteArray.skipBytes(2);
        }
        return Pair.create(jArr, jArr2);
    }

    private static float parsePaspFromParent(ParsableByteArray parsableByteArray, int i) {
        parsableByteArray.setPosition(i + 8);
        return parsableByteArray.readUnsignedIntToInt() / parsableByteArray.readUnsignedIntToInt();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0192  */
    /* JADX WARN: Code duplicated, block: B:101:0x01a2  */
    /* JADX WARN: Code duplicated, block: B:103:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:104:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:106:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:108:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:110:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:112:0x0213  */
    /* JADX WARN: Code duplicated, block: B:114:0x021a  */
    /* JADX WARN: Code duplicated, block: B:115:0x023f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:116:0x0241  */
    /* JADX WARN: Code duplicated, block: B:119:0x026a  */
    /* JADX WARN: Code duplicated, block: B:121:0x0276  */
    /* JADX WARN: Code duplicated, block: B:122:0x0278  */
    /* JADX WARN: Code duplicated, block: B:125:0x027f  */
    /* JADX WARN: Code duplicated, block: B:127:0x0295  */
    /* JADX WARN: Code duplicated, block: B:128:0x02ab A[PHI: r4 r18
      0x02ab: PHI (r4v8 java.lang.String) = (r4v5 java.lang.String), (r4v10 java.lang.String) binds: [B:124:0x027d, B:126:0x0293] A[DONT_GENERATE, DONT_INLINE]
      0x02ab: PHI (r18v5 byte[]) = (r18v3 byte[]), (r18v7 byte[]) binds: [B:124:0x027d, B:126:0x0293] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:84:0x013c  */
    /* JADX WARN: Code duplicated, block: B:86:0x0145  */
    /* JADX WARN: Code duplicated, block: B:87:0x0147  */
    /* JADX WARN: Code duplicated, block: B:90:0x0156  */
    /* JADX WARN: Code duplicated, block: B:96:0x0170  */
    /* JADX WARN: Code duplicated, block: B:98:0x018d  */
    private static void parseAudioSampleEntry(ParsableByteArray parsableByteArray, int i, int i2, int i3, int i4, String str, boolean z, DrmInitData drmInitData, StsdData stsdData, int i5) throws ParserException {
        int unsignedShort;
        int unsignedFixedPoint1616;
        int unsignedIntToInt;
        String str2;
        int i6;
        String str3;
        int i7;
        int iIntValue;
        int i8;
        byte[] bArr;
        int i9;
        boolean z2;
        int i10;
        char c;
        char c2;
        boolean z3;
        byte b;
        int iFindEsdsPosition;
        int i11;
        int i12;
        int i13 = i2;
        DrmInitData drmInitDataCopyWithSchemeType = drmInitData;
        parsableByteArray.setPosition(i13 + 16);
        if (z) {
            unsignedShort = parsableByteArray.readUnsignedShort();
            parsableByteArray.skipBytes(6);
        } else {
            parsableByteArray.skipBytes(8);
            unsignedShort = 0;
        }
        boolean z4 = true;
        if (unsignedShort == 0 || unsignedShort == 1) {
            int unsignedShort2 = parsableByteArray.readUnsignedShort();
            parsableByteArray.skipBytes(6);
            unsignedFixedPoint1616 = parsableByteArray.readUnsignedFixedPoint1616();
            if (unsignedShort == 1) {
                parsableByteArray.skipBytes(16);
            }
            unsignedIntToInt = unsignedShort2;
        } else {
            if (unsignedShort != 2) {
                return;
            }
            parsableByteArray.skipBytes(16);
            unsignedFixedPoint1616 = (int) Math.round(parsableByteArray.readDouble());
            unsignedIntToInt = parsableByteArray.readUnsignedIntToInt();
            parsableByteArray.skipBytes(20);
        }
        int position = parsableByteArray.getPosition();
        int iIntValue2 = i;
        if (iIntValue2 == 1701733217) {
            Pair<Integer, TrackEncryptionBox> sampleEntryEncryptionData = parseSampleEntryEncryptionData(parsableByteArray, i13, i3);
            if (sampleEntryEncryptionData != null) {
                iIntValue2 = ((Integer) sampleEntryEncryptionData.first).intValue();
                drmInitDataCopyWithSchemeType = drmInitDataCopyWithSchemeType == null ? null : drmInitDataCopyWithSchemeType.copyWithSchemeType(((TrackEncryptionBox) sampleEntryEncryptionData.second).schemeType);
                stsdData.trackEncryptionBoxes[i5] = (TrackEncryptionBox) sampleEntryEncryptionData.second;
            }
            parsableByteArray.setPosition(position);
        }
        DrmInitData drmInitData2 = drmInitDataCopyWithSchemeType;
        char c3 = 24931;
        if (iIntValue2 == 1633889587) {
            str2 = "audio/ac3";
        } else if (iIntValue2 == 1700998451) {
            str2 = "audio/eac3";
        } else if (iIntValue2 == 1633889588) {
            str2 = "audio/ac4";
        } else if (iIntValue2 == 1685353315) {
            str2 = "audio/vnd.dts";
        } else if (iIntValue2 == 1685353320 || iIntValue2 == 1685353324) {
            str2 = "audio/vnd.dts.hd";
        } else if (iIntValue2 == 1685353317) {
            str2 = "audio/vnd.dts.hd;profile=lbr";
        } else if (iIntValue2 == 1935764850) {
            str2 = "audio/3gpp";
        } else if (iIntValue2 == 1935767394) {
            str2 = "audio/amr-wb";
        } else {
            if (iIntValue2 == 1819304813 || iIntValue2 == 1936684916) {
                str2 = "audio/raw";
                i6 = 2;
            } else if (iIntValue2 == 1953984371) {
                i6 = 268435456;
                str2 = "audio/raw";
            } else if (iIntValue2 == 778924083) {
                str2 = "audio/mpeg";
            } else if (iIntValue2 == 1634492771) {
                str2 = "audio/alac";
            } else if (iIntValue2 == 1634492791) {
                str2 = "audio/g711-alaw";
            } else if (iIntValue2 == 1970037111) {
                str2 = "audio/g711-mlaw";
            } else if (iIntValue2 == 1332770163) {
                str2 = "audio/opus";
            } else if (iIntValue2 == 1716281667) {
                str2 = "audio/flac";
            } else {
                i6 = -1;
                str2 = null;
            }
            int i14 = unsignedFixedPoint1616;
            str3 = str2;
            i7 = i14;
            iIntValue = unsignedIntToInt;
            i8 = position;
            bArr = null;
            while (i8 - i13 < i3) {
                parsableByteArray.setPosition(i8);
                i9 = parsableByteArray.readInt();
                if (i9 > 0) {
                    z2 = z4;
                } else {
                    z2 = false;
                }
                Assertions.checkArgument(z2, "childAtomSize should be positive");
                i10 = parsableByteArray.readInt();
                if (i10 != 1702061171) {
                    if (z || i10 != 2002876005) {
                        if (i10 == 1684103987) {
                            parsableByteArray.setPosition(i8 + 8);
                            stsdData.format = Ac3Util.parseAc3AnnexFFormat(parsableByteArray, Integer.toString(i4), str, drmInitData2);
                        } else if (i10 == 1684366131) {
                            parsableByteArray.setPosition(i8 + 8);
                            stsdData.format = Ac3Util.parseEAc3AnnexFFormat(parsableByteArray, Integer.toString(i4), str, drmInitData2);
                        } else {
                            if (i10 == 1684103988) {
                                parsableByteArray.setPosition(i8 + 8);
                                stsdData.format = Ac4Util.parseAc4AnnexEFormat(parsableByteArray, Integer.toString(i4), str, drmInitData2);
                            } else {
                                if (i10 == 1684305011) {
                                    drmInitData2 = drmInitData2;
                                    i12 = i7;
                                    i9 = i9;
                                    c = 24931;
                                    c2 = 2;
                                    z3 = true;
                                    stsdData.format = Format.createAudioSampleFormat(Integer.toString(i4), str3, null, -1, -1, iIntValue, i12, null, drmInitData2, 0, str);
                                    i8 = i8;
                                } else {
                                    i11 = i8;
                                    drmInitData2 = drmInitData2;
                                    i9 = i9;
                                    c = 24931;
                                    c2 = 2;
                                    z3 = true;
                                    i12 = i7;
                                    if (i10 == 1682927731) {
                                        int i15 = i9 - 8;
                                        byte[] bArr2 = opusMagic;
                                        byte[] bArr3 = new byte[bArr2.length + i15];
                                        System.arraycopy(bArr2, 0, bArr3, 0, bArr2.length);
                                        i8 = i11;
                                        parsableByteArray.setPosition(i8 + 8);
                                        parsableByteArray.readBytes(bArr3, bArr2.length, i15);
                                        bArr = bArr3;
                                    } else {
                                        i8 = i11;
                                        if (i10 == 1684425825) {
                                            byte[] bArr4 = new byte[i9 - 8];
                                            bArr4[0] = 102;
                                            bArr4[1] = 76;
                                            bArr4[2] = 97;
                                            bArr4[3] = 67;
                                            parsableByteArray.setPosition(i8 + 12);
                                            parsableByteArray.readBytes(bArr4, 4, i9 - 12);
                                            bArr = bArr4;
                                        } else if (i10 == 1634492771) {
                                            int i16 = i9 - 12;
                                            byte[] bArr5 = new byte[i16];
                                            parsableByteArray.setPosition(i8 + 12);
                                            parsableByteArray.readBytes(bArr5, 0, i16);
                                            Pair<Integer, Integer> alacAudioSpecificConfig = CodecSpecificDataUtil.parseAlacAudioSpecificConfig(bArr5);
                                            int iIntValue3 = ((Integer) alacAudioSpecificConfig.first).intValue();
                                            bArr = bArr5;
                                            iIntValue = ((Integer) alacAudioSpecificConfig.second).intValue();
                                            i7 = iIntValue3;
                                        }
                                    }
                                    i7 = i12;
                                }
                                i7 = i12;
                            }
                            b = -1;
                        }
                        i8 = i8;
                        drmInitData2 = drmInitData2;
                        i9 = i9;
                        c = 24931;
                        c2 = 2;
                        z3 = true;
                        i12 = i7;
                        i7 = i12;
                        b = -1;
                    } else {
                        c = 24931;
                        c2 = 2;
                        z3 = true;
                    }
                    int i17 = i8 + i9;
                    c3 = c;
                    i8 = i17;
                    drmInitData2 = drmInitData2;
                    z4 = z3;
                    i13 = i2;
                } else {
                    c = c3;
                    c2 = 2;
                    z3 = true;
                }
                if (i10 == 1702061171) {
                    iFindEsdsPosition = i8;
                } else {
                    iFindEsdsPosition = findEsdsPosition(parsableByteArray, i8, i9);
                }
                b = -1;
                if (iFindEsdsPosition != -1) {
                    Pair<String, byte[]> esdsFromParent = parseEsdsFromParent(parsableByteArray, iFindEsdsPosition);
                    str3 = (String) esdsFromParent.first;
                    bArr = (byte[]) esdsFromParent.second;
                    if ("audio/mp4a-latm".equals(str3)) {
                        Pair<Integer, Integer> aacAudioSpecificConfig = CodecSpecificDataUtil.parseAacAudioSpecificConfig(bArr);
                        int iIntValue4 = ((Integer) aacAudioSpecificConfig.first).intValue();
                        iIntValue = ((Integer) aacAudioSpecificConfig.second).intValue();
                        i7 = iIntValue4;
                    } else {
                        i7 = i7;
                    }
                } else {
                    i7 = i7;
                }
                int i18 = i8 + i9;
                c3 = c;
                i8 = i18;
                drmInitData2 = drmInitData2;
                z4 = z3;
                i13 = i2;
            }
            DrmInitData drmInitData3 = drmInitData2;
            int i19 = i7;
            if (stsdData.format == null || str3 == null) {
            }
            stsdData.format = Format.createAudioSampleFormat(Integer.toString(i4), str3, null, -1, -1, iIntValue, i19, i6, bArr != null ? Collections.singletonList(bArr) : null, drmInitData3, 0, str);
            return;
        }
        i6 = -1;
        int i110 = unsignedFixedPoint1616;
        str3 = str2;
        i7 = i110;
        iIntValue = unsignedIntToInt;
        i8 = position;
        bArr = null;
        while (i8 - i13 < i3) {
            parsableByteArray.setPosition(i8);
            i9 = parsableByteArray.readInt();
            if (i9 > 0) {
                z2 = z4;
            } else {
                z2 = false;
            }
            Assertions.checkArgument(z2, "childAtomSize should be positive");
            i10 = parsableByteArray.readInt();
            if (i10 != 1702061171) {
                if (z) {
                }
                if (i10 == 1684103987) {
                    parsableByteArray.setPosition(i8 + 8);
                    stsdData.format = Ac3Util.parseAc3AnnexFFormat(parsableByteArray, Integer.toString(i4), str, drmInitData2);
                } else if (i10 == 1684366131) {
                    parsableByteArray.setPosition(i8 + 8);
                    stsdData.format = Ac3Util.parseEAc3AnnexFFormat(parsableByteArray, Integer.toString(i4), str, drmInitData2);
                } else {
                    if (i10 == 1684103988) {
                        parsableByteArray.setPosition(i8 + 8);
                        stsdData.format = Ac4Util.parseAc4AnnexEFormat(parsableByteArray, Integer.toString(i4), str, drmInitData2);
                    } else {
                        if (i10 == 1684305011) {
                            drmInitData2 = drmInitData2;
                            i12 = i7;
                            i9 = i9;
                            c = 24931;
                            c2 = 2;
                            z3 = true;
                            stsdData.format = Format.createAudioSampleFormat(Integer.toString(i4), str3, null, -1, -1, iIntValue, i12, null, drmInitData2, 0, str);
                            i8 = i8;
                        } else {
                            i11 = i8;
                            drmInitData2 = drmInitData2;
                            i9 = i9;
                            c = 24931;
                            c2 = 2;
                            z3 = true;
                            i12 = i7;
                            if (i10 == 1682927731) {
                                int i111 = i9 - 8;
                                byte[] bArr6 = opusMagic;
                                byte[] bArr7 = new byte[bArr6.length + i111];
                                System.arraycopy(bArr6, 0, bArr7, 0, bArr6.length);
                                i8 = i11;
                                parsableByteArray.setPosition(i8 + 8);
                                parsableByteArray.readBytes(bArr7, bArr6.length, i111);
                                bArr = bArr7;
                            } else {
                                i8 = i11;
                                if (i10 == 1684425825) {
                                    byte[] bArr8 = new byte[i9 - 8];
                                    bArr8[0] = 102;
                                    bArr8[1] = 76;
                                    bArr8[2] = 97;
                                    bArr8[3] = 67;
                                    parsableByteArray.setPosition(i8 + 12);
                                    parsableByteArray.readBytes(bArr8, 4, i9 - 12);
                                    bArr = bArr8;
                                } else if (i10 == 1634492771) {
                                    int i112 = i9 - 12;
                                    byte[] bArr9 = new byte[i112];
                                    parsableByteArray.setPosition(i8 + 12);
                                    parsableByteArray.readBytes(bArr9, 0, i112);
                                    Pair<Integer, Integer> alacAudioSpecificConfig2 = CodecSpecificDataUtil.parseAlacAudioSpecificConfig(bArr9);
                                    int iIntValue5 = ((Integer) alacAudioSpecificConfig2.first).intValue();
                                    bArr = bArr9;
                                    iIntValue = ((Integer) alacAudioSpecificConfig2.second).intValue();
                                    i7 = iIntValue5;
                                }
                            }
                            i7 = i12;
                        }
                        i7 = i12;
                    }
                    b = -1;
                    int i113 = i8 + i9;
                    c3 = c;
                    i8 = i113;
                    drmInitData2 = drmInitData2;
                    z4 = z3;
                    i13 = i2;
                }
                i8 = i8;
                drmInitData2 = drmInitData2;
                i9 = i9;
                c = 24931;
                c2 = 2;
                z3 = true;
                i12 = i7;
                i7 = i12;
                b = -1;
                int i114 = i8 + i9;
                c3 = c;
                i8 = i114;
                drmInitData2 = drmInitData2;
                z4 = z3;
                i13 = i2;
            } else {
                c = c3;
                c2 = 2;
                z3 = true;
            }
            if (i10 == 1702061171) {
                iFindEsdsPosition = i8;
            } else {
                iFindEsdsPosition = findEsdsPosition(parsableByteArray, i8, i9);
            }
            b = -1;
            if (iFindEsdsPosition != -1) {
                Pair<String, byte[]> esdsFromParent2 = parseEsdsFromParent(parsableByteArray, iFindEsdsPosition);
                str3 = (String) esdsFromParent2.first;
                bArr = (byte[]) esdsFromParent2.second;
                if ("audio/mp4a-latm".equals(str3)) {
                    Pair<Integer, Integer> aacAudioSpecificConfig2 = CodecSpecificDataUtil.parseAacAudioSpecificConfig(bArr);
                    int iIntValue6 = ((Integer) aacAudioSpecificConfig2.first).intValue();
                    iIntValue = ((Integer) aacAudioSpecificConfig2.second).intValue();
                    i7 = iIntValue6;
                } else {
                    i7 = i7;
                }
            } else {
                i7 = i7;
            }
            int i115 = i8 + i9;
            c3 = c;
            i8 = i115;
            drmInitData2 = drmInitData2;
            z4 = z3;
            i13 = i2;
        }
        DrmInitData drmInitData4 = drmInitData2;
        int i116 = i7;
        if (stsdData.format == null) {
        }
    }

    private static int findEsdsPosition(ParsableByteArray parsableByteArray, int i, int i2) {
        int position = parsableByteArray.getPosition();
        while (position - i < i2) {
            parsableByteArray.setPosition(position);
            int i3 = parsableByteArray.readInt();
            Assertions.checkArgument(i3 > 0, "childAtomSize should be positive");
            if (parsableByteArray.readInt() == 1702061171) {
                return position;
            }
            position += i3;
        }
        return -1;
    }

    private static Pair<String, byte[]> parseEsdsFromParent(ParsableByteArray parsableByteArray, int i) {
        parsableByteArray.setPosition(i + 12);
        parsableByteArray.skipBytes(1);
        parseExpandableClassSize(parsableByteArray);
        parsableByteArray.skipBytes(2);
        int unsignedByte = parsableByteArray.readUnsignedByte();
        if ((unsignedByte & 128) != 0) {
            parsableByteArray.skipBytes(2);
        }
        if ((unsignedByte & 64) != 0) {
            parsableByteArray.skipBytes(parsableByteArray.readUnsignedShort());
        }
        if ((unsignedByte & 32) != 0) {
            parsableByteArray.skipBytes(2);
        }
        parsableByteArray.skipBytes(1);
        parseExpandableClassSize(parsableByteArray);
        String mimeTypeFromMp4ObjectType = MimeTypes.getMimeTypeFromMp4ObjectType(parsableByteArray.readUnsignedByte());
        if ("audio/mpeg".equals(mimeTypeFromMp4ObjectType) || "audio/vnd.dts".equals(mimeTypeFromMp4ObjectType) || "audio/vnd.dts.hd".equals(mimeTypeFromMp4ObjectType)) {
            return Pair.create(mimeTypeFromMp4ObjectType, null);
        }
        parsableByteArray.skipBytes(12);
        parsableByteArray.skipBytes(1);
        int expandableClassSize = parseExpandableClassSize(parsableByteArray);
        byte[] bArr = new byte[expandableClassSize];
        parsableByteArray.readBytes(bArr, 0, expandableClassSize);
        return Pair.create(mimeTypeFromMp4ObjectType, bArr);
    }

    private static Pair<Integer, TrackEncryptionBox> parseSampleEntryEncryptionData(ParsableByteArray parsableByteArray, int i, int i2) {
        Pair<Integer, TrackEncryptionBox> commonEncryptionSinfFromParent;
        int position = parsableByteArray.getPosition();
        while (position - i < i2) {
            parsableByteArray.setPosition(position);
            int i3 = parsableByteArray.readInt();
            Assertions.checkArgument(i3 > 0, "childAtomSize should be positive");
            if (parsableByteArray.readInt() == 1936289382 && (commonEncryptionSinfFromParent = parseCommonEncryptionSinfFromParent(parsableByteArray, position, i3)) != null) {
                return commonEncryptionSinfFromParent;
            }
            position += i3;
        }
        return null;
    }

    static Pair<Integer, TrackEncryptionBox> parseCommonEncryptionSinfFromParent(ParsableByteArray parsableByteArray, int i, int i2) {
        int i3 = i + 8;
        int i4 = -1;
        int i5 = 0;
        String string = null;
        Integer numValueOf = null;
        while (i3 - i < i2) {
            parsableByteArray.setPosition(i3);
            int i6 = parsableByteArray.readInt();
            int i7 = parsableByteArray.readInt();
            if (i7 == 1718775137) {
                numValueOf = Integer.valueOf(parsableByteArray.readInt());
            } else if (i7 == 1935894637) {
                parsableByteArray.skipBytes(4);
                string = parsableByteArray.readString(4);
            } else if (i7 == 1935894633) {
                i4 = i3;
                i5 = i6;
            }
            i3 += i6;
        }
        if (!"cenc".equals(string) && !"cbc1".equals(string) && !"cens".equals(string) && !"cbcs".equals(string)) {
            return null;
        }
        Assertions.checkArgument(numValueOf != null, "frma atom is mandatory");
        Assertions.checkArgument(i4 != -1, "schi atom is mandatory");
        TrackEncryptionBox schiFromParent = parseSchiFromParent(parsableByteArray, i4, i5, string);
        Assertions.checkArgument(schiFromParent != null, "tenc atom is mandatory");
        return Pair.create(numValueOf, schiFromParent);
    }

    private static TrackEncryptionBox parseSchiFromParent(ParsableByteArray parsableByteArray, int i, int i2, String str) {
        int i3;
        int i4;
        int i5 = i + 8;
        while (true) {
            byte[] bArr = null;
            if (i5 - i >= i2) {
                return null;
            }
            parsableByteArray.setPosition(i5);
            int i6 = parsableByteArray.readInt();
            if (parsableByteArray.readInt() == 1952804451) {
                int fullAtomVersion = Atom.parseFullAtomVersion(parsableByteArray.readInt());
                parsableByteArray.skipBytes(1);
                if (fullAtomVersion == 0) {
                    parsableByteArray.skipBytes(1);
                    i4 = 0;
                    i3 = 0;
                } else {
                    int unsignedByte = parsableByteArray.readUnsignedByte();
                    i3 = unsignedByte & 15;
                    i4 = (unsignedByte & 240) >> 4;
                }
                boolean z = parsableByteArray.readUnsignedByte() == 1;
                int unsignedByte2 = parsableByteArray.readUnsignedByte();
                byte[] bArr2 = new byte[16];
                parsableByteArray.readBytes(bArr2, 0, 16);
                if (z && unsignedByte2 == 0) {
                    int unsignedByte3 = parsableByteArray.readUnsignedByte();
                    bArr = new byte[unsignedByte3];
                    parsableByteArray.readBytes(bArr, 0, unsignedByte3);
                }
                return new TrackEncryptionBox(z, str, unsignedByte2, bArr2, i4, i3, bArr);
            }
            i5 += i6;
        }
    }

    private static byte[] parseProjFromParent(ParsableByteArray parsableByteArray, int i, int i2) {
        int i3 = i + 8;
        while (i3 - i < i2) {
            parsableByteArray.setPosition(i3);
            int i4 = parsableByteArray.readInt();
            if (parsableByteArray.readInt() == 1886547818) {
                return Arrays.copyOfRange(parsableByteArray.data, i3, i4 + i3);
            }
            i3 += i4;
        }
        return null;
    }

    private static int parseExpandableClassSize(ParsableByteArray parsableByteArray) {
        int unsignedByte = parsableByteArray.readUnsignedByte();
        int i = unsignedByte & 127;
        while ((unsignedByte & 128) == 128) {
            unsignedByte = parsableByteArray.readUnsignedByte();
            i = (i << 7) | (unsignedByte & 127);
        }
        return i;
    }

    private static boolean canApplyEditWithGaplessInfo(long[] jArr, long j, long j2, long j3) {
        int length = jArr.length - 1;
        return jArr[0] <= j2 && j2 < jArr[Util.constrainValue(4, 0, length)] && jArr[Util.constrainValue(jArr.length - 4, 0, length)] < j3 && j3 <= j;
    }

    private AtomParsers() {
    }

    private static final class ChunkIterator {
        private final ParsableByteArray chunkOffsets;
        private final boolean chunkOffsetsAreLongs;
        public int index;
        public final int length;
        private int nextSamplesPerChunkChangeIndex;
        public int numSamples;
        public long offset;
        private int remainingSamplesPerChunkChanges;
        private final ParsableByteArray stsc;

        public ChunkIterator(ParsableByteArray parsableByteArray, ParsableByteArray parsableByteArray2, boolean z) {
            this.stsc = parsableByteArray;
            this.chunkOffsets = parsableByteArray2;
            this.chunkOffsetsAreLongs = z;
            parsableByteArray2.setPosition(12);
            this.length = parsableByteArray2.readUnsignedIntToInt();
            parsableByteArray.setPosition(12);
            this.remainingSamplesPerChunkChanges = parsableByteArray.readUnsignedIntToInt();
            Assertions.checkState(parsableByteArray.readInt() == 1, "first_chunk must be 1");
            this.index = -1;
        }

        public boolean moveNext() {
            int i = this.index + 1;
            this.index = i;
            if (i == this.length) {
                return false;
            }
            this.offset = this.chunkOffsetsAreLongs ? this.chunkOffsets.readUnsignedLongToLong() : this.chunkOffsets.readUnsignedInt();
            if (this.index == this.nextSamplesPerChunkChangeIndex) {
                this.numSamples = this.stsc.readUnsignedIntToInt();
                this.stsc.skipBytes(4);
                int i2 = this.remainingSamplesPerChunkChanges - 1;
                this.remainingSamplesPerChunkChanges = i2;
                this.nextSamplesPerChunkChangeIndex = i2 > 0 ? this.stsc.readUnsignedIntToInt() - 1 : -1;
            }
            return true;
        }
    }

    private static final class TkhdData {
        private final long duration;
        private final int id;
        private final int rotationDegrees;

        public TkhdData(int i, long j, int i2) {
            this.id = i;
            this.duration = j;
            this.rotationDegrees = i2;
        }
    }

    private static final class StsdData {
        public static final int STSD_HEADER_SIZE = 8;
        public Format format;
        public int nalUnitLengthFieldLength;
        public int requiredSampleTransformation = 0;
        public final TrackEncryptionBox[] trackEncryptionBoxes;

        public StsdData(int i) {
            this.trackEncryptionBoxes = new TrackEncryptionBox[i];
        }
    }

    static final class StszSampleSizeBox implements SampleSizeBox {
        private final ParsableByteArray data;
        private final int fixedSampleSize;
        private final int sampleCount;

        public StszSampleSizeBox(Atom.LeafAtom leafAtom) {
            ParsableByteArray parsableByteArray = leafAtom.data;
            this.data = parsableByteArray;
            parsableByteArray.setPosition(12);
            this.fixedSampleSize = parsableByteArray.readUnsignedIntToInt();
            this.sampleCount = parsableByteArray.readUnsignedIntToInt();
        }

        @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4.AtomParsers.SampleSizeBox
        public int getSampleCount() {
            return this.sampleCount;
        }

        @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4.AtomParsers.SampleSizeBox
        public int readNextSampleSize() {
            int i = this.fixedSampleSize;
            return i == 0 ? this.data.readUnsignedIntToInt() : i;
        }

        @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4.AtomParsers.SampleSizeBox
        public boolean isFixedSampleSize() {
            return this.fixedSampleSize != 0;
        }
    }

    static final class Stz2SampleSizeBox implements SampleSizeBox {
        private int currentByte;
        private final ParsableByteArray data;
        private final int fieldSize;
        private final int sampleCount;
        private int sampleIndex;

        @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4.AtomParsers.SampleSizeBox
        public boolean isFixedSampleSize() {
            return false;
        }

        public Stz2SampleSizeBox(Atom.LeafAtom leafAtom) {
            ParsableByteArray parsableByteArray = leafAtom.data;
            this.data = parsableByteArray;
            parsableByteArray.setPosition(12);
            this.fieldSize = parsableByteArray.readUnsignedIntToInt() & 255;
            this.sampleCount = parsableByteArray.readUnsignedIntToInt();
        }

        @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4.AtomParsers.SampleSizeBox
        public int getSampleCount() {
            return this.sampleCount;
        }

        @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4.AtomParsers.SampleSizeBox
        public int readNextSampleSize() {
            int i = this.fieldSize;
            if (i == 8) {
                return this.data.readUnsignedByte();
            }
            if (i == 16) {
                return this.data.readUnsignedShort();
            }
            int i2 = this.sampleIndex;
            this.sampleIndex = i2 + 1;
            if (i2 % 2 == 0) {
                int unsignedByte = this.data.readUnsignedByte();
                this.currentByte = unsignedByte;
                return (unsignedByte & 240) >> 4;
            }
            return this.currentByte & 15;
        }
    }
}
