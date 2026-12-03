package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: YouTubeLibraryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u000e\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\r\b\u0087\b\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0007HÆ\u0003J\t\u0010#\u001a\u00020\u0007HÆ\u0003J\t\u0010$\u001a\u00020\nHÆ\u0003JE\u0010%\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\b\b\u0002\u0010\t\u001a\u00020\nHÆ\u0001J\u0013\u0010&\u001a\u00020\u001d2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020\u0019HÖ\u0001J\t\u0010)\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0016\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u000eR\u0011\u0010\u0018\u001a\u00020\u00198F¢\u0006\u0006\u001a\u0004\b\u001a\u0010\u001bR\u0011\u0010\u001c\u001a\u00020\u001d8F¢\u0006\u0006\u001a\u0004\b\u001c\u0010\u001e¨\u0006*"}, d2 = {"Lcom/gunes/tv/YouTubeHistoryEntry;", "", "videoId", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channelName", "lastPositionSec", "", "durationSec", "updatedAt", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)V", "getVideoId", "()Ljava/lang/String;", "getTitle", "getChannelName", "getLastPositionSec", "()F", "getDurationSec", "getUpdatedAt", "()J", "thumbnailUrl", "getThumbnailUrl", "progressPercent", "", "getProgressPercent", "()I", "isInProgress", "", "()Z", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class YouTubeHistoryEntry {
    public static final int $stable = 0;
    private final String channelName;
    private final float durationSec;
    private final float lastPositionSec;
    private final String title;
    private final long updatedAt;
    private final String videoId;

    public static /* synthetic */ YouTubeHistoryEntry copy$default(YouTubeHistoryEntry youTubeHistoryEntry, String str, String str2, String str3, float f, float f2, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            str = youTubeHistoryEntry.videoId;
        }
        if ((i & 2) != 0) {
            str2 = youTubeHistoryEntry.title;
        }
        if ((i & 4) != 0) {
            str3 = youTubeHistoryEntry.channelName;
        }
        if ((i & 8) != 0) {
            f = youTubeHistoryEntry.lastPositionSec;
        }
        if ((i & 16) != 0) {
            f2 = youTubeHistoryEntry.durationSec;
        }
        if ((i & 32) != 0) {
            j = youTubeHistoryEntry.updatedAt;
        }
        long j2 = j;
        float f3 = f2;
        String str4 = str3;
        return youTubeHistoryEntry.copy(str, str2, str4, f, f3, j2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getVideoId() {
        return this.videoId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getChannelName() {
        return this.channelName;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final float getLastPositionSec() {
        return this.lastPositionSec;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final float getDurationSec() {
        return this.durationSec;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    public final YouTubeHistoryEntry copy(String videoId, String title, String channelName, float lastPositionSec, float durationSec, long updatedAt) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        return new YouTubeHistoryEntry(videoId, title, channelName, lastPositionSec, durationSec, updatedAt);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof YouTubeHistoryEntry)) {
            return false;
        }
        YouTubeHistoryEntry youTubeHistoryEntry = (YouTubeHistoryEntry) other;
        return Intrinsics.areEqual(this.videoId, youTubeHistoryEntry.videoId) && Intrinsics.areEqual(this.title, youTubeHistoryEntry.title) && Intrinsics.areEqual(this.channelName, youTubeHistoryEntry.channelName) && Float.compare(this.lastPositionSec, youTubeHistoryEntry.lastPositionSec) == 0 && Float.compare(this.durationSec, youTubeHistoryEntry.durationSec) == 0 && this.updatedAt == youTubeHistoryEntry.updatedAt;
    }

    public int hashCode() {
        return (((((((((this.videoId.hashCode() * 31) + this.title.hashCode()) * 31) + this.channelName.hashCode()) * 31) + Float.hashCode(this.lastPositionSec)) * 31) + Float.hashCode(this.durationSec)) * 31) + Long.hashCode(this.updatedAt);
    }

    public String toString() {
        return "YouTubeHistoryEntry(videoId=" + this.videoId + ", title=" + this.title + ", channelName=" + this.channelName + ", lastPositionSec=" + this.lastPositionSec + ", durationSec=" + this.durationSec + ", updatedAt=" + this.updatedAt + ")";
    }

    public YouTubeHistoryEntry(String videoId, String title, String channelName, float f, float f2, long j) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        this.videoId = videoId;
        this.title = title;
        this.channelName = channelName;
        this.lastPositionSec = f;
        this.durationSec = f2;
        this.updatedAt = j;
    }

    public final String getVideoId() {
        return this.videoId;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getChannelName() {
        return this.channelName;
    }

    public final float getLastPositionSec() {
        return this.lastPositionSec;
    }

    public final float getDurationSec() {
        return this.durationSec;
    }

    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    public final String getThumbnailUrl() {
        return "https://i.ytimg.com/vi/" + this.videoId + "/mqdefault.jpg";
    }

    public final int getProgressPercent() {
        float f = this.durationSec;
        if (f > 1.0f) {
            return RangesKt.coerceIn((int) ((this.lastPositionSec / f) * 100.0f), 0, 100);
        }
        return 0;
    }

    public final boolean isInProgress() {
        float f = this.lastPositionSec;
        if (f < 5.0f) {
            return false;
        }
        float f2 = this.durationSec;
        return f2 <= 0.0f || f2 - f > 20.0f;
    }
}
