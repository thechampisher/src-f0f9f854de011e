package com.gunes.tv;

import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0017\n\u0002\b\u0003\n\u0002\u0010\u0014\n\u0002\b\u0003\n\u0002\u0010\u0012\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001\u0013B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u0005J\u001e\u0010\u000b\u001a\u00020\t2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0005J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\u0012\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/Pcm16kWavUtils;", "", "<init>", "()V", "TARGET_SAMPLE_RATE", "", "analyzeSpeechActivity", "Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;", "pcm16Mono", "", "count", "resampleMonoFloatTo16kShort", "inputMono", "", "inputCount", "inputSampleRateHz", "encodePcm16MonoToWav", "", "sampleCount", "SpeechActivityResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class Pcm16kWavUtils {
    public static final int $stable = 0;
    public static final Pcm16kWavUtils INSTANCE = new Pcm16kWavUtils();
    public static final int TARGET_SAMPLE_RATE = 16000;

    private Pcm16kWavUtils() {
    }

    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u000e\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00062\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;", "", "rms", "", "activeFrameRatio", "hasSpeech", "", "<init>", "(DDZ)V", "getRms", "()D", "getActiveFrameRatio", "getHasSpeech", "()Z", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SpeechActivityResult {
        public static final int $stable = 0;
        private final double activeFrameRatio;
        private final boolean hasSpeech;
        private final double rms;

        public static /* synthetic */ SpeechActivityResult copy$default(SpeechActivityResult speechActivityResult, double d, double d2, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                d = speechActivityResult.rms;
            }
            double d3 = d;
            if ((i & 2) != 0) {
                d2 = speechActivityResult.activeFrameRatio;
            }
            double d4 = d2;
            if ((i & 4) != 0) {
                z = speechActivityResult.hasSpeech;
            }
            return speechActivityResult.copy(d3, d4, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final double getRms() {
            return this.rms;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final double getActiveFrameRatio() {
            return this.activeFrameRatio;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getHasSpeech() {
            return this.hasSpeech;
        }

        public final SpeechActivityResult copy(double rms, double activeFrameRatio, boolean hasSpeech) {
            return new SpeechActivityResult(rms, activeFrameRatio, hasSpeech);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SpeechActivityResult)) {
                return false;
            }
            SpeechActivityResult speechActivityResult = (SpeechActivityResult) other;
            return Double.compare(this.rms, speechActivityResult.rms) == 0 && Double.compare(this.activeFrameRatio, speechActivityResult.activeFrameRatio) == 0 && this.hasSpeech == speechActivityResult.hasSpeech;
        }

        public int hashCode() {
            return (((Double.hashCode(this.rms) * 31) + Double.hashCode(this.activeFrameRatio)) * 31) + Boolean.hashCode(this.hasSpeech);
        }

        public String toString() {
            return "SpeechActivityResult(rms=" + this.rms + ", activeFrameRatio=" + this.activeFrameRatio + ", hasSpeech=" + this.hasSpeech + ")";
        }

        public SpeechActivityResult(double d, double d2, boolean z) {
            this.rms = d;
            this.activeFrameRatio = d2;
            this.hasSpeech = z;
        }

        public final double getRms() {
            return this.rms;
        }

        public final double getActiveFrameRatio() {
            return this.activeFrameRatio;
        }

        public final boolean getHasSpeech() {
            return this.hasSpeech;
        }
    }

    public static /* synthetic */ SpeechActivityResult analyzeSpeechActivity$default(Pcm16kWavUtils pcm16kWavUtils, short[] sArr, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = sArr.length;
        }
        return pcm16kWavUtils.analyzeSpeechActivity(sArr, i);
    }

    public final SpeechActivityResult analyzeSpeechActivity(short[] pcm16Mono, int count) {
        Intrinsics.checkNotNullParameter(pcm16Mono, "pcm16Mono");
        int iMin = Math.min(count, pcm16Mono.length);
        if (iMin < 4000) {
            return new SpeechActivityResult(FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, false);
        }
        int i = 0;
        double d = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
        int i2 = 0;
        int i3 = 0;
        while (i < iMin) {
            int iMin2 = Math.min(i + 800, iMin);
            short s = pcm16Mono[i];
            int i4 = i;
            double d2 = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
            double d3 = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
            while (i4 < iMin2) {
                short s2 = pcm16Mono[i4];
                double d4 = ((double) s2) / 32768.0d;
                d2 += d4 * d4;
                double d5 = ((double) (s2 - s)) / 32768.0d;
                d3 += d5 * d5;
                i4++;
                s = s2;
            }
            d += d2;
            double dCoerceAtLeast = RangesKt.coerceAtLeast(iMin2 - i, 1);
            double dSqrt = Math.sqrt(d2 / dCoerceAtLeast);
            double dSqrt2 = Math.sqrt(d3 / dCoerceAtLeast);
            i2++;
            if (dSqrt >= 0.0065d || (dSqrt >= 0.0038d && dSqrt2 >= 0.0022d)) {
                i3++;
            }
            i = iMin2;
        }
        double dSqrt3 = Math.sqrt(d / ((double) iMin));
        double d6 = i2 > 0 ? ((double) i3) / ((double) i2) : FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
        return new SpeechActivityResult(dSqrt3, d6, dSqrt3 >= 0.0032d && d6 >= 0.05d);
    }

    public final short[] resampleMonoFloatTo16kShort(float[] inputMono, int inputCount, int inputSampleRateHz) {
        float f;
        Intrinsics.checkNotNullParameter(inputMono, "inputMono");
        int iMin = Math.min(inputCount, inputMono.length);
        int i = 0;
        if (iMin <= 0 || inputSampleRateHz <= 0) {
            return new short[0];
        }
        float f2 = 32767.0f;
        if (inputSampleRateHz == 16000) {
            short[] sArr = new short[iMin];
            while (i < iMin) {
                sArr[i] = (short) RangesKt.coerceIn(MathKt.roundToInt(inputMono[i] * 32767.0f), -32768, 32767);
                i++;
            }
            return sArr;
        }
        double d = ((double) inputSampleRateHz) / 16000.0d;
        int iCoerceAtLeast = RangesKt.coerceAtLeast((int) (((double) iMin) / d), 1);
        short[] sArr2 = new short[iCoerceAtLeast];
        int iCoerceAtLeast2 = RangesKt.coerceAtLeast((int) d, 1);
        int i2 = 0;
        while (i2 < iCoerceAtLeast) {
            double d2 = ((double) i2) * d;
            int i3 = iMin - 1;
            int iCoerceIn = RangesKt.coerceIn((int) d2, i, i3);
            float f3 = f2;
            if (iCoerceAtLeast2 >= 2) {
                int iMin2 = Math.min(iCoerceIn + iCoerceAtLeast2, iMin);
                float f4 = 0.0f;
                for (int i4 = iCoerceIn; i4 < iMin2; i4++) {
                    f4 += inputMono[i4];
                }
                f = f4 / (iMin2 - iCoerceIn);
            } else {
                float f5 = (float) (d2 - ((double) iCoerceIn));
                f = (inputMono[iCoerceIn] * (1.0f - f5)) + (inputMono[Math.min(iCoerceIn + 1, i3)] * f5);
            }
            sArr2[i2] = (short) RangesKt.coerceIn(MathKt.roundToInt(f * f3), -32768, 32767);
            i2++;
            f2 = f3;
            iCoerceAtLeast2 = iCoerceAtLeast2;
            i = 0;
        }
        return sArr2;
    }

    public static /* synthetic */ byte[] encodePcm16MonoToWav$default(Pcm16kWavUtils pcm16kWavUtils, short[] sArr, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = sArr.length;
        }
        return pcm16kWavUtils.encodePcm16MonoToWav(sArr, i);
    }

    public final byte[] encodePcm16MonoToWav(short[] pcm16Mono, int sampleCount) {
        Intrinsics.checkNotNullParameter(pcm16Mono, "pcm16Mono");
        int iCoerceAtLeast = RangesKt.coerceAtLeast(Math.min(sampleCount, pcm16Mono.length), 0);
        int i = iCoerceAtLeast * 2;
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(i + 44).order(ByteOrder.LITTLE_ENDIAN);
        byteBufferOrder.put((byte) 82);
        byteBufferOrder.put((byte) 73);
        byteBufferOrder.put((byte) 70);
        byteBufferOrder.put((byte) 70);
        byteBufferOrder.putInt(i + 36);
        byteBufferOrder.put((byte) 87);
        byteBufferOrder.put((byte) 65);
        byteBufferOrder.put((byte) 86);
        byteBufferOrder.put((byte) 69);
        byteBufferOrder.put((byte) 102);
        byteBufferOrder.put((byte) 109);
        byteBufferOrder.put((byte) 116);
        byteBufferOrder.put((byte) 32);
        byteBufferOrder.putInt(16);
        byteBufferOrder.putShort((short) 1);
        byteBufferOrder.putShort((short) 1);
        byteBufferOrder.putInt(16000);
        byteBufferOrder.putInt(32000);
        byteBufferOrder.putShort((short) 2);
        byteBufferOrder.putShort((short) 16);
        byteBufferOrder.put((byte) 100);
        byteBufferOrder.put((byte) 97);
        byteBufferOrder.put((byte) 116);
        byteBufferOrder.put((byte) 97);
        byteBufferOrder.putInt(i);
        for (int i2 = 0; i2 < iCoerceAtLeast; i2++) {
            byteBufferOrder.putShort(pcm16Mono[i2]);
        }
        byte[] bArrArray = byteBufferOrder.array();
        Intrinsics.checkNotNullExpressionValue(bArrArray, "array(...)");
        return bArrArray;
    }
}
