package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0017\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001BA\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\n\u001a\u00020\u0005¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÆ\u0003J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0013J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0005HÆ\u0003JN\u0010\u001d\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\n\u001a\u00020\u0005HÆ\u0001¢\u0006\u0002\u0010\u001eJ\u0013\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020\bHÖ\u0001J\t\u0010#\u001a\u00020\u0003HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0016\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0016\u0010\u0006\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u001a\u0010\u0007\u001a\u0004\u0018\u00010\b8\u0006X\u0087\u0004¢\u0006\n\n\u0002\u0010\u0014\u001a\u0004\b\u0012\u0010\u0013R\u0018\u0010\t\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000eR\u0016\u0010\n\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0010¨\u0006$"}, d2 = {"Lcom/gunes/tv/PlaybackState;", "", "streamId", "", "lastPositionMs", "", "durationMs", "episodeNumber", "", "episodeTitle", "lastUpdated", "<init>", "(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)V", "getStreamId", "()Ljava/lang/String;", "getLastPositionMs", "()J", "getDurationMs", "getEpisodeNumber", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getEpisodeTitle", "getLastUpdated", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)Lcom/gunes/tv/PlaybackState;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class PlaybackState {
    public static final int $stable = 0;
    private final long durationMs;
    private final Integer episodeNumber;
    private final String episodeTitle;
    private final long lastPositionMs;
    private final long lastUpdated;
    private final String streamId;

    public static /* synthetic */ PlaybackState copy$default(PlaybackState playbackState, String str, long j, long j2, Integer num, String str2, long j3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = playbackState.streamId;
        }
        if ((i & 2) != 0) {
            j = playbackState.lastPositionMs;
        }
        if ((i & 4) != 0) {
            j2 = playbackState.durationMs;
        }
        if ((i & 8) != 0) {
            num = playbackState.episodeNumber;
        }
        if ((i & 16) != 0) {
            str2 = playbackState.episodeTitle;
        }
        if ((i & 32) != 0) {
            j3 = playbackState.lastUpdated;
        }
        long j4 = j2;
        return playbackState.copy(str, j, j4, num, str2, j3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getStreamId() {
        return this.streamId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getLastPositionMs() {
        return this.lastPositionMs;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getDurationMs() {
        return this.durationMs;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Integer getEpisodeNumber() {
        return this.episodeNumber;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getEpisodeTitle() {
        return this.episodeTitle;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final long getLastUpdated() {
        return this.lastUpdated;
    }

    public final PlaybackState copy(String streamId, long lastPositionMs, long durationMs, Integer episodeNumber, String episodeTitle, long lastUpdated) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        return new PlaybackState(streamId, lastPositionMs, durationMs, episodeNumber, episodeTitle, lastUpdated);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof PlaybackState)) {
            return false;
        }
        PlaybackState playbackState = (PlaybackState) other;
        return Intrinsics.areEqual(this.streamId, playbackState.streamId) && this.lastPositionMs == playbackState.lastPositionMs && this.durationMs == playbackState.durationMs && Intrinsics.areEqual(this.episodeNumber, playbackState.episodeNumber) && Intrinsics.areEqual(this.episodeTitle, playbackState.episodeTitle) && this.lastUpdated == playbackState.lastUpdated;
    }

    public int hashCode() {
        int iHashCode = ((((this.streamId.hashCode() * 31) + Long.hashCode(this.lastPositionMs)) * 31) + Long.hashCode(this.durationMs)) * 31;
        Integer num = this.episodeNumber;
        int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
        String str = this.episodeTitle;
        return ((iHashCode2 + (str != null ? str.hashCode() : 0)) * 31) + Long.hashCode(this.lastUpdated);
    }

    public String toString() {
        return "PlaybackState(streamId=" + this.streamId + ", lastPositionMs=" + this.lastPositionMs + ", durationMs=" + this.durationMs + ", episodeNumber=" + this.episodeNumber + ", episodeTitle=" + this.episodeTitle + ", lastUpdated=" + this.lastUpdated + ")";
    }

    public PlaybackState(String streamId, long j, long j2, Integer num, String str, long j3) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        this.streamId = streamId;
        this.lastPositionMs = j;
        this.durationMs = j2;
        this.episodeNumber = num;
        this.episodeTitle = str;
        this.lastUpdated = j3;
    }

    public final String getStreamId() {
        return this.streamId;
    }

    public final long getLastPositionMs() {
        return this.lastPositionMs;
    }

    public final long getDurationMs() {
        return this.durationMs;
    }

    public final Integer getEpisodeNumber() {
        return this.episodeNumber;
    }

    public final String getEpisodeTitle() {
        return this.episodeTitle;
    }

    public /* synthetic */ PlaybackState(String str, long j, long j2, Integer num, String str2, long j3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, j, j2, (i & 8) != 0 ? null : num, (i & 16) != 0 ? null : str2, (i & 32) != 0 ? System.currentTimeMillis() : j3);
    }

    public final long getLastUpdated() {
        return this.lastUpdated;
    }
}
