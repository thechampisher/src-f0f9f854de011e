package com.gunes.tv;

import com.google.android.gms.actions.SearchIntents;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: YouTubeLibraryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0005¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\u000f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\b0\u0005HÆ\u0003J3\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0005HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0017\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000e¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/YouTubeHubSearchResult;", "", SearchIntents.EXTRA_QUERY, "", "matchingVideos", "", "Lcom/gunes/tv/YouTubeFeedVideo;", "matchingChannels", "Lcom/gunes/tv/YouTubeCatalogChannel;", "<init>", "(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V", "getQuery", "()Ljava/lang/String;", "getMatchingVideos", "()Ljava/util/List;", "getMatchingChannels", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class YouTubeHubSearchResult {
    public static final int $stable = 8;
    private final List<YouTubeCatalogChannel> matchingChannels;
    private final List<YouTubeFeedVideo> matchingVideos;
    private final String query;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ YouTubeHubSearchResult copy$default(YouTubeHubSearchResult youTubeHubSearchResult, String str, List list, List list2, int i, Object obj) {
        if ((i & 1) != 0) {
            str = youTubeHubSearchResult.query;
        }
        if ((i & 2) != 0) {
            list = youTubeHubSearchResult.matchingVideos;
        }
        if ((i & 4) != 0) {
            list2 = youTubeHubSearchResult.matchingChannels;
        }
        return youTubeHubSearchResult.copy(str, list, list2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getQuery() {
        return this.query;
    }

    public final List<YouTubeFeedVideo> component2() {
        return this.matchingVideos;
    }

    public final List<YouTubeCatalogChannel> component3() {
        return this.matchingChannels;
    }

    public final YouTubeHubSearchResult copy(String query, List<YouTubeFeedVideo> matchingVideos, List<YouTubeCatalogChannel> matchingChannels) {
        Intrinsics.checkNotNullParameter(query, "query");
        Intrinsics.checkNotNullParameter(matchingVideos, "matchingVideos");
        Intrinsics.checkNotNullParameter(matchingChannels, "matchingChannels");
        return new YouTubeHubSearchResult(query, matchingVideos, matchingChannels);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof YouTubeHubSearchResult)) {
            return false;
        }
        YouTubeHubSearchResult youTubeHubSearchResult = (YouTubeHubSearchResult) other;
        return Intrinsics.areEqual(this.query, youTubeHubSearchResult.query) && Intrinsics.areEqual(this.matchingVideos, youTubeHubSearchResult.matchingVideos) && Intrinsics.areEqual(this.matchingChannels, youTubeHubSearchResult.matchingChannels);
    }

    public int hashCode() {
        return (((this.query.hashCode() * 31) + this.matchingVideos.hashCode()) * 31) + this.matchingChannels.hashCode();
    }

    public String toString() {
        return "YouTubeHubSearchResult(query=" + this.query + ", matchingVideos=" + this.matchingVideos + ", matchingChannels=" + this.matchingChannels + ")";
    }

    public YouTubeHubSearchResult(String query, List<YouTubeFeedVideo> matchingVideos, List<YouTubeCatalogChannel> matchingChannels) {
        Intrinsics.checkNotNullParameter(query, "query");
        Intrinsics.checkNotNullParameter(matchingVideos, "matchingVideos");
        Intrinsics.checkNotNullParameter(matchingChannels, "matchingChannels");
        this.query = query;
        this.matchingVideos = matchingVideos;
        this.matchingChannels = matchingChannels;
    }

    public final String getQuery() {
        return this.query;
    }

    public final List<YouTubeFeedVideo> getMatchingVideos() {
        return this.matchingVideos;
    }

    public final List<YouTubeCatalogChannel> getMatchingChannels() {
        return this.matchingChannels;
    }
}
