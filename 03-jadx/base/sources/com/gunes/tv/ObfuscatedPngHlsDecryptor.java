package com.gunes.tv;

import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.media3.exoplayer.upstream.CmcdData;
import com.google.common.base.Ascii;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.zip.GZIPInputStream;
import java.util.zip.Inflater;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntProgression;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ObfuscatedPngHlsDecryptor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0017\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001&B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0018\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\t2\b\b\u0002\u0010\u0012\u001a\u00020\u0007J\u000e\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\tJ\u0010\u0010\u0014\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tJ\u0010\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tJ*\u0010\u0016\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0019\u001a\u00020\u00072\u0006\u0010\u001a\u001a\u00020\u0007H\u0002J \u0010\u001b\u001a\u00020\u00072\u0006\u0010\u001c\u001a\u00020\u00072\u0006\u0010\u001d\u001a\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u0007H\u0002J\u0012\u0010\u001f\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0012\u0010 \u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0010\u0010!\u001a\u00020\u00072\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0012\u0010\"\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\tH\u0002J \u0010#\u001a\u00020\t2\u0006\u0010$\u001a\u00020\t2\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010%\u001a\u00020\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;", "", "<init>", "()V", "TAG", "", "XORSHIFT32_SEED", "", "PNG_SIGNATURE", "", "TIKTIKPX_MAGIC", "CHUNK_TYPE_IHDR", "CHUNK_TYPE_IDAT", "CHUNK_TYPE_PRIV", "CHUNK_TYPE_IEND", "isPngSignature", "", "data", TypedValues.CycleType.S_WAVE_OFFSET, "isWebpSignature", "tryDecryptMediaSegment", "tryDecryptPngSegment", "unwrapPngPixels", "raw", "width", "height", "colorType", "paeth", CmcdData.OBJECT_TYPE_AUDIO_ONLY, "b", "c", "inflateZlib", "decompressGzip", "findGzipMagic", "tryDecryptWebpSegment", "decryptXorshift32", "source", SessionDescription.ATTR_LENGTH, "DecryptedChunk", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ObfuscatedPngHlsDecryptor {
    private static final int CHUNK_TYPE_IDAT = 1229209940;
    private static final int CHUNK_TYPE_IEND = 1229278788;
    private static final int CHUNK_TYPE_IHDR = 1229472850;
    private static final int CHUNK_TYPE_PRIV = 1886538102;
    private static final String TAG = "PngHlsDecryptor";
    private static final int XORSHIFT32_SEED = -559038737;
    public static final ObfuscatedPngHlsDecryptor INSTANCE = new ObfuscatedPngHlsDecryptor();
    private static final byte[] PNG_SIGNATURE = {-119, 80, 78, 71, Ascii.CR, 10, Ascii.SUB, 10};
    private static final byte[] TIKTIKPX_MAGIC = {84, 73, 75, 84, 73, 75, 80, 88};
    public static final int $stable = 8;

    private ObfuscatedPngHlsDecryptor() {
    }

    public static /* synthetic */ boolean isPngSignature$default(ObfuscatedPngHlsDecryptor obfuscatedPngHlsDecryptor, byte[] bArr, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        return obfuscatedPngHlsDecryptor.isPngSignature(bArr, i);
    }

    public final boolean isPngSignature(byte[] data, int offset) {
        Intrinsics.checkNotNullParameter(data, "data");
        int length = data.length - offset;
        byte[] bArr = PNG_SIGNATURE;
        if (length < bArr.length) {
            return false;
        }
        int length2 = bArr.length;
        for (int i = 0; i < length2; i++) {
            if (data[offset + i] != PNG_SIGNATURE[i]) {
                return false;
            }
        }
        return true;
    }

    public final boolean isWebpSignature(byte[] data) {
        Intrinsics.checkNotNullParameter(data, "data");
        return data.length >= 12 && data[0] == 82 && data[1] == 73 && data[2] == 70 && data[3] == 70 && data[8] == 87 && data[9] == 69 && data[10] == 66 && data[11] == 80;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: ObfuscatedPngHlsDecryptor.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u000b\b\u0002\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003¢\u0006\u0004\b\b\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000b¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;", "", "seq", "", "payload", "", "payloadOffset", "payloadLength", "<init>", "(I[BII)V", "getSeq", "()I", "getPayload", "()[B", "getPayloadOffset", "getPayloadLength", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final class DecryptedChunk {
        private final byte[] payload;
        private final int payloadLength;
        private final int payloadOffset;
        private final int seq;

        public DecryptedChunk(int i, byte[] payload, int i2, int i3) {
            Intrinsics.checkNotNullParameter(payload, "payload");
            this.seq = i;
            this.payload = payload;
            this.payloadOffset = i2;
            this.payloadLength = i3;
        }

        public final int getSeq() {
            return this.seq;
        }

        public final byte[] getPayload() {
            return this.payload;
        }

        public final int getPayloadOffset() {
            return this.payloadOffset;
        }

        public final int getPayloadLength() {
            return this.payloadLength;
        }
    }

    public final byte[] tryDecryptMediaSegment(byte[] data) {
        int i;
        byte[] bArrTryDecryptWebpSegment;
        byte[] bArrTryDecryptPngSegment;
        Intrinsics.checkNotNullParameter(data, "data");
        if (data.length == 0) {
            return null;
        }
        if (data.length >= 188 && data[0] == 71 && (data.length < 376 || data[188] == 71)) {
            return data;
        }
        if (isPngSignature$default(this, data, 0, 2, null) && (bArrTryDecryptPngSegment = tryDecryptPngSegment(data)) != null) {
            return bArrTryDecryptPngSegment;
        }
        if (isWebpSignature(data) && (bArrTryDecryptWebpSegment = tryDecryptWebpSegment(data)) != null) {
            return bArrTryDecryptWebpSegment;
        }
        int iMin = Math.min(512, data.length - 376);
        for (int i2 = 0; i2 < iMin; i2++) {
            if (data[i2] == 71 && data[i2 + 188] == 71 && (data.length < (i = i2 + 376) || data[i] == 71)) {
                return ArraysKt.copyOfRange(data, i2, data.length);
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:104:0x02a6  */
    public final byte[] tryDecryptPngSegment(byte[] data) {
        byte[] bArr;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        ArrayList arrayList;
        int i6;
        byte[] bArrDecompressGzip;
        byte[] bArrUnwrapPngPixels;
        int i7;
        int i8;
        Intrinsics.checkNotNullParameter(data, "data");
        int i9 = 0;
        int i10 = 2;
        byte[] bArr2 = null;
        if (!isPngSignature$default(this, data, 0, 2, null)) {
            return null;
        }
        try {
            ArrayList arrayList2 = new ArrayList();
            ArrayList arrayList3 = new ArrayList();
            int i11 = 0;
            int i12 = 0;
            int i13 = 0;
            int i14 = 0;
            int i15 = 0;
            int i16 = 0;
            int i17 = 0;
            int i18 = 8;
            while (true) {
                bArr = bArr2;
                int i19 = i18 + 8;
                i = i10;
                try {
                    if (i19 <= data.length) {
                        i2 = i9;
                        int i20 = ((data[i18 + 1] & 255) << 16) | ((data[i18] & 255) << 24) | ((data[i18 + 2] & 255) << 8) | (data[i18 + 3] & 255);
                        i3 = 1;
                        int i21 = ((data[i18 + 4] & 255) << 24) | ((data[i18 + 5] & 255) << 16) | ((data[i18 + 6] & 255) << 8) | (data[i18 + 7] & 255);
                        if (i20 >= 0 && (i8 = i19 + i20) <= data.length) {
                            switch (i21) {
                                case CHUNK_TYPE_IDAT /* 1229209940 */:
                                    arrayList3.add(ArraysKt.copyOfRange(data, i19, i8));
                                    i12 += i20;
                                    i13 = i13;
                                    i18 = i8 + 4;
                                    bArr2 = bArr;
                                    i10 = i;
                                    i9 = i2;
                                    break;
                                case CHUNK_TYPE_IEND /* 1229278788 */:
                                    i13 = i13;
                                    i4 = i8 + 4;
                                    i5 = 1;
                                    break;
                                case CHUNK_TYPE_IHDR /* 1229472850 */:
                                    if (i20 >= 13) {
                                        i13 = ((data[i19] & 255) << 24) | ((data[i18 + 9] & 255) << 16) | ((data[i18 + 10] & 255) << 8) | (data[i18 + 11] & 255);
                                        i14 = ((data[i18 + 12] & 255) << 24) | ((data[i18 + 13] & 255) << 16) | ((data[i18 + 14] & 255) << 8) | (data[i18 + 15] & 255);
                                        i15 = data[i18 + 16] & 255;
                                        i16 = data[i18 + 17] & 255;
                                        i17 = data[i18 + 20] & 255;
                                    } else {
                                        i13 = i13;
                                    }
                                    i18 = i8 + 4;
                                    bArr2 = bArr;
                                    i10 = i;
                                    i9 = i2;
                                    break;
                                case CHUNK_TYPE_PRIV /* 1886538102 */:
                                    if (i20 >= 4) {
                                        byte[] bArrDecryptXorshift32 = decryptXorshift32(data, i19, i20);
                                        int i22 = i20 - 4;
                                        arrayList2.add(new DecryptedChunk(((bArrDecryptXorshift32[1] & 255) << 16) | ((bArrDecryptXorshift32[i2] & 255) << 24) | ((bArrDecryptXorshift32[i] & 255) << 8) | (bArrDecryptXorshift32[3] & 255), bArrDecryptXorshift32, 4, i22));
                                        i11 += i22;
                                    }
                                    i13 = i13;
                                    i18 = i8 + 4;
                                    bArr2 = bArr;
                                    i10 = i;
                                    i9 = i2;
                                default:
                                    i13 = i13;
                                    i18 = i8 + 4;
                                    bArr2 = bArr;
                                    i10 = i;
                                    i9 = i2;
                                    break;
                            }
                        }
                    } else {
                        i2 = i9;
                        i3 = 1;
                    }
                    i4 = -1;
                    i5 = i2;
                } catch (Exception e) {
                    e = e;
                    Log.e(TAG, "PNG segment decrypt hatası: " + e.getMessage(), e);
                    return bArr;
                }
            }
            if (i5 != 0 && i4 >= 0 && i4 < data.length && data[i4] == 71 && ((i7 = i4 + 188) >= data.length || data[i7] == 71)) {
                Log.d(TAG, "✅ PNG IEND arkasından TS akışı çıkarıldı (" + (data.length - i4) + " byte)");
                return ArraysKt.copyOfRange(data, i4, data.length);
            }
            if (arrayList2.isEmpty() || i11 <= 0) {
                arrayList = arrayList3;
            } else {
                ArrayList arrayList4 = arrayList2;
                if (arrayList4.size() > i3) {
                    CollectionsKt.sortWith(arrayList4, new Comparator() { // from class: com.gunes.tv.ObfuscatedPngHlsDecryptor$tryDecryptPngSegment$$inlined$sortBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Integer.valueOf(((ObfuscatedPngHlsDecryptor.DecryptedChunk) t).getSeq()), Integer.valueOf(((ObfuscatedPngHlsDecryptor.DecryptedChunk) t2).getSeq()));
                        }
                    });
                }
                byte[] bArr3 = new byte[i11];
                Iterator it = arrayList2.iterator();
                Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
                int payloadLength = i2;
                while (it.hasNext()) {
                    Object next = it.next();
                    Intrinsics.checkNotNullExpressionValue(next, "next(...)");
                    DecryptedChunk decryptedChunk = (DecryptedChunk) next;
                    System.arraycopy(decryptedChunk.getPayload(), decryptedChunk.getPayloadOffset(), bArr3, payloadLength, decryptedChunk.getPayloadLength());
                    payloadLength += decryptedChunk.getPayloadLength();
                    arrayList2 = arrayList2;
                    arrayList3 = arrayList3;
                }
                ArrayList arrayList5 = arrayList2;
                arrayList = arrayList3;
                if ((i11 == 0 ? 1 : i2) == 0 && bArr3[i2] == 71) {
                    Log.d(TAG, "✅ prIv PNG segmenti MPEG-TS'e dönüştürüldü (" + arrayList5.size() + " chunk, " + i11 + " byte)");
                    return bArr3;
                }
            }
            if (!arrayList.isEmpty() && i12 > 0) {
                byte[] bArr4 = new byte[i12];
                Iterator it2 = arrayList.iterator();
                Intrinsics.checkNotNullExpressionValue(it2, "iterator(...)");
                int length = i2;
                while (it2.hasNext()) {
                    Object next2 = it2.next();
                    Intrinsics.checkNotNullExpressionValue(next2, "next(...)");
                    byte[] bArr5 = (byte[]) next2;
                    System.arraycopy(bArr5, i2, bArr4, length, bArr5.length);
                    length += bArr5.length;
                    i2 = 0;
                }
                byte[] bArrInflateZlib = inflateZlib(bArr4);
                if (bArrInflateZlib != null) {
                    if (!(bArrInflateZlib.length == 0)) {
                        if (i13 > 0 && i14 > 0 && i15 == 8 && ((i16 == i || i16 == 6) && i17 == 0 && (bArrUnwrapPngPixels = unwrapPngPixels(bArrInflateZlib, i13, i14, i16)) != null)) {
                            return bArrUnwrapPngPixels;
                        }
                        int iFindGzipMagic = findGzipMagic(bArrInflateZlib);
                        if (iFindGzipMagic < 0 || (bArrDecompressGzip = decompressGzip(ArraysKt.copyOfRange(bArrInflateZlib, iFindGzipMagic, bArrInflateZlib.length))) == null) {
                            i6 = 0;
                        } else if (bArrDecompressGzip.length == 0) {
                            i6 = 0;
                        } else {
                            i6 = 0;
                            if (bArrDecompressGzip[0] == 71) {
                                Log.d(TAG, "✅ IDAT içinden doğrudan GZIP TS çıkarıldı (" + bArrDecompressGzip.length + " byte)");
                                return bArrDecompressGzip;
                            }
                        }
                        if (bArrInflateZlib.length >= 188) {
                            int iMin = Math.min(256, bArrInflateZlib.length - 376);
                            for (int i23 = i6; i23 < iMin; i23++) {
                                if (bArrInflateZlib[i23] == 71 && bArrInflateZlib[i23 + 188] == 71) {
                                    Log.d(TAG, "✅ IDAT içinden doğrudan TS akışı çıkarıldı (" + (bArrInflateZlib.length - i23) + " byte)");
                                    return ArraysKt.copyOfRange(bArrInflateZlib, i23, bArrInflateZlib.length);
                                }
                            }
                        }
                    }
                }
            }
            return bArr;
        } catch (Exception e2) {
            e = e2;
            bArr = null;
        }
    }

    private final byte[] unwrapPngPixels(byte[] raw, int width, int height, int colorType) {
        byte[] bArr;
        int i;
        int i2;
        byte[] bArrDecompressGzip;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7 = height;
        int i8 = colorType == 6 ? 4 : 3;
        int i9 = width * i8;
        int i10 = width * i7 * 3;
        try {
            byte[] bArr2 = new byte[i10];
            byte[] bArr3 = new byte[i9];
            byte[] bArr4 = new byte[i9];
            bArr = null;
            int i11 = 0;
            int i12 = 0;
            int i13 = 0;
            int i14 = -1;
            while (true) {
                if (i11 < i7) {
                    try {
                        if (i12 < raw.length) {
                            int i15 = i12 + 1;
                            int i16 = raw[i12] & 255;
                            int i17 = i15 + i9;
                            if (i17 <= raw.length) {
                                if (i16 != 0) {
                                    if (i16 == 1) {
                                        i3 = i11;
                                        int iMin = Math.min(i8, i9);
                                        for (int i18 = 0; i18 < iMin; i18++) {
                                            bArr4[i18] = raw[i15 + i18];
                                        }
                                        for (int i19 = i8; i19 < i9; i19++) {
                                            bArr4[i19] = (byte) (((raw[i15 + i19] & 255) + (bArr4[i19 - i8] & 255)) & 255);
                                        }
                                    } else if (i16 == 2) {
                                        i3 = i11;
                                        for (int i20 = 0; i20 < i9; i20++) {
                                            bArr4[i20] = (byte) (((raw[i15 + i20] & 255) + (bArr3[i20] & 255)) & 255);
                                        }
                                    } else if (i16 != 3) {
                                        if (i16 != 4) {
                                            System.arraycopy(raw, i15, bArr4, 0, i9);
                                        } else {
                                            int i21 = 0;
                                            while (i21 < i9) {
                                                bArr4[i21] = (byte) (((raw[i15 + i21] & 255) + paeth(i21 >= i8 ? bArr4[i21 - i8] & 255 : 0, bArr3[i21] & 255, i21 >= i8 ? bArr3[i21 - i8] & 255 : 0)) & 255);
                                                i21++;
                                                i11 = i11;
                                            }
                                        }
                                        i3 = i11;
                                    } else {
                                        i3 = i11;
                                        int i22 = 0;
                                        while (i22 < i9) {
                                            bArr4[i22] = (byte) (((raw[i15 + i22] & 255) + (((i22 >= i8 ? bArr4[i22 - i8] & 255 : 0) + (bArr3[i22] & 255)) >> 1)) & 255);
                                            i22++;
                                        }
                                    }
                                    i5 = 2;
                                    i4 = 0;
                                } else {
                                    i3 = i11;
                                    i4 = 0;
                                    System.arraycopy(raw, i15, bArr4, 0, i9);
                                    i5 = 2;
                                }
                                if (colorType == i5) {
                                    int i23 = i13;
                                    System.arraycopy(bArr4, i4, bArr2, i23, i9);
                                    i6 = i4;
                                    i = i23 + i9;
                                } else {
                                    i = i13;
                                    IntProgression intProgressionStep = RangesKt.step(RangesKt.until(i4, i9), 4);
                                    int first = intProgressionStep.getFirst();
                                    int last = intProgressionStep.getLast();
                                    int step = intProgressionStep.getStep();
                                    if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
                                        int i24 = i;
                                        while (true) {
                                            bArr2[i24] = bArr4[first];
                                            int i25 = i24 + 2;
                                            bArr2[i24 + 1] = bArr4[first + 1];
                                            i24 += 3;
                                            bArr2[i25] = bArr4[first + 2];
                                            if (first == last) {
                                                break;
                                            }
                                            first += step;
                                        }
                                        i = i24;
                                    }
                                    i6 = 0;
                                }
                                System.arraycopy(bArr4, i6, bArr3, i6, i9);
                                int i26 = i14;
                                if (i26 == -1 && i >= 12) {
                                    int length = TIKTIKPX_MAGIC.length;
                                    for (int i27 = 0; i27 < length; i27++) {
                                        if (bArr2[i27] != TIKTIKPX_MAGIC[i27]) {
                                            return null;
                                        }
                                    }
                                    int i28 = ((bArr2[10] & 255) << 8) | ((bArr2[8] & 255) << 24) | ((bArr2[9] & 255) << 16) | (bArr2[11] & 255);
                                    if (i28 > 0 && i28 + 12 <= i10) {
                                        i14 = i28;
                                    }
                                    return null;
                                }
                                i14 = i26;
                                if (i14 > 0 && i >= i14 + 12) {
                                    break;
                                }
                                i11 = i3 + 1;
                                i13 = i;
                                i12 = i17;
                                i7 = height;
                            }
                        }
                    } catch (Exception e) {
                        e = e;
                        Log.w(TAG, "unwrapPngPixels hatası: " + e.getMessage());
                    }
                }
                i = i13;
                i14 = i14;
                break;
            }
            if (i14 > 0 && i >= (i2 = i14 + 12)) {
                byte[] bArrCopyOfRange = ArraysKt.copyOfRange(bArr2, 12, i2);
                if (bArrCopyOfRange.length < 2 || bArrCopyOfRange[0] != 31 || bArrCopyOfRange[1] != -117 || (bArrDecompressGzip = decompressGzip(bArrCopyOfRange)) == null) {
                    return null;
                }
                if (!(bArrDecompressGzip.length == 0) && bArrDecompressGzip[0] == 71) {
                    Log.d(TAG, "✅ TikTok CDN TIKTIKPX PNG segmenti başarıyla çözüldü (" + bArrDecompressGzip.length + " byte)");
                    return bArrDecompressGzip;
                }
                return bArr;
            }
            return null;
        } catch (Exception e2) {
            e = e2;
            bArr = null;
        }
    }

    private final int paeth(int a, int b, int c) {
        int i = (a + b) - c;
        int iAbs = Math.abs(i - a);
        int iAbs2 = Math.abs(i - b);
        int iAbs3 = Math.abs(i - c);
        if (iAbs > iAbs2 || iAbs > iAbs3) {
            return iAbs2 <= iAbs3 ? b : c;
        }
        return a;
    }

    private final byte[] inflateZlib(byte[] data) {
        int iInflate;
        try {
            Inflater inflater = new Inflater();
            inflater.setInput(data);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(data.length * 2);
            byte[] bArr = new byte[16384];
            while (!inflater.finished() && ((iInflate = inflater.inflate(bArr)) != 0 || (!inflater.needsInput() && !inflater.needsDictionary()))) {
                byteArrayOutputStream.write(bArr, 0, iInflate);
            }
            inflater.end();
            return byteArrayOutputStream.toByteArray();
        } catch (Exception unused) {
            return null;
        }
    }

    private final byte[] decompressGzip(byte[] data) {
        try {
            GZIPInputStream gZIPInputStream = new GZIPInputStream(new ByteArrayInputStream(data));
            try {
                byte[] bytes = ByteStreamsKt.readBytes(gZIPInputStream);
                CloseableKt.closeFinally(gZIPInputStream, null);
                return bytes;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(gZIPInputStream, th);
                    throw th2;
                }
            }
        } catch (Exception unused) {
            return null;
        }
    }

    private final int findGzipMagic(byte[] data) {
        int length = data.length - 1;
        for (int i = 0; i < length; i++) {
            if (data[i] == 31 && data[i + 1] == -117) {
                return i;
            }
        }
        return -1;
    }

    private final byte[] tryDecryptWebpSegment(byte[] data) {
        int i;
        if (data.length < 16 || !isWebpSignature(data)) {
            return null;
        }
        int i2 = 12;
        while (true) {
            int i3 = i2 + 8;
            if (i3 <= data.length) {
                String str = new String(data, i2, 4, Charsets.US_ASCII);
                int i4 = (data[i2 + 4] & 255) | ((data[i2 + 5] & 255) << 8) | ((data[i2 + 6] & 255) << 16) | ((data[i2 + 7] & 255) << 24);
                if (i4 >= 0 && (i = i3 + i4) <= data.length) {
                    if (StringsKt.equals(str, "EXIF", true)) {
                        if (i4 < 188 || data[i3] != 71 || (i4 >= 376 && data[i2 + 196] != 71)) {
                            return null;
                        }
                        Log.d(TAG, "✅ WebP EXIF segmenti MPEG-TS'e dönüştürüldü (" + i4 + " byte)");
                        return ArraysKt.copyOfRange(data, i3, i);
                    }
                    i2 = i3 + i4 + (i4 & 1);
                }
            }
            return null;
        }
    }

    private final byte[] decryptXorshift32(byte[] source, int offset, int length) {
        byte[] bArr = new byte[length];
        int i = XORSHIFT32_SEED;
        for (int i2 = 0; i2 < length; i2++) {
            int i3 = i ^ (i << 13);
            int i4 = i3 ^ (i3 >>> 17);
            i = i4 ^ (i4 << 5);
            bArr[i2] = (byte) (source[offset + i2] ^ (i & 255));
        }
        return bArr;
    }
}
