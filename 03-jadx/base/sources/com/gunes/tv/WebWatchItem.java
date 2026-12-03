package com.gunes.tv;

import android.net.Uri;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: WebWatchHistoryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0014\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0014\b\u0087\b\u0018\u00002\u00020\u0001B\u0081\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\u0016\b\u0002\u0010\t\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u0012\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f\u0012\b\b\u0002\u0010\u000e\u001a\u00020\u000f\u0012\b\b\u0002\u0010\u0010\u001a\u00020\u000f\u0012\b\b\u0002\u0010\u0011\u001a\u00020\u000f¢\u0006\u0004\b\u0012\u0010\u0013J\t\u0010,\u001a\u00020\u0003HÆ\u0003J\t\u0010-\u001a\u00020\u0003HÆ\u0003J\t\u0010.\u001a\u00020\u0003HÆ\u0003J\t\u0010/\u001a\u00020\u0003HÆ\u0003J\t\u00100\u001a\u00020\u0003HÆ\u0003J\u000b\u00101\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0017\u00102\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nHÆ\u0003J\u000f\u00103\u001a\b\u0012\u0004\u0012\u00020\r0\fHÆ\u0003J\t\u00104\u001a\u00020\u000fHÆ\u0003J\t\u00105\u001a\u00020\u000fHÆ\u0003J\t\u00106\u001a\u00020\u000fHÆ\u0003J\u008d\u0001\u00107\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\u0016\b\u0002\u0010\t\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n2\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f2\b\b\u0002\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u000f2\b\b\u0002\u0010\u0011\u001a\u00020\u000fHÆ\u0001J\u0013\u00108\u001a\u00020(2\b\u00109\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010:\u001a\u00020$HÖ\u0001J\t\u0010;\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0015R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0015R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0015R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0015R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0015R\u001f\u0010\t\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0011\u0010\u000e\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010 R\u0011\u0010\u0010\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b!\u0010 R\u0011\u0010\u0011\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010 R\u0011\u0010#\u001a\u00020$8F¢\u0006\u0006\u001a\u0004\b%\u0010&R\u0011\u0010'\u001a\u00020(8F¢\u0006\u0006\u001a\u0004\b'\u0010)R\u0013\u0010*\u001a\u0004\u0018\u00010\u00038F¢\u0006\u0006\u001a\u0004\b+\u0010\u0015¨\u0006<"}, d2 = {"Lcom/gunes/tv/WebWatchItem;", "", "id", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "pageUrl", "mediaUrl", "playbackMode", "posterUrl", "extraHeaders", "", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "lastPositionMs", "", "durationMs", "lastWatchedTimestamp", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;JJJ)V", "getId", "()Ljava/lang/String;", "getTitle", "getPageUrl", "getMediaUrl", "getPlaybackMode", "getPosterUrl", "getExtraHeaders", "()Ljava/util/Map;", "getSubtitles", "()Ljava/util/List;", "getLastPositionMs", "()J", "getDurationMs", "getLastWatchedTimestamp", "progressPercentage", "", "getProgressPercentage", "()I", "isWatched", "", "()Z", "hostDomain", "getHostDomain", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class WebWatchItem {
    public static final int $stable = 8;
    private final long durationMs;
    private final Map<String, String> extraHeaders;
    private final String id;
    private final long lastPositionMs;
    private final long lastWatchedTimestamp;
    private final String mediaUrl;
    private final String pageUrl;
    private final String playbackMode;
    private final String posterUrl;
    private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;
    private final String title;

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final long getDurationMs() {
        return this.durationMs;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final long getLastWatchedTimestamp() {
        return this.lastWatchedTimestamp;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getPageUrl() {
        return this.pageUrl;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getMediaUrl() {
        return this.mediaUrl;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getPlaybackMode() {
        return this.playbackMode;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final Map<String, String> component7() {
        return this.extraHeaders;
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> component8() {
        return this.subtitles;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final long getLastPositionMs() {
        return this.lastPositionMs;
    }

    public final WebWatchItem copy(String id, String title, String pageUrl, String mediaUrl, String playbackMode, String posterUrl, Map<String, String> extraHeaders, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, long lastPositionMs, long durationMs, long lastWatchedTimestamp) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(mediaUrl, "mediaUrl");
        Intrinsics.checkNotNullParameter(playbackMode, "playbackMode");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        return new WebWatchItem(id, title, pageUrl, mediaUrl, playbackMode, posterUrl, extraHeaders, subtitles, lastPositionMs, durationMs, lastWatchedTimestamp);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof WebWatchItem)) {
            return false;
        }
        WebWatchItem webWatchItem = (WebWatchItem) other;
        return Intrinsics.areEqual(this.id, webWatchItem.id) && Intrinsics.areEqual(this.title, webWatchItem.title) && Intrinsics.areEqual(this.pageUrl, webWatchItem.pageUrl) && Intrinsics.areEqual(this.mediaUrl, webWatchItem.mediaUrl) && Intrinsics.areEqual(this.playbackMode, webWatchItem.playbackMode) && Intrinsics.areEqual(this.posterUrl, webWatchItem.posterUrl) && Intrinsics.areEqual(this.extraHeaders, webWatchItem.extraHeaders) && Intrinsics.areEqual(this.subtitles, webWatchItem.subtitles) && this.lastPositionMs == webWatchItem.lastPositionMs && this.durationMs == webWatchItem.durationMs && this.lastWatchedTimestamp == webWatchItem.lastWatchedTimestamp;
    }

    public int hashCode() {
        int iHashCode = ((((((((this.id.hashCode() * 31) + this.title.hashCode()) * 31) + this.pageUrl.hashCode()) * 31) + this.mediaUrl.hashCode()) * 31) + this.playbackMode.hashCode()) * 31;
        String str = this.posterUrl;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        Map<String, String> map = this.extraHeaders;
        return ((((((((iHashCode2 + (map != null ? map.hashCode() : 0)) * 31) + this.subtitles.hashCode()) * 31) + Long.hashCode(this.lastPositionMs)) * 31) + Long.hashCode(this.durationMs)) * 31) + Long.hashCode(this.lastWatchedTimestamp);
    }

    public String toString() {
        return "WebWatchItem(id=" + this.id + ", title=" + this.title + ", pageUrl=" + this.pageUrl + ", mediaUrl=" + this.mediaUrl + ", playbackMode=" + this.playbackMode + ", posterUrl=" + this.posterUrl + ", extraHeaders=" + this.extraHeaders + ", subtitles=" + this.subtitles + ", lastPositionMs=" + this.lastPositionMs + ", durationMs=" + this.durationMs + ", lastWatchedTimestamp=" + this.lastWatchedTimestamp + ")";
    }

    public WebWatchItem(String id, String title, String pageUrl, String mediaUrl, String playbackMode, String str, Map<String, String> map, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, long j, long j2, long j3) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(mediaUrl, "mediaUrl");
        Intrinsics.checkNotNullParameter(playbackMode, "playbackMode");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        this.id = id;
        this.title = title;
        this.pageUrl = pageUrl;
        this.mediaUrl = mediaUrl;
        this.playbackMode = playbackMode;
        this.posterUrl = str;
        this.extraHeaders = map;
        this.subtitles = subtitles;
        this.lastPositionMs = j;
        this.durationMs = j2;
        this.lastWatchedTimestamp = j3;
    }

    public final String getId() {
        return this.id;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getPageUrl() {
        return this.pageUrl;
    }

    public final String getMediaUrl() {
        return this.mediaUrl;
    }

    public final String getPlaybackMode() {
        return this.playbackMode;
    }

    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final Map<String, String> getExtraHeaders() {
        return this.extraHeaders;
    }

    public /* synthetic */ WebWatchItem(String str, String str2, String str3, String str4, String str5, String str6, Map map, List list, long j, long j2, long j3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, str5, (i & 32) != 0 ? null : str6, (i & 64) != 0 ? null : map, (i & 128) != 0 ? CollectionsKt.emptyList() : list, (i & 256) != 0 ? 0L : j, (i & 512) != 0 ? 0L : j2, (i & 1024) != 0 ? System.currentTimeMillis() : j3);
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
        return this.subtitles;
    }

    public final long getLastPositionMs() {
        return this.lastPositionMs;
    }

    public final long getDurationMs() {
        return this.durationMs;
    }

    public final long getLastWatchedTimestamp() {
        return this.lastWatchedTimestamp;
    }

    public final int getProgressPercentage() {
        Integer numComputeVisiblePlaybackProgress = VodProgressLookupKt.computeVisiblePlaybackProgress(this.lastPositionMs, this.durationMs, 0L);
        if (numComputeVisiblePlaybackProgress != null) {
            return numComputeVisiblePlaybackProgress.intValue();
        }
        return 0;
    }

    public final boolean isWatched() {
        return getProgressPercentage() >= 98;
    }

    public final String getHostDomain() {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            WebWatchItem webWatchItem = this;
            String host = Uri.parse(this.pageUrl).getHost();
            objM11376constructorimpl = Result.m11376constructorimpl(host != null ? StringsKt.removePrefix(host, (CharSequence) "www.") : null);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str = (String) objM11376constructorimpl;
        if (str == null || StringsKt.isBlank(str)) {
            return null;
        }
        return str;
    }
}
