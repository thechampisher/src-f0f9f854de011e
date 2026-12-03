package androidx.media3.extractor.mp4;

import androidx.media3.common.Format;
import com.google.common.base.Preconditions;
import com.google.common.primitives.ImmutableLongArray;
import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/* JADX INFO: loaded from: classes6.dex */
public final class Track {
    public static final long TIMESCALE_UNSET = -1;
    public static final int TRANSFORMATION_CEA608_CDAT = 1;
    public static final int TRANSFORMATION_NONE = 0;
    public final int chapterTrackId;
    public final long durationUs;
    public final ImmutableLongArray editListDurations;
    public final ImmutableLongArray editListMediaTimes;
    public final Format format;
    public final int id;
    public final long mediaDurationUs;
    public final long movieTimescale;
    public final int nalUnitLengthFieldLength;
    private final TrackEncryptionBox[] sampleDescriptionEncryptionBoxes;
    public final int sampleTransformation;
    public final boolean shouldBeExposed;
    public final long timescale;
    public final int type;

    @Target({ElementType.TYPE_USE})
    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface Transformation {
    }

    public static final class Builder {
        private int chapterTrackId;
        private long durationUs;
        private ImmutableLongArray editListDurations;
        private ImmutableLongArray editListMediaTimes;
        private Format format;
        private int id;
        private long mediaDurationUs;
        private long movieTimescale;
        private int nalUnitLengthFieldLength;
        private TrackEncryptionBox[] sampleDescriptionEncryptionBoxes;
        private int sampleTransformation;
        private boolean shouldBeExposed;
        private long timescale;
        private int type;

        public Builder() {
            this.type = -1;
            this.timescale = -1L;
            this.movieTimescale = -1L;
            this.durationUs = -9223372036854775807L;
            this.mediaDurationUs = -9223372036854775807L;
            this.sampleTransformation = 0;
            this.shouldBeExposed = true;
            this.chapterTrackId = -1;
        }

        private Builder(Track track) {
            this.id = track.id;
            this.type = track.type;
            this.timescale = track.timescale;
            this.movieTimescale = track.movieTimescale;
            this.durationUs = track.durationUs;
            this.mediaDurationUs = track.mediaDurationUs;
            this.format = track.format;
            this.sampleTransformation = track.sampleTransformation;
            this.sampleDescriptionEncryptionBoxes = track.sampleDescriptionEncryptionBoxes;
            this.nalUnitLengthFieldLength = track.nalUnitLengthFieldLength;
            this.editListDurations = track.editListDurations;
            this.editListMediaTimes = track.editListMediaTimes;
            this.shouldBeExposed = track.shouldBeExposed;
            this.chapterTrackId = track.chapterTrackId;
        }

        public Builder setId(int i) {
            this.id = i;
            return this;
        }

        public Builder setType(int i) {
            this.type = i;
            return this;
        }

        public Builder setTimescale(long j) {
            this.timescale = j;
            return this;
        }

        public Builder setMovieTimescale(long j) {
            this.movieTimescale = j;
            return this;
        }

        public Builder setDurationUs(long j) {
            this.durationUs = j;
            return this;
        }

        public Builder setMediaDurationUs(long j) {
            this.mediaDurationUs = j;
            return this;
        }

        public Builder setFormat(Format format) {
            this.format = format;
            return this;
        }

        public Builder setSampleTransformation(int i) {
            this.sampleTransformation = i;
            return this;
        }

        public Builder setSampleDescriptionEncryptionBoxes(TrackEncryptionBox[] trackEncryptionBoxArr) {
            this.sampleDescriptionEncryptionBoxes = trackEncryptionBoxArr == null ? null : (TrackEncryptionBox[]) trackEncryptionBoxArr.clone();
            return this;
        }

        public Builder setNalUnitLengthFieldLength(int i) {
            this.nalUnitLengthFieldLength = i;
            return this;
        }

        public Builder setEditListDurations(ImmutableLongArray immutableLongArray) {
            this.editListDurations = immutableLongArray;
            return this;
        }

        public Builder setEditListMediaTimes(ImmutableLongArray immutableLongArray) {
            this.editListMediaTimes = immutableLongArray;
            return this;
        }

        public Builder setShouldBeExposed(boolean z) {
            this.shouldBeExposed = z;
            return this;
        }

        public Builder setChapterTrackId(int i) {
            this.chapterTrackId = i;
            return this;
        }

        public Track build() {
            Preconditions.checkNotNull(this.format);
            return new Track(this);
        }
    }

    private Track(Builder builder) {
        this.id = builder.id;
        this.type = builder.type;
        this.timescale = builder.timescale;
        this.movieTimescale = builder.movieTimescale;
        this.durationUs = builder.durationUs;
        this.mediaDurationUs = builder.mediaDurationUs;
        this.format = (Format) Preconditions.checkNotNull(builder.format);
        this.sampleTransformation = builder.sampleTransformation;
        this.sampleDescriptionEncryptionBoxes = builder.sampleDescriptionEncryptionBoxes;
        this.nalUnitLengthFieldLength = builder.nalUnitLengthFieldLength;
        this.editListDurations = builder.editListDurations;
        this.editListMediaTimes = builder.editListMediaTimes;
        this.shouldBeExposed = builder.shouldBeExposed;
        this.chapterTrackId = builder.chapterTrackId;
    }

    @Deprecated
    public Track(int i, int i2, long j, long j2, long j3, long j4, Format format, int i3, TrackEncryptionBox[] trackEncryptionBoxArr, int i4, long[] jArr, long[] jArr2, boolean z, int i5) {
        this.id = i;
        this.type = i2;
        this.timescale = j;
        this.movieTimescale = j2;
        this.durationUs = j3;
        this.mediaDurationUs = j4;
        this.format = format;
        this.sampleTransformation = i3;
        this.sampleDescriptionEncryptionBoxes = trackEncryptionBoxArr == null ? null : (TrackEncryptionBox[]) trackEncryptionBoxArr.clone();
        this.nalUnitLengthFieldLength = i4;
        this.editListDurations = jArr == null ? null : ImmutableLongArray.copyOf(jArr);
        this.editListMediaTimes = jArr2 != null ? ImmutableLongArray.copyOf(jArr2) : null;
        this.shouldBeExposed = z;
        this.chapterTrackId = i5;
    }

    public Builder buildUpon() {
        return new Builder();
    }

    public TrackEncryptionBox getSampleDescriptionEncryptionBox(int i) {
        TrackEncryptionBox[] trackEncryptionBoxArr = this.sampleDescriptionEncryptionBoxes;
        if (trackEncryptionBoxArr == null) {
            return null;
        }
        return trackEncryptionBoxArr[i];
    }

    @Deprecated
    public Track copyWithFormat(Format format) {
        return buildUpon().setFormat(format).build();
    }

    @Deprecated
    public Track copyWithoutEditLists() {
        return buildUpon().setEditListDurations(null).setEditListMediaTimes(null).build();
    }
}
