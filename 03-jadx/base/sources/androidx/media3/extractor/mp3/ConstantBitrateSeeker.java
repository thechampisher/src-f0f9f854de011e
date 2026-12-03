package androidx.media3.extractor.mp3;

import androidx.media3.extractor.ConstantBitrateSeekMap;
import androidx.media3.extractor.MpegAudioUtil;
import androidx.media3.extractor.SeekMap;
import androidx.media3.extractor.SeekPoint;

/* JADX INFO: loaded from: classes6.dex */
final class ConstantBitrateSeeker extends ConstantBitrateSeekMap implements Seeker {
    private final long dataEndPosition;
    private final long durationUs;

    public ConstantBitrateSeeker(long j, long j2, MpegAudioUtil.Header header, boolean z) {
        this(j, j2, header.bitrate, header.frameSize, z, -9223372036854775807L);
    }

    public ConstantBitrateSeeker(long j, long j2, int i, int i2, boolean z, long j3) {
        this(j, j2, i, i2, z, true, j3);
    }

    private ConstantBitrateSeeker(long j, long j2, int i, int i2, boolean z, boolean z2, long j3) {
        super(j, j2, i, i2, z, z2);
        long j4 = j;
        this.durationUs = j3;
        this.dataEndPosition = j4 == -1 ? -1L : j4;
    }

    @Override // androidx.media3.extractor.mp3.Seeker
    public long getTimeUs(long j) {
        return getTimeUsAtPosition(j);
    }

    @Override // androidx.media3.extractor.ConstantBitrateSeekMap, androidx.media3.extractor.SeekMap
    public SeekMap.SeekPoints getSeekPoints(long j) {
        long j2 = this.durationUs;
        if (j2 != -9223372036854775807L && j >= j2 && this.dataEndPosition != -1) {
            return new SeekMap.SeekPoints(new SeekPoint(Math.max(0L, this.durationUs - getTimeUsAtPosition(getFirstFramePosition() + ((long) getFrameSize()))), Math.max(getFirstFramePosition(), this.dataEndPosition - ((long) getFrameSize()))));
        }
        return super.getSeekPoints(j);
    }

    @Override // androidx.media3.extractor.mp3.Seeker
    public long getDataStartPosition() {
        return getFirstFramePosition();
    }

    @Override // androidx.media3.extractor.mp3.Seeker
    public long getDataEndPosition() {
        return this.dataEndPosition;
    }

    @Override // androidx.media3.extractor.ConstantBitrateSeekMap, androidx.media3.extractor.SeekMap
    public long getDurationUs() {
        long j = this.durationUs;
        return j != -9223372036854775807L ? j : super.getDurationUs();
    }

    @Override // androidx.media3.extractor.mp3.Seeker
    public int getAverageBitrate() {
        return getBitrate();
    }

    public ConstantBitrateSeeker copyWithNewDataEndPosition(long j) {
        return new ConstantBitrateSeeker(j, getFirstFramePosition(), getAverageBitrate(), getFrameSize(), shouldAllowSeeksIfLengthUnknown(), false, this.durationUs);
    }
}
