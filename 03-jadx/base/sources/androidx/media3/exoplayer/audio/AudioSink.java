package androidx.media3.exoplayer.audio;

import android.media.AudioDeviceInfo;
import androidx.media3.common.AudioAttributes;
import androidx.media3.common.AuxEffectInfo;
import androidx.media3.common.Format;
import androidx.media3.common.PlaybackParameters;
import androidx.media3.common.Timeline;
import androidx.media3.common.util.Clock;
import androidx.media3.exoplayer.analytics.PlayerId;
import androidx.media3.exoplayer.source.MediaSource;
import com.google.common.base.Preconditions;
import com.google.common.primitives.ImmutableIntArray;
import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.nio.ByteBuffer;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
public interface AudioSink {
    public static final long CURRENT_POSITION_NOT_SET = Long.MIN_VALUE;
    public static final int OFFLOAD_MODE_DISABLED = 0;
    public static final int OFFLOAD_MODE_ENABLED_GAPLESS_NOT_REQUIRED = 2;
    public static final int OFFLOAD_MODE_ENABLED_GAPLESS_REQUIRED = 1;
    public static final int SINK_FORMAT_SUPPORTED_DIRECTLY = 2;
    public static final int SINK_FORMAT_SUPPORTED_WITH_TRANSCODING = 1;
    public static final int SINK_FORMAT_UNSUPPORTED = 0;

    public interface Listener {
        default void onAudioCapabilitiesChanged() {
        }

        default void onAudioSessionIdChanged(int i) {
        }

        default void onAudioSinkError(Exception exc) {
        }

        default void onAudioTrackInitialized(AudioTrackConfig audioTrackConfig) {
        }

        default void onAudioTrackReleased(AudioTrackConfig audioTrackConfig) {
        }

        default void onOffloadBufferEmptying() {
        }

        default void onOffloadBufferFull() {
        }

        default void onPositionAdvancing(long j) {
        }

        void onPositionDiscontinuity();

        default void onSilenceSkipped() {
        }

        void onSkipSilenceEnabledChanged(boolean z);

        void onUnderrun(int i, long j, long j2);
    }

    @Target({ElementType.TYPE_USE})
    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface OffloadMode {
    }

    @Target({ElementType.TYPE_USE})
    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface SinkFormatSupport {
    }

    void disableTunneling();

    void enableTunnelingV21();

    void flush();

    AudioAttributes getAudioAttributes();

    default AudioCapabilities getAudioCapabilities() {
        return null;
    }

    long getAudioTrackBufferSizeUs();

    long getCurrentPositionUs(boolean z);

    int getFormatSupport(Format format);

    PlaybackParameters getPlaybackParameters();

    boolean getSkipSilenceEnabled();

    boolean handleBuffer(ByteBuffer byteBuffer, long j, int i) throws WriteException, InitializationException;

    void handleDiscontinuity();

    boolean hasPendingData();

    boolean isEnded();

    void pause();

    void play();

    void playToEndOfStream() throws WriteException;

    default void release() {
    }

    void reset();

    void setAudioAttributes(AudioAttributes audioAttributes);

    void setAudioSessionId(int i);

    void setAuxEffectInfo(AuxEffectInfo auxEffectInfo);

    default void setClock(Clock clock) {
    }

    void setListener(Listener listener);

    default void setOffloadDelayPadding(int i, int i2) {
    }

    default void setOffloadMode(int i) {
    }

    default void setOutputStreamOffsetUs(long j) {
    }

    void setPlaybackParameters(PlaybackParameters playbackParameters);

    default void setPlayerId(PlayerId playerId) {
    }

    default void setPreferredDevice(AudioDeviceInfo audioDeviceInfo) {
    }

    void setSkipSilenceEnabled(boolean z);

    default void setVirtualDeviceId(int i) {
    }

    void setVolume(float f);

    boolean supportsFormat(Format format);

    public static final class AudioSinkConfig {
        public final Format format;
        public final MediaSource.MediaPeriodId mediaPeriodId;
        public final ImmutableIntArray outputChannelMapping;

        @Deprecated
        public final int preferredBufferSizeOverride;
        public final Timeline timeline;

        private AudioSinkConfig(Builder builder) {
            this.format = builder.format;
            this.preferredBufferSizeOverride = builder.preferredBufferSizeOverride;
            this.outputChannelMapping = builder.outputChannelMapping;
            this.timeline = builder.timeline;
            this.mediaPeriodId = builder.mediaPeriodId;
        }

        public Builder buildUpon() {
            return new Builder();
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof AudioSinkConfig)) {
                return false;
            }
            AudioSinkConfig audioSinkConfig = (AudioSinkConfig) obj;
            return this.preferredBufferSizeOverride == audioSinkConfig.preferredBufferSizeOverride && this.format.equals(audioSinkConfig.format) && Objects.equals(this.outputChannelMapping, audioSinkConfig.outputChannelMapping) && this.timeline.equals(audioSinkConfig.timeline) && Objects.equals(this.mediaPeriodId, audioSinkConfig.mediaPeriodId);
        }

        public int hashCode() {
            int iHashCode = ((this.format.hashCode() * 31) + this.preferredBufferSizeOverride) * 31;
            ImmutableIntArray immutableIntArray = this.outputChannelMapping;
            int iHashCode2 = (((iHashCode + (immutableIntArray == null ? 0 : immutableIntArray.hashCode())) * 31) + this.timeline.hashCode()) * 31;
            MediaSource.MediaPeriodId mediaPeriodId = this.mediaPeriodId;
            return iHashCode2 + (mediaPeriodId != null ? mediaPeriodId.hashCode() : 0);
        }

        public static final class Builder {
            private final Format format;
            private MediaSource.MediaPeriodId mediaPeriodId;
            private ImmutableIntArray outputChannelMapping;
            private int preferredBufferSizeOverride;
            private Timeline timeline;

            public Builder(Format format) {
                this.format = format;
                this.preferredBufferSizeOverride = 0;
                this.outputChannelMapping = null;
                this.timeline = Timeline.EMPTY;
                this.mediaPeriodId = null;
            }

            private Builder(AudioSinkConfig audioSinkConfig) {
                this.format = audioSinkConfig.format;
                this.preferredBufferSizeOverride = audioSinkConfig.preferredBufferSizeOverride;
                this.outputChannelMapping = audioSinkConfig.outputChannelMapping;
                this.timeline = audioSinkConfig.timeline;
                this.mediaPeriodId = audioSinkConfig.mediaPeriodId;
            }

            @Deprecated
            public Builder setPreferredBufferSizeOverride(int i) {
                this.preferredBufferSizeOverride = i;
                return this;
            }

            public Builder setOutputChannelMapping(ImmutableIntArray immutableIntArray) {
                this.outputChannelMapping = immutableIntArray;
                return this;
            }

            public Builder setTimeline(Timeline timeline) {
                this.timeline = timeline;
                return this;
            }

            public Builder setMediaPeriodId(MediaSource.MediaPeriodId mediaPeriodId) {
                this.mediaPeriodId = mediaPeriodId;
                return this;
            }

            public AudioSinkConfig build() {
                MediaSource.MediaPeriodId mediaPeriodId;
                if (!this.timeline.isEmpty() && (mediaPeriodId = this.mediaPeriodId) != null) {
                    Preconditions.checkArgument(this.timeline.getIndexOfPeriod(mediaPeriodId.periodUid) != -1);
                }
                return new AudioSinkConfig(this);
            }
        }
    }

    public static final class AudioTrackConfig {
        public final int bufferSize;
        public final int channelConfig;
        public final int encoding;
        public final boolean offload;
        public final int sampleRate;
        public final boolean tunneling;

        public AudioTrackConfig(int i, int i2, int i3, boolean z, boolean z2, int i4) {
            this.encoding = i;
            this.sampleRate = i2;
            this.channelConfig = i3;
            this.tunneling = z;
            this.offload = z2;
            this.bufferSize = i4;
        }
    }

    public static final class ConfigurationException extends Exception {
        public final Format format;

        public ConfigurationException(Throwable th, Format format) {
            super(th);
            this.format = format;
        }

        public ConfigurationException(String str, Format format) {
            super(str);
            this.format = format;
        }
    }

    public static final class InitializationException extends Exception {
        public final int audioTrackState;
        public final Format format;
        public final boolean isRecoverable;

        public InitializationException(String str, int i, Format format, boolean z, Throwable th) {
            super(str, th);
            this.audioTrackState = i;
            this.isRecoverable = z;
            this.format = format;
        }

        public InitializationException(int i, int i2, int i3, int i4, int i5, Format format, boolean z, Exception exc) {
            StringBuilder sb = new StringBuilder("AudioTrack init failed ");
            sb.append(i);
            sb.append(" Config(");
            sb.append(i2);
            sb.append(", ");
            sb.append(i3);
            sb.append(", ");
            sb.append(i4);
            sb.append(", ");
            sb.append(i5);
            sb.append(") ");
            sb.append(format);
            sb.append(z ? " (recoverable)" : "");
            this(sb.toString(), i, format, z, exc);
        }
    }

    public static final class WriteException extends Exception {
        public final int errorCode;
        public final Format format;
        public final boolean isRecoverable;

        public WriteException(int i, Format format, boolean z) {
            super("AudioTrack write failed: " + i);
            this.isRecoverable = z;
            this.errorCode = i;
            this.format = format;
        }
    }

    public static final class UnexpectedDiscontinuityException extends Exception {
        public final long actualPresentationTimeUs;
        public final long expectedPresentationTimeUs;

        public UnexpectedDiscontinuityException(long j, long j2) {
            super("Unexpected audio track timestamp discontinuity: expected " + j2 + ", got " + j);
            this.actualPresentationTimeUs = j;
            this.expectedPresentationTimeUs = j2;
        }
    }

    default AudioOffloadSupport getFormatOffloadSupport(Format format) {
        return AudioOffloadSupport.DEFAULT_UNSUPPORTED;
    }

    @Deprecated
    default void configure(Format format, int i, int[] iArr) throws ConfigurationException {
        configure(new AudioSinkConfig.Builder(format).setPreferredBufferSizeOverride(i).setOutputChannelMapping(iArr == null ? null : ImmutableIntArray.copyOf(iArr)).build());
    }

    default void configure(AudioSinkConfig audioSinkConfig) throws ConfigurationException {
        configure(audioSinkConfig.format, audioSinkConfig.preferredBufferSizeOverride, audioSinkConfig.outputChannelMapping == null ? null : audioSinkConfig.outputChannelMapping.toArray());
    }

    default void setAudioOutputProvider(AudioOutputProvider audioOutputProvider) {
        throw new UnsupportedOperationException("AudioSink doesn't support setAudioOutputProvider");
    }
}
