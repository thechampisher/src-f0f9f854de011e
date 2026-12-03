package androidx.media3.common.audio;

import androidx.media3.common.Format;
import androidx.media3.common.Timeline;
import androidx.media3.common.util.Util;
import com.google.common.base.Preconditions;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Objects;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: loaded from: classes6.dex */
public interface AudioProcessor {
    public static final ByteBuffer EMPTY_BUFFER = ByteBuffer.allocateDirect(0).order(ByteOrder.nativeOrder());

    AudioFormat configure(AudioFormat audioFormat) throws UnhandledAudioFormatException;

    default long getDurationAfterProcessorApplied(long j) {
        return j;
    }

    ByteBuffer getOutput();

    boolean isActive();

    boolean isEnded();

    void queueEndOfStream();

    void queueInput(ByteBuffer byteBuffer);

    void reset();

    public static final class AudioFormat {
        public static final AudioFormat NOT_SET = new AudioFormat(-1, -1, -1);
        public final int bytesPerFrame;
        public final int channelCount;
        public final int encoding;
        public final int sampleRate;

        public AudioFormat(Format format) {
            this(format.sampleRate, format.channelCount, format.pcmEncoding);
        }

        public AudioFormat(int i, int i2, int i3) {
            this.sampleRate = i;
            this.channelCount = i2;
            this.encoding = i3;
            this.bytesPerFrame = Util.isEncodingLinearPcm(i3) ? Util.getPcmFrameSize(i3, i2) : -1;
        }

        public String toString() {
            return "AudioFormat[sampleRate=" + this.sampleRate + ", channelCount=" + this.channelCount + ", encoding=" + this.encoding + AbstractJsonLexerKt.END_LIST;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof AudioFormat)) {
                return false;
            }
            AudioFormat audioFormat = (AudioFormat) obj;
            return this.sampleRate == audioFormat.sampleRate && this.channelCount == audioFormat.channelCount && this.encoding == audioFormat.encoding;
        }

        public int hashCode() {
            return Objects.hash(Integer.valueOf(this.sampleRate), Integer.valueOf(this.channelCount), Integer.valueOf(this.encoding));
        }
    }

    public static final class UnhandledAudioFormatException extends Exception {
        public final AudioFormat inputAudioFormat;

        public UnhandledAudioFormatException(AudioFormat audioFormat) {
            this("Unhandled input format:", audioFormat);
        }

        public UnhandledAudioFormatException(String str, AudioFormat audioFormat) {
            super(str + " " + audioFormat);
            this.inputAudioFormat = audioFormat;
        }
    }

    public static final class StreamMetadata {
        public static final StreamMetadata DEFAULT = new Builder().build();
        public final Object periodUid;
        public final long positionOffsetUs;
        public final Timeline timeline;

        public static final class Builder {
            private Object periodUid;
            private long positionOffsetUs;
            private Timeline timeline;

            public Builder() {
                this.positionOffsetUs = 0L;
                this.timeline = Timeline.EMPTY;
                this.periodUid = null;
            }

            private Builder(StreamMetadata streamMetadata) {
                this.positionOffsetUs = streamMetadata.positionOffsetUs;
                this.timeline = streamMetadata.timeline;
                this.periodUid = streamMetadata.periodUid;
            }

            public Builder setPositionOffsetUs(long j) {
                this.positionOffsetUs = j;
                return this;
            }

            public Builder setTimeline(Timeline timeline) {
                this.timeline = timeline;
                return this;
            }

            public Builder setPeriodUid(Object obj) {
                this.periodUid = obj;
                return this;
            }

            public StreamMetadata build() {
                Object obj;
                if (!this.timeline.isEmpty() && (obj = this.periodUid) != null) {
                    Preconditions.checkArgument(this.timeline.getIndexOfPeriod(obj) != -1);
                }
                return new StreamMetadata(this);
            }
        }

        @Deprecated
        public StreamMetadata(long j) {
            this(new Builder().setPositionOffsetUs(j));
        }

        private StreamMetadata(Builder builder) {
            this.positionOffsetUs = builder.positionOffsetUs;
            this.timeline = builder.timeline;
            this.periodUid = builder.periodUid;
        }

        public Builder buildUpon() {
            return new Builder();
        }
    }

    @Deprecated
    default void flush() {
        throw new IllegalStateException("AudioProcessor must implement at least one #flush() overload.");
    }

    default void flush(StreamMetadata streamMetadata) {
        flush();
    }
}
