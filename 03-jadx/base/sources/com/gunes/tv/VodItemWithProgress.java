package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HomeFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u001a\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0007HÆ\u0003J\u0010\u0010 \u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\u0016J\u000b\u0010!\u001a\u0004\u0018\u00010\u0005HÆ\u0003JN\u0010\"\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010#J\u0013\u0010$\u001a\u00020%2\b\u0010&\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010'\u001a\u00020\nHÖ\u0001J\t\u0010(\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0013R\u0015\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\n\n\u0002\u0010\u0017\u001a\u0004\b\u0015\u0010\u0016R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0011R\u0011\u0010\u0019\u001a\u00020\n8F¢\u0006\u0006\u001a\u0004\b\u001a\u0010\u001b¨\u0006)"}, d2 = {"Lcom/gunes/tv/VodItemWithProgress;", "", "vodItem", "Lcom/gunes/tv/VodItem;", "playbackStreamId", "", "lastPositionMs", "", "durationMs", "episodeNumber", "", "episodeTitle", "<init>", "(Lcom/gunes/tv/VodItem;Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;)V", "getVodItem", "()Lcom/gunes/tv/VodItem;", "getPlaybackStreamId", "()Ljava/lang/String;", "getLastPositionMs", "()J", "getDurationMs", "getEpisodeNumber", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getEpisodeTitle", "progressPercentage", "getProgressPercentage", "()I", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Lcom/gunes/tv/VodItem;Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;)Lcom/gunes/tv/VodItemWithProgress;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class VodItemWithProgress {
    public static final int $stable = 0;
    private final long durationMs;
    private final Integer episodeNumber;
    private final String episodeTitle;
    private final long lastPositionMs;
    private final String playbackStreamId;
    private final VodItem vodItem;

    public static /* synthetic */ VodItemWithProgress copy$default(VodItemWithProgress vodItemWithProgress, VodItem vodItem, String str, long j, long j2, Integer num, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            vodItem = vodItemWithProgress.vodItem;
        }
        if ((i & 2) != 0) {
            str = vodItemWithProgress.playbackStreamId;
        }
        if ((i & 4) != 0) {
            j = vodItemWithProgress.lastPositionMs;
        }
        if ((i & 8) != 0) {
            j2 = vodItemWithProgress.durationMs;
        }
        if ((i & 16) != 0) {
            num = vodItemWithProgress.episodeNumber;
        }
        if ((i & 32) != 0) {
            str2 = vodItemWithProgress.episodeTitle;
        }
        long j3 = j2;
        long j4 = j;
        return vodItemWithProgress.copy(vodItem, str, j4, j3, num, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final VodItem getVodItem() {
        return this.vodItem;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getPlaybackStreamId() {
        return this.playbackStreamId;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getLastPositionMs() {
        return this.lastPositionMs;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final long getDurationMs() {
        return this.durationMs;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final Integer getEpisodeNumber() {
        return this.episodeNumber;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getEpisodeTitle() {
        return this.episodeTitle;
    }

    public final VodItemWithProgress copy(VodItem vodItem, String playbackStreamId, long lastPositionMs, long durationMs, Integer episodeNumber, String episodeTitle) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        Intrinsics.checkNotNullParameter(playbackStreamId, "playbackStreamId");
        return new VodItemWithProgress(vodItem, playbackStreamId, lastPositionMs, durationMs, episodeNumber, episodeTitle);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof VodItemWithProgress)) {
            return false;
        }
        VodItemWithProgress vodItemWithProgress = (VodItemWithProgress) other;
        return Intrinsics.areEqual(this.vodItem, vodItemWithProgress.vodItem) && Intrinsics.areEqual(this.playbackStreamId, vodItemWithProgress.playbackStreamId) && this.lastPositionMs == vodItemWithProgress.lastPositionMs && this.durationMs == vodItemWithProgress.durationMs && Intrinsics.areEqual(this.episodeNumber, vodItemWithProgress.episodeNumber) && Intrinsics.areEqual(this.episodeTitle, vodItemWithProgress.episodeTitle);
    }

    public int hashCode() {
        int iHashCode = ((((((this.vodItem.hashCode() * 31) + this.playbackStreamId.hashCode()) * 31) + Long.hashCode(this.lastPositionMs)) * 31) + Long.hashCode(this.durationMs)) * 31;
        Integer num = this.episodeNumber;
        int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
        String str = this.episodeTitle;
        return iHashCode2 + (str != null ? str.hashCode() : 0);
    }

    public String toString() {
        return "VodItemWithProgress(vodItem=" + this.vodItem + ", playbackStreamId=" + this.playbackStreamId + ", lastPositionMs=" + this.lastPositionMs + ", durationMs=" + this.durationMs + ", episodeNumber=" + this.episodeNumber + ", episodeTitle=" + this.episodeTitle + ")";
    }

    public VodItemWithProgress(VodItem vodItem, String playbackStreamId, long j, long j2, Integer num, String str) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        Intrinsics.checkNotNullParameter(playbackStreamId, "playbackStreamId");
        this.vodItem = vodItem;
        this.playbackStreamId = playbackStreamId;
        this.lastPositionMs = j;
        this.durationMs = j2;
        this.episodeNumber = num;
        this.episodeTitle = str;
    }

    public /* synthetic */ VodItemWithProgress(VodItem vodItem, String str, long j, long j2, Integer num, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(vodItem, str, j, j2, (i & 16) != 0 ? null : num, (i & 32) != 0 ? null : str2);
    }

    public final VodItem getVodItem() {
        return this.vodItem;
    }

    public final String getPlaybackStreamId() {
        return this.playbackStreamId;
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

    public final int getProgressPercentage() {
        Integer numComputeVisiblePlaybackProgress = VodProgressLookupKt.computeVisiblePlaybackProgress(this.lastPositionMs, this.durationMs, 0L);
        if (numComputeVisiblePlaybackProgress != null) {
            return numComputeVisiblePlaybackProgress.intValue();
        }
        return 0;
    }
}
