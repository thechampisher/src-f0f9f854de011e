package androidx.media3.cast;

import androidx.core.util.Preconditions;
import androidx.media3.common.TrackGroup;
import androidx.media3.common.TrackSelectionParameters;
import com.google.android.gms.cast.MediaTrack;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.ImmutableSet;
import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
public abstract class CastTrackSelector {
    private static final InvalidationListener INVALIDATION_LISTENER_UNINITIALIZED = new InvalidationListener() { // from class: androidx.media3.cast.CastTrackSelector$$ExternalSyntheticLambda0
        @Override // androidx.media3.cast.CastTrackSelector.InvalidationListener
        public final void onTrackSelectionsInvalidated() {
            CastTrackSelector.lambda$static$0();
        }
    };
    public static final int TRACK_SELECTION_REQUEST_REASON_INVALIDATION = 0;
    public static final int TRACK_SELECTION_REQUEST_REASON_PARAMETER_CHANGE = 2;
    public static final int TRACK_SELECTION_REQUEST_REASON_RECEIVER_UPDATE = 1;
    private InvalidationListener invalidationListener = INVALIDATION_LISTENER_UNINITIALIZED;

    interface InvalidationListener {
        void onTrackSelectionsInvalidated();
    }

    @Target({ElementType.TYPE_USE})
    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface TrackSelectionRequestReason {
    }

    static /* synthetic */ void lambda$static$0() {
    }

    public abstract CastTrackSelectorResult evaluate(CastTrackSelectorRequest castTrackSelectorRequest);

    public static final class CastTrackSelectorRequest {
        public final ImmutableSet<TrackGroup> currentlySelectedTrackGroups;
        public final int mediaItemId;
        public final ImmutableList<MediaTrack> mediaTracks;
        public final ImmutableList<TrackGroup> trackGroupList;
        public final TrackSelectionParameters trackSelectionParameters;
        public final int trackSelectionRequestReason;

        public CastTrackSelectorRequest(int i, TrackSelectionParameters trackSelectionParameters, ImmutableList<TrackGroup> immutableList, ImmutableList<MediaTrack> immutableList2, ImmutableSet<TrackGroup> immutableSet, int i2) {
            this.mediaItemId = i;
            this.trackSelectionParameters = trackSelectionParameters;
            this.trackGroupList = immutableList;
            this.mediaTracks = immutableList2;
            this.currentlySelectedTrackGroups = immutableSet;
            this.trackSelectionRequestReason = i2;
        }

        public CastTrackSelectorResult.Builder buildResultUpon() {
            return new CastTrackSelectorResult.Builder(this);
        }

        public boolean equals(Object obj) {
            if (obj != null && getClass() == obj.getClass()) {
                CastTrackSelectorRequest castTrackSelectorRequest = (CastTrackSelectorRequest) obj;
                if (this.mediaItemId == castTrackSelectorRequest.mediaItemId && this.trackSelectionRequestReason == castTrackSelectorRequest.trackSelectionRequestReason && Objects.equals(this.trackSelectionParameters, castTrackSelectorRequest.trackSelectionParameters) && Objects.equals(this.trackGroupList, castTrackSelectorRequest.trackGroupList) && Objects.equals(this.mediaTracks, castTrackSelectorRequest.mediaTracks) && Objects.equals(this.currentlySelectedTrackGroups, castTrackSelectorRequest.currentlySelectedTrackGroups)) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            return Objects.hash(Integer.valueOf(this.mediaItemId), this.trackSelectionParameters, this.trackGroupList, this.mediaTracks, this.currentlySelectedTrackGroups, Integer.valueOf(this.trackSelectionRequestReason));
        }
    }

    public static final class CastTrackSelectorResult {
        public final ImmutableSet<TrackGroup> selections;
        public final TrackSelectionParameters trackSelectionParameters;

        CastTrackSelectorResult(ImmutableSet<TrackGroup> immutableSet, TrackSelectionParameters trackSelectionParameters) {
            this.selections = immutableSet;
            this.trackSelectionParameters = trackSelectionParameters;
        }

        public static final class Builder {
            private ImmutableSet<TrackGroup> selections;
            private TrackSelectionParameters trackSelectionParameters;

            public Builder() {
                this.selections = null;
                this.trackSelectionParameters = null;
            }

            Builder(CastTrackSelectorRequest castTrackSelectorRequest) {
                this.selections = castTrackSelectorRequest.currentlySelectedTrackGroups;
                this.trackSelectionParameters = castTrackSelectorRequest.trackSelectionParameters;
            }

            public Builder setSelections(ImmutableSet<TrackGroup> immutableSet) {
                this.selections = (ImmutableSet) Preconditions.checkNotNull(immutableSet);
                return this;
            }

            public Builder setTrackSelectionParameters(TrackSelectionParameters trackSelectionParameters) {
                this.trackSelectionParameters = (TrackSelectionParameters) Preconditions.checkNotNull(trackSelectionParameters);
                return this;
            }

            public CastTrackSelectorResult build() {
                return new CastTrackSelectorResult((ImmutableSet) com.google.common.base.Preconditions.checkNotNull(this.selections), (TrackSelectionParameters) com.google.common.base.Preconditions.checkNotNull(this.trackSelectionParameters));
            }
        }
    }

    protected CastTrackSelector() {
    }

    public final void invalidate() {
        this.invalidationListener.onTrackSelectionsInvalidated();
    }

    final void init(InvalidationListener invalidationListener) {
        com.google.common.base.Preconditions.checkState(this.invalidationListener == INVALIDATION_LISTENER_UNINITIALIZED, "CastTrackSelector must not be reused by different RemoteCastPlayers.");
        this.invalidationListener = invalidationListener;
    }
}
