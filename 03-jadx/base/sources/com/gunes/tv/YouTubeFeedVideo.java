package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: YouTubeLibraryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0016\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\tHÆ\u0003JE\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020#HÖ\u0001J\t\u0010$\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0014\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u0015\u0010\rR\u0011\u0010\u0016\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u0017\u0010\r¨\u0006%"}, d2 = {"Lcom/gunes/tv/YouTubeFeedVideo;", "", "videoId", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channelName", "channelId", "publishedAt", "publishedEpochMs", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V", "getVideoId", "()Ljava/lang/String;", "getTitle", "getChannelName", "getChannelId", "getPublishedAt", "getPublishedEpochMs", "()J", "thumbnailUrl", "getThumbnailUrl", "relativeTimeLabel", "getRelativeTimeLabel", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class YouTubeFeedVideo {
    public static final int $stable = 0;
    private final String channelId;
    private final String channelName;
    private final String publishedAt;
    private final long publishedEpochMs;
    private final String title;
    private final String videoId;

    public static /* synthetic */ YouTubeFeedVideo copy$default(YouTubeFeedVideo youTubeFeedVideo, String str, String str2, String str3, String str4, String str5, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            str = youTubeFeedVideo.videoId;
        }
        if ((i & 2) != 0) {
            str2 = youTubeFeedVideo.title;
        }
        if ((i & 4) != 0) {
            str3 = youTubeFeedVideo.channelName;
        }
        if ((i & 8) != 0) {
            str4 = youTubeFeedVideo.channelId;
        }
        if ((i & 16) != 0) {
            str5 = youTubeFeedVideo.publishedAt;
        }
        if ((i & 32) != 0) {
            j = youTubeFeedVideo.publishedEpochMs;
        }
        long j2 = j;
        String str6 = str5;
        String str7 = str3;
        return youTubeFeedVideo.copy(str, str2, str7, str4, str6, j2);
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
    public final String getChannelId() {
        return this.channelId;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getPublishedAt() {
        return this.publishedAt;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final long getPublishedEpochMs() {
        return this.publishedEpochMs;
    }

    public final YouTubeFeedVideo copy(String videoId, String title, String channelName, String channelId, String publishedAt, long publishedEpochMs) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(publishedAt, "publishedAt");
        return new YouTubeFeedVideo(videoId, title, channelName, channelId, publishedAt, publishedEpochMs);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof YouTubeFeedVideo)) {
            return false;
        }
        YouTubeFeedVideo youTubeFeedVideo = (YouTubeFeedVideo) other;
        return Intrinsics.areEqual(this.videoId, youTubeFeedVideo.videoId) && Intrinsics.areEqual(this.title, youTubeFeedVideo.title) && Intrinsics.areEqual(this.channelName, youTubeFeedVideo.channelName) && Intrinsics.areEqual(this.channelId, youTubeFeedVideo.channelId) && Intrinsics.areEqual(this.publishedAt, youTubeFeedVideo.publishedAt) && this.publishedEpochMs == youTubeFeedVideo.publishedEpochMs;
    }

    public int hashCode() {
        return (((((((((this.videoId.hashCode() * 31) + this.title.hashCode()) * 31) + this.channelName.hashCode()) * 31) + this.channelId.hashCode()) * 31) + this.publishedAt.hashCode()) * 31) + Long.hashCode(this.publishedEpochMs);
    }

    public String toString() {
        return "YouTubeFeedVideo(videoId=" + this.videoId + ", title=" + this.title + ", channelName=" + this.channelName + ", channelId=" + this.channelId + ", publishedAt=" + this.publishedAt + ", publishedEpochMs=" + this.publishedEpochMs + ")";
    }

    public YouTubeFeedVideo(String videoId, String title, String channelName, String channelId, String publishedAt, long j) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(publishedAt, "publishedAt");
        this.videoId = videoId;
        this.title = title;
        this.channelName = channelName;
        this.channelId = channelId;
        this.publishedAt = publishedAt;
        this.publishedEpochMs = j;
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

    public final String getChannelId() {
        return this.channelId;
    }

    public final String getPublishedAt() {
        return this.publishedAt;
    }

    public /* synthetic */ YouTubeFeedVideo(String str, String str2, String str3, String str4, String str5, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, str5, (i & 32) != 0 ? YouTubeLibraryManager.INSTANCE.parseIsoTimestampMs(str5) : j);
    }

    public final long getPublishedEpochMs() {
        return this.publishedEpochMs;
    }

    public final String getThumbnailUrl() {
        return "https://i.ytimg.com/vi/" + this.videoId + "/mqdefault.jpg";
    }

    public final String getRelativeTimeLabel() {
        return YouTubeLibraryManager.INSTANCE.formatRelativePublishTime(this.publishedEpochMs);
    }
}
