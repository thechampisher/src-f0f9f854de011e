package androidx.media3.exoplayer.source;

import androidx.core.os.EnvironmentCompat;
import androidx.media3.common.AdPlaybackState;
import androidx.media3.common.MediaItem;
import androidx.media3.common.Timeline;
import androidx.media3.common.util.Util;
import androidx.media3.exoplayer.upstream.Allocator;
import com.google.common.base.Preconditions;
import java.io.IOException;
import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.ArrayList;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes6.dex */
public final class ClippingMediaSource extends WrappingMediaSource {
    private IllegalClippingException clippingError;
    private ClippingTimeline clippingTimeline;
    private MediaItem.ClippingConfiguration config;
    private final boolean enableClippingInMediaPeriod;
    private final ArrayList<ClippingMediaPeriod> mediaPeriods;
    private long periodEndUs;
    private long periodStartUs;
    private final Timeline.Window window;

    public static final class Builder {
        private boolean buildCalled;
        private MediaItem.ClippingConfiguration.Builder config = new MediaItem.ClippingConfiguration.Builder();
        private boolean enableClippingInMediaPeriod;
        private final MediaSource mediaSource;

        public Builder(MediaSource mediaSource) {
            this.mediaSource = (MediaSource) Preconditions.checkNotNull(mediaSource);
        }

        public Builder setClippingConfiguration(MediaItem.ClippingConfiguration clippingConfiguration) {
            Preconditions.checkState(!this.buildCalled);
            this.config = clippingConfiguration.buildUpon();
            return this;
        }

        public Builder setStartPositionMs(long j) {
            return setStartPositionUs(Util.msToUs(j));
        }

        public Builder setStartPositionUs(long j) {
            Preconditions.checkState(!this.buildCalled);
            this.config.setStartPositionUs(j);
            return this;
        }

        public Builder setEndPositionMs(long j) {
            return setEndPositionUs(Util.msToUs(j));
        }

        public Builder setEndPositionUs(long j) {
            Preconditions.checkState(!this.buildCalled);
            this.config.setEndPositionUs(j);
            return this;
        }

        public Builder setEnableInitialDiscontinuity(boolean z) {
            Preconditions.checkState(!this.buildCalled);
            this.config.setStartsAtKeyFrame(!z);
            return this;
        }

        public Builder setAllowDynamicClippingUpdates(boolean z) {
            Preconditions.checkState(!this.buildCalled);
            this.config.setRelativeToLiveWindow(z);
            return this;
        }

        public Builder setRelativeToDefaultPosition(boolean z) {
            Preconditions.checkState(!this.buildCalled);
            this.config.setRelativeToDefaultPosition(z);
            return this;
        }

        public Builder setAllowUnseekableMedia(boolean z) {
            Preconditions.checkState(!this.buildCalled);
            this.config.setAllowUnseekableMedia(z);
            return this;
        }

        public Builder setEnableClippingInMediaPeriod(boolean z) {
            Preconditions.checkState(!this.buildCalled);
            this.enableClippingInMediaPeriod = z;
            return this;
        }

        public ClippingMediaSource build() {
            this.buildCalled = true;
            return new ClippingMediaSource(this);
        }
    }

    public static final class IllegalClippingException extends IOException {
        public static final int REASON_INVALID_PERIOD_COUNT = 0;
        public static final int REASON_NOT_SEEKABLE_TO_START = 1;
        public static final int REASON_START_EXCEEDS_END = 2;
        public final int reason;

        @Target({ElementType.TYPE_USE})
        @Documented
        @Retention(RetentionPolicy.SOURCE)
        public @interface Reason {
        }

        public IllegalClippingException(int i) {
            this(i, -9223372036854775807L, -9223372036854775807L);
        }

        public IllegalClippingException(int i, long j, long j2) {
            super("Illegal clipping: " + getReasonDescription(i, j, j2));
            this.reason = i;
        }

        private static String getReasonDescription(int i, long j, long j2) {
            if (i == 0) {
                return "invalid period count";
            }
            if (i == 1) {
                return "not seekable to start";
            }
            if (i == 2) {
                Preconditions.checkState((j == -9223372036854775807L || j2 == -9223372036854775807L) ? false : true);
                return "start exceeds end. Start time: " + j + ", End time: " + j2;
            }
            return EnvironmentCompat.MEDIA_UNKNOWN;
        }
    }

    @Deprecated
    public ClippingMediaSource(MediaSource mediaSource, long j, long j2) {
        this(new Builder(mediaSource).setStartPositionUs(j).setEndPositionUs(j2));
    }

    @Deprecated
    public ClippingMediaSource(MediaSource mediaSource, long j) {
        this(new Builder(mediaSource).setEndPositionUs(j).setRelativeToDefaultPosition(true));
    }

    @Deprecated
    public ClippingMediaSource(MediaSource mediaSource, long j, long j2, boolean z, boolean z2, boolean z3) {
        this(new Builder(mediaSource).setStartPositionUs(j).setEndPositionUs(j2).setEnableInitialDiscontinuity(z).setAllowDynamicClippingUpdates(z2).setRelativeToDefaultPosition(z3));
    }

    private ClippingMediaSource(Builder builder) {
        super(builder.mediaSource);
        this.config = builder.config.build();
        this.enableClippingInMediaPeriod = builder.enableClippingInMediaPeriod;
        this.mediaPeriods = new ArrayList<>();
        this.window = new Timeline.Window();
    }

    @Override // androidx.media3.exoplayer.source.WrappingMediaSource, androidx.media3.exoplayer.source.MediaSource
    public boolean canUpdateMediaItem(MediaItem mediaItem) {
        if (this.mediaSource.canUpdateMediaItem(mediaItem)) {
            return this.enableClippingInMediaPeriod || getMediaItem().clippingConfiguration.equals(mediaItem.clippingConfiguration);
        }
        return false;
    }

    @Override // androidx.media3.exoplayer.source.WrappingMediaSource, androidx.media3.exoplayer.source.MediaSource
    public void updateMediaItem(MediaItem mediaItem) {
        ClippingTimeline clippingTimeline;
        if (this.enableClippingInMediaPeriod) {
            MediaItem.ClippingConfiguration clippingConfiguration = this.config;
            this.config = mediaItem.clippingConfiguration;
            if (this.clippingTimeline != null && shouldKeepWindowFixed()) {
                updatePeriodClippingToNewConfig(clippingConfiguration);
            }
        }
        ClippingTimeline clippingTimeline2 = this.clippingTimeline;
        super.updateMediaItem(mediaItem);
        if (this.enableClippingInMediaPeriod && (clippingTimeline = this.clippingTimeline) != null && clippingTimeline == clippingTimeline2) {
            refreshClippedTimeline(clippingTimeline.timeline);
        }
    }

    @Override // androidx.media3.exoplayer.source.CompositeMediaSource, androidx.media3.exoplayer.source.MediaSource
    public void maybeThrowSourceInfoRefreshError() throws IOException {
        IllegalClippingException illegalClippingException = this.clippingError;
        if (illegalClippingException != null) {
            throw illegalClippingException;
        }
        super.maybeThrowSourceInfoRefreshError();
    }

    @Override // androidx.media3.exoplayer.source.WrappingMediaSource, androidx.media3.exoplayer.source.MediaSource
    public MediaPeriod createPeriod(MediaSource.MediaPeriodId mediaPeriodId, Allocator allocator, long j) {
        ClippingMediaPeriod clippingMediaPeriod = new ClippingMediaPeriod(this.mediaSource.createPeriod(mediaPeriodId, allocator, j), !this.config.startsAtKeyFrame, this.periodStartUs, this.periodEndUs, this.enableClippingInMediaPeriod);
        this.mediaPeriods.add(clippingMediaPeriod);
        return clippingMediaPeriod;
    }

    @Override // androidx.media3.exoplayer.source.WrappingMediaSource, androidx.media3.exoplayer.source.MediaSource
    public void releasePeriod(MediaPeriod mediaPeriod) {
        Preconditions.checkState(this.mediaPeriods.remove(mediaPeriod));
        this.mediaSource.releasePeriod(((ClippingMediaPeriod) mediaPeriod).mediaPeriod);
        if (!this.mediaPeriods.isEmpty() || this.config.relativeToLiveWindow) {
            return;
        }
        refreshClippedTimeline(((ClippingTimeline) Preconditions.checkNotNull(this.clippingTimeline)).timeline);
    }

    @Override // androidx.media3.exoplayer.source.CompositeMediaSource, androidx.media3.exoplayer.source.BaseMediaSource
    protected void releaseSourceInternal() {
        super.releaseSourceInternal();
        this.clippingError = null;
        this.clippingTimeline = null;
    }

    @Override // androidx.media3.exoplayer.source.WrappingMediaSource
    protected void onChildSourceInfoRefreshed(Timeline timeline) {
        if (this.clippingError != null) {
            return;
        }
        refreshClippedTimeline(timeline);
    }

    private void refreshClippedTimeline(Timeline timeline) {
        long j;
        timeline.getWindow(0, this.window);
        long positionInFirstPeriodUs = this.window.getPositionInFirstPeriodUs();
        long j2 = Long.MIN_VALUE;
        if (!shouldKeepWindowFixed()) {
            j = this.config.startPositionUs;
            long j3 = this.config.endPositionUs;
            if (this.config.relativeToDefaultPosition) {
                long defaultPositionUs = this.window.getDefaultPositionUs();
                j += defaultPositionUs;
                if (j3 != Long.MIN_VALUE) {
                    j3 += defaultPositionUs;
                }
            }
            this.periodStartUs = positionInFirstPeriodUs + j;
            this.periodEndUs = this.config.endPositionUs != Long.MIN_VALUE ? positionInFirstPeriodUs + j3 : Long.MIN_VALUE;
            int size = this.mediaPeriods.size();
            for (int i = 0; i < size; i++) {
                this.mediaPeriods.get(i).updateClipping(this.periodStartUs, this.periodEndUs);
            }
            j2 = j3;
        } else {
            j = this.periodStartUs - positionInFirstPeriodUs;
            long j4 = this.periodEndUs;
            if (j4 != Long.MIN_VALUE) {
                j2 = j4 - positionInFirstPeriodUs;
            }
        }
        try {
            ClippingTimeline clippingTimeline = new ClippingTimeline(timeline, j, j2, this.config.allowUnseekableMedia);
            this.clippingTimeline = clippingTimeline;
            refreshSourceInfo(clippingTimeline);
        } catch (IllegalClippingException e) {
            this.clippingError = e;
            for (int i2 = 0; i2 < this.mediaPeriods.size(); i2++) {
                this.mediaPeriods.get(i2).setClippingError(this.clippingError);
            }
        }
    }

    @RequiresNonNull({"clippingTimeline"})
    private void updatePeriodClippingToNewConfig(MediaItem.ClippingConfiguration clippingConfiguration) {
        long defaultPositionUs = this.clippingTimeline.timeline.getWindow(0, this.window).getDefaultPositionUs();
        long j = clippingConfiguration.relativeToDefaultPosition ? -defaultPositionUs : 0L;
        if (!this.config.relativeToDefaultPosition) {
            defaultPositionUs = 0;
        }
        this.periodStartUs += ((j + defaultPositionUs) + this.config.startPositionUs) - clippingConfiguration.startPositionUs;
        this.periodEndUs = this.config.endPositionUs != Long.MIN_VALUE ? (this.periodStartUs + this.config.endPositionUs) - this.config.startPositionUs : Long.MIN_VALUE;
        int size = this.mediaPeriods.size();
        for (int i = 0; i < size; i++) {
            this.mediaPeriods.get(i).updateClipping(this.periodStartUs, this.periodEndUs);
        }
    }

    @EnsuresNonNullIf(expression = {"clippingTimeline"}, result = true)
    private boolean shouldKeepWindowFixed() {
        return (this.mediaPeriods.isEmpty() || this.clippingTimeline == null || this.config.relativeToLiveWindow) ? false : true;
    }

    private static final class ClippingTimeline extends ForwardingTimeline {
        private final long durationUs;
        private final long endUs;
        private final boolean isDynamic;
        private final long startUs;

        public ClippingTimeline(Timeline timeline, long j, long j2, boolean z) throws IllegalClippingException {
            super(timeline);
            if (j2 != Long.MIN_VALUE && j2 < j) {
                throw new IllegalClippingException(2, j, j2);
            }
            boolean z2 = false;
            if (timeline.getPeriodCount() != 1) {
                throw new IllegalClippingException(0);
            }
            Timeline.Window window = timeline.getWindow(0, new Timeline.Window());
            long jMax = Math.max(0L, j);
            if (!z && !window.isPlaceholder && jMax != 0 && !window.isSeekable) {
                throw new IllegalClippingException(1);
            }
            long jMax2 = j2 == Long.MIN_VALUE ? window.durationUs : Math.max(0L, j2);
            if (window.durationUs != -9223372036854775807L) {
                jMax2 = jMax2 > window.durationUs ? window.durationUs : jMax2;
                if (jMax > jMax2) {
                    jMax = jMax2;
                }
            }
            this.startUs = jMax;
            this.endUs = jMax2;
            this.durationUs = jMax2 == -9223372036854775807L ? -9223372036854775807L : jMax2 - jMax;
            if (window.isDynamic && (jMax2 == -9223372036854775807L || (window.durationUs != -9223372036854775807L && jMax2 == window.durationUs))) {
                z2 = true;
            }
            this.isDynamic = z2;
        }

        @Override // androidx.media3.exoplayer.source.ForwardingTimeline, androidx.media3.common.Timeline
        public Timeline.Window getWindow(int i, Timeline.Window window, long j) {
            this.timeline.getWindow(0, window, 0L);
            window.positionInFirstPeriodUs += this.startUs;
            window.durationUs = this.durationUs;
            window.isDynamic = this.isDynamic;
            if (window.defaultPositionUs != -9223372036854775807L) {
                window.defaultPositionUs = Math.max(window.defaultPositionUs, this.startUs);
                long j2 = this.endUs;
                long jMin = window.defaultPositionUs;
                if (j2 != -9223372036854775807L) {
                    jMin = Math.min(jMin, this.endUs);
                }
                window.defaultPositionUs = jMin;
                window.defaultPositionUs -= this.startUs;
            }
            long jUsToMs = Util.usToMs(this.startUs);
            if (window.presentationStartTimeMs != -9223372036854775807L) {
                window.presentationStartTimeMs += jUsToMs;
            }
            if (window.windowStartTimeMs != -9223372036854775807L) {
                window.windowStartTimeMs += jUsToMs;
            }
            return window;
        }

        @Override // androidx.media3.exoplayer.source.ForwardingTimeline, androidx.media3.common.Timeline
        public Timeline.Period getPeriod(int i, Timeline.Period period, boolean z) {
            this.timeline.getPeriod(0, period, z);
            long positionInWindowUs = period.getPositionInWindowUs() - this.startUs;
            long j = this.durationUs;
            return period.set(period.id, period.uid, 0, j != -9223372036854775807L ? j - positionInWindowUs : -9223372036854775807L, positionInWindowUs, AdPlaybackState.NONE, period.isPlaceholder);
        }
    }
}
