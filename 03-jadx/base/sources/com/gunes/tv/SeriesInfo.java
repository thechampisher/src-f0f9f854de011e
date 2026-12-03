package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u001f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001Bi\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\f\u0010\rJ\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003Ju\u0010!\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\"\u001a\u00020#2\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020&HÖ\u0001J\t\u0010'\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000fR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000fR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000fR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u000fR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000f¨\u0006("}, d2 = {"Lcom/gunes/tv/SeriesInfo;", "", "plot", "", "posterUrl", "cast", "director", "rating", "trailer", "coverImageUrl", "tmdbId", "imdbId", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getPlot", "()Ljava/lang/String;", "getPosterUrl", "getCast", "getDirector", "getRating", "getTrailer", "getCoverImageUrl", "getTmdbId", "getImdbId", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class SeriesInfo {
    public static final int $stable = 0;
    private final String cast;
    private final String coverImageUrl;
    private final String director;
    private final String imdbId;
    private final String plot;
    private final String posterUrl;
    private final String rating;
    private final String tmdbId;
    private final String trailer;

    public static /* synthetic */ SeriesInfo copy$default(SeriesInfo seriesInfo, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, int i, Object obj) {
        if ((i & 1) != 0) {
            str = seriesInfo.plot;
        }
        if ((i & 2) != 0) {
            str2 = seriesInfo.posterUrl;
        }
        if ((i & 4) != 0) {
            str3 = seriesInfo.cast;
        }
        if ((i & 8) != 0) {
            str4 = seriesInfo.director;
        }
        if ((i & 16) != 0) {
            str5 = seriesInfo.rating;
        }
        if ((i & 32) != 0) {
            str6 = seriesInfo.trailer;
        }
        if ((i & 64) != 0) {
            str7 = seriesInfo.coverImageUrl;
        }
        if ((i & 128) != 0) {
            str8 = seriesInfo.tmdbId;
        }
        if ((i & 256) != 0) {
            str9 = seriesInfo.imdbId;
        }
        String str10 = str8;
        String str11 = str9;
        String str12 = str6;
        String str13 = str7;
        String str14 = str5;
        String str15 = str3;
        return seriesInfo.copy(str, str2, str15, str4, str14, str12, str13, str10, str11);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getPlot() {
        return this.plot;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getCast() {
        return this.cast;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getDirector() {
        return this.director;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getRating() {
        return this.rating;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getTrailer() {
        return this.trailer;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getCoverImageUrl() {
        return this.coverImageUrl;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getTmdbId() {
        return this.tmdbId;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getImdbId() {
        return this.imdbId;
    }

    public final SeriesInfo copy(String plot, String posterUrl, String cast, String director, String rating, String trailer, String coverImageUrl, String tmdbId, String imdbId) {
        return new SeriesInfo(plot, posterUrl, cast, director, rating, trailer, coverImageUrl, tmdbId, imdbId);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SeriesInfo)) {
            return false;
        }
        SeriesInfo seriesInfo = (SeriesInfo) other;
        return Intrinsics.areEqual(this.plot, seriesInfo.plot) && Intrinsics.areEqual(this.posterUrl, seriesInfo.posterUrl) && Intrinsics.areEqual(this.cast, seriesInfo.cast) && Intrinsics.areEqual(this.director, seriesInfo.director) && Intrinsics.areEqual(this.rating, seriesInfo.rating) && Intrinsics.areEqual(this.trailer, seriesInfo.trailer) && Intrinsics.areEqual(this.coverImageUrl, seriesInfo.coverImageUrl) && Intrinsics.areEqual(this.tmdbId, seriesInfo.tmdbId) && Intrinsics.areEqual(this.imdbId, seriesInfo.imdbId);
    }

    public int hashCode() {
        String str = this.plot;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.posterUrl;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.cast;
        int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.director;
        int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.rating;
        int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.trailer;
        int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
        String str7 = this.coverImageUrl;
        int iHashCode7 = (iHashCode6 + (str7 == null ? 0 : str7.hashCode())) * 31;
        String str8 = this.tmdbId;
        int iHashCode8 = (iHashCode7 + (str8 == null ? 0 : str8.hashCode())) * 31;
        String str9 = this.imdbId;
        return iHashCode8 + (str9 != null ? str9.hashCode() : 0);
    }

    public String toString() {
        return "SeriesInfo(plot=" + this.plot + ", posterUrl=" + this.posterUrl + ", cast=" + this.cast + ", director=" + this.director + ", rating=" + this.rating + ", trailer=" + this.trailer + ", coverImageUrl=" + this.coverImageUrl + ", tmdbId=" + this.tmdbId + ", imdbId=" + this.imdbId + ")";
    }

    public SeriesInfo(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9) {
        this.plot = str;
        this.posterUrl = str2;
        this.cast = str3;
        this.director = str4;
        this.rating = str5;
        this.trailer = str6;
        this.coverImageUrl = str7;
        this.tmdbId = str8;
        this.imdbId = str9;
    }

    public /* synthetic */ SeriesInfo(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, str5, (i & 32) != 0 ? null : str6, (i & 64) != 0 ? null : str7, (i & 128) != 0 ? null : str8, (i & 256) != 0 ? null : str9);
    }

    public final String getPlot() {
        return this.plot;
    }

    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final String getCast() {
        return this.cast;
    }

    public final String getDirector() {
        return this.director;
    }

    public final String getRating() {
        return this.rating;
    }

    public final String getTrailer() {
        return this.trailer;
    }

    public final String getCoverImageUrl() {
        return this.coverImageUrl;
    }

    public final String getTmdbId() {
        return this.tmdbId;
    }

    public final String getImdbId() {
        return this.imdbId;
    }
}
