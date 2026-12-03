package androidx.media3.extractor.mp3;

import androidx.media3.common.Metadata;
import androidx.media3.common.util.ParsableByteArray;
import androidx.media3.common.util.Util;
import androidx.media3.extractor.MpegAudioUtil;

/* JADX INFO: loaded from: classes6.dex */
final class XingFrame {
    private static final int LAME_TO_DECODED_PCM_TRIM_OFFSET_SAMPLES = 529;
    public final long dataSize;
    public final int encoderDelay;
    public final int encoderPadding;
    public final long frameCount;
    public final MpegAudioUtil.Header header;
    public final Mp3InfoReplayGain replayGain;
    public final long[] tableOfContents;

    private XingFrame(MpegAudioUtil.Header header, long j, long j2, long[] jArr, Mp3InfoReplayGain mp3InfoReplayGain, int i, int i2) {
        this.header = new MpegAudioUtil.Header(header);
        this.frameCount = j;
        this.dataSize = j2;
        this.tableOfContents = jArr;
        this.replayGain = mp3InfoReplayGain;
        this.encoderDelay = i;
        this.encoderPadding = i2;
    }

    public static XingFrame parse(MpegAudioUtil.Header header, ParsableByteArray parsableByteArray) {
        long[] jArr;
        int i;
        int i2;
        int i3 = parsableByteArray.readInt();
        int unsignedIntToInt = (i3 & 1) != 0 ? parsableByteArray.readUnsignedIntToInt() : -1;
        long unsignedInt = (i3 & 2) != 0 ? parsableByteArray.readUnsignedInt() : -1L;
        Mp3InfoReplayGain mp3InfoReplayGain = null;
        if ((i3 & 4) == 4) {
            long[] jArr2 = new long[100];
            for (int i4 = 0; i4 < 100; i4++) {
                jArr2[i4] = parsableByteArray.readUnsignedByte();
            }
            jArr = jArr2;
        } else {
            jArr = null;
        }
        if ((i3 & 8) != 0) {
            parsableByteArray.skipBytes(4);
        }
        if (parsableByteArray.bytesLeft() >= 24) {
            String string = parsableByteArray.readString(9);
            parsableByteArray.skipBytes(2);
            mp3InfoReplayGain = Mp3InfoReplayGain.parse(parsableByteArray.readFloat(), parsableByteArray.readUnsignedShort(), parsableByteArray.readUnsignedShort());
            parsableByteArray.skipBytes(2);
            int unsignedInt24 = parsableByteArray.readUnsignedInt24();
            int i5 = (16773120 & unsignedInt24) >> 12;
            int iMax = unsignedInt24 & 4095;
            if (usesLameGaplessEncoding(string)) {
                i5 += LAME_TO_DECODED_PCM_TRIM_OFFSET_SAMPLES;
                iMax = Math.max(0, iMax - 529);
            }
            i2 = iMax;
            i = i5;
        } else {
            i = -1;
            i2 = -1;
        }
        return new XingFrame(header, unsignedIntToInt, unsignedInt, jArr, mp3InfoReplayGain, i, i2);
    }

    public long computeDurationUs() {
        int i;
        long j = this.frameCount;
        if (j == -1 || j == 0) {
            return -9223372036854775807L;
        }
        long j2 = j * ((long) this.header.samplesPerFrame);
        int i2 = this.encoderDelay;
        if (i2 != -1 && (i = this.encoderPadding) != -1) {
            j2 -= (long) (i2 + i);
        }
        if (j2 <= 0) {
            return -9223372036854775807L;
        }
        return Util.sampleCountToDurationUs(j2 - 1, this.header.sampleRate);
    }

    private static boolean usesLameGaplessEncoding(String str) {
        return str.startsWith("LAME") || str.startsWith("Lavf") || str.startsWith("Lavc");
    }

    public Metadata getMetadata() {
        if (this.replayGain != null) {
            return new Metadata(this.replayGain);
        }
        return null;
    }
}
