package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityDizipalVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b7\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B\u0085\u0002\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0002\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r\u0012\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\r\u0012\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0002\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r\u0012\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0019\u0010\u001aJ\t\u00101\u001a\u00020\u0003HÆ\u0003J\t\u00102\u001a\u00020\u0003HÆ\u0003J\u000b\u00103\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00104\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00105\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00106\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00107\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00108\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00109\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010:\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\rHÆ\u0003J\u0011\u0010;\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\rHÆ\u0003J\u000b\u0010<\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010=\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010>\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\rHÆ\u0003J\u000b\u0010?\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010@\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010A\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010B\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010C\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010D\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0087\u0002\u0010E\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r2\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\r2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010F\u001a\u00020G2\b\u0010H\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010I\u001a\u00020JHÖ\u0001J\t\u0010K\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001cR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001cR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001cR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001cR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u001cR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u001cR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u001cR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\u001cR\u0019\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r¢\u0006\b\n\u0000\u001a\u0004\b%\u0010&R\u0019\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\r¢\u0006\b\n\u0000\u001a\u0004\b'\u0010&R\u0013\u0010\u0010\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u001cR\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u001cR\u0019\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r¢\u0006\b\n\u0000\u001a\u0004\b*\u0010&R\u0013\u0010\u0013\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b+\u0010\u001cR\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b,\u0010\u001cR\u0013\u0010\u0015\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b-\u0010\u001cR\u0013\u0010\u0016\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b.\u0010\u001cR\u0013\u0010\u0017\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b/\u0010\u001cR\u0013\u0010\u0018\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b0\u0010\u001c¨\u0006L"}, d2 = {"Lcom/gunes/tv/DizipalSeries;", "", ImagesContract.URL, "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "original_title", "tmdb_id", "year", "description", "poster", "cover_image", "imdb", "genres", "", "episodes", "Lcom/gunes/tv/DizipalEpisode;", "image", "videoUrl", "cast", "type", "platform", "added_date", "trailer", "imdb_id", "latest_episode", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getTitle", "getOriginal_title", "getTmdb_id", "getYear", "getDescription", "getPoster", "getCover_image", "getImdb", "getGenres", "()Ljava/util/List;", "getEpisodes", "getImage", "getVideoUrl", "getCast", "getType", "getPlatform", "getAdded_date", "getTrailer", "getImdb_id", "getLatest_episode", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "component20", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class DizipalSeries {
    public static final int $stable = 8;
    private final String added_date;
    private final List<String> cast;
    private final String cover_image;
    private final String description;
    private final List<DizipalEpisode> episodes;
    private final List<String> genres;
    private final String image;
    private final String imdb;
    private final String imdb_id;
    private final String latest_episode;
    private final String original_title;
    private final String platform;
    private final String poster;
    private final String title;
    private final String tmdb_id;
    private final String trailer;
    private final String type;
    private final String url;
    private final String videoUrl;
    private final String year;

    public DizipalSeries() {
        this(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 1048575, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DizipalSeries copy$default(DizipalSeries dizipalSeries, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, List list, List list2, String str10, String str11, List list3, String str12, String str13, String str14, String str15, String str16, String str17, int i, Object obj) {
        String str18;
        String str19;
        String str20 = (i & 1) != 0 ? dizipalSeries.url : str;
        String str21 = (i & 2) != 0 ? dizipalSeries.title : str2;
        String str22 = (i & 4) != 0 ? dizipalSeries.original_title : str3;
        String str23 = (i & 8) != 0 ? dizipalSeries.tmdb_id : str4;
        String str24 = (i & 16) != 0 ? dizipalSeries.year : str5;
        String str25 = (i & 32) != 0 ? dizipalSeries.description : str6;
        String str26 = (i & 64) != 0 ? dizipalSeries.poster : str7;
        String str27 = (i & 128) != 0 ? dizipalSeries.cover_image : str8;
        String str28 = (i & 256) != 0 ? dizipalSeries.imdb : str9;
        List list4 = (i & 512) != 0 ? dizipalSeries.genres : list;
        List list5 = (i & 1024) != 0 ? dizipalSeries.episodes : list2;
        String str29 = (i & 2048) != 0 ? dizipalSeries.image : str10;
        String str30 = (i & 4096) != 0 ? dizipalSeries.videoUrl : str11;
        List list6 = (i & 8192) != 0 ? dizipalSeries.cast : list3;
        String str31 = str20;
        String str32 = (i & 16384) != 0 ? dizipalSeries.type : str12;
        String str33 = (i & 32768) != 0 ? dizipalSeries.platform : str13;
        String str34 = (i & 65536) != 0 ? dizipalSeries.added_date : str14;
        String str35 = (i & 131072) != 0 ? dizipalSeries.trailer : str15;
        String str36 = (i & 262144) != 0 ? dizipalSeries.imdb_id : str16;
        if ((i & 524288) != 0) {
            str19 = str36;
            str18 = dizipalSeries.latest_episode;
        } else {
            str18 = str17;
            str19 = str36;
        }
        return dizipalSeries.copy(str31, str21, str22, str23, str24, str25, str26, str27, str28, list4, list5, str29, str30, list6, str32, str33, str34, str35, str19, str18);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    public final List<String> component10() {
        return this.genres;
    }

    public final List<DizipalEpisode> component11() {
        return this.episodes;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final String getImage() {
        return this.image;
    }

    /* JADX INFO: renamed from: component13, reason: from getter */
    public final String getVideoUrl() {
        return this.videoUrl;
    }

    public final List<String> component14() {
        return this.cast;
    }

    /* JADX INFO: renamed from: component15, reason: from getter */
    public final String getType() {
        return this.type;
    }

    /* JADX INFO: renamed from: component16, reason: from getter */
    public final String getPlatform() {
        return this.platform;
    }

    /* JADX INFO: renamed from: component17, reason: from getter */
    public final String getAdded_date() {
        return this.added_date;
    }

    /* JADX INFO: renamed from: component18, reason: from getter */
    public final String getTrailer() {
        return this.trailer;
    }

    /* JADX INFO: renamed from: component19, reason: from getter */
    public final String getImdb_id() {
        return this.imdb_id;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component20, reason: from getter */
    public final String getLatest_episode() {
        return this.latest_episode;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getOriginal_title() {
        return this.original_title;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getTmdb_id() {
        return this.tmdb_id;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getYear() {
        return this.year;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getDescription() {
        return this.description;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getPoster() {
        return this.poster;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getCover_image() {
        return this.cover_image;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getImdb() {
        return this.imdb;
    }

    public final DizipalSeries copy(String url, String title, String original_title, String tmdb_id, String year, String description, String poster, String cover_image, String imdb, List<String> genres, List<DizipalEpisode> episodes, String image, String videoUrl, List<String> cast, String type, String platform, String added_date, String trailer, String imdb_id, String latest_episode) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(title, "title");
        return new DizipalSeries(url, title, original_title, tmdb_id, year, description, poster, cover_image, imdb, genres, episodes, image, videoUrl, cast, type, platform, added_date, trailer, imdb_id, latest_episode);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DizipalSeries)) {
            return false;
        }
        DizipalSeries dizipalSeries = (DizipalSeries) other;
        return Intrinsics.areEqual(this.url, dizipalSeries.url) && Intrinsics.areEqual(this.title, dizipalSeries.title) && Intrinsics.areEqual(this.original_title, dizipalSeries.original_title) && Intrinsics.areEqual(this.tmdb_id, dizipalSeries.tmdb_id) && Intrinsics.areEqual(this.year, dizipalSeries.year) && Intrinsics.areEqual(this.description, dizipalSeries.description) && Intrinsics.areEqual(this.poster, dizipalSeries.poster) && Intrinsics.areEqual(this.cover_image, dizipalSeries.cover_image) && Intrinsics.areEqual(this.imdb, dizipalSeries.imdb) && Intrinsics.areEqual(this.genres, dizipalSeries.genres) && Intrinsics.areEqual(this.episodes, dizipalSeries.episodes) && Intrinsics.areEqual(this.image, dizipalSeries.image) && Intrinsics.areEqual(this.videoUrl, dizipalSeries.videoUrl) && Intrinsics.areEqual(this.cast, dizipalSeries.cast) && Intrinsics.areEqual(this.type, dizipalSeries.type) && Intrinsics.areEqual(this.platform, dizipalSeries.platform) && Intrinsics.areEqual(this.added_date, dizipalSeries.added_date) && Intrinsics.areEqual(this.trailer, dizipalSeries.trailer) && Intrinsics.areEqual(this.imdb_id, dizipalSeries.imdb_id) && Intrinsics.areEqual(this.latest_episode, dizipalSeries.latest_episode);
    }

    public int hashCode() {
        int iHashCode = ((this.url.hashCode() * 31) + this.title.hashCode()) * 31;
        String str = this.original_title;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.tmdb_id;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.year;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.description;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.poster;
        int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.cover_image;
        int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
        String str7 = this.imdb;
        int iHashCode8 = (iHashCode7 + (str7 == null ? 0 : str7.hashCode())) * 31;
        List<String> list = this.genres;
        int iHashCode9 = (iHashCode8 + (list == null ? 0 : list.hashCode())) * 31;
        List<DizipalEpisode> list2 = this.episodes;
        int iHashCode10 = (iHashCode9 + (list2 == null ? 0 : list2.hashCode())) * 31;
        String str8 = this.image;
        int iHashCode11 = (iHashCode10 + (str8 == null ? 0 : str8.hashCode())) * 31;
        String str9 = this.videoUrl;
        int iHashCode12 = (iHashCode11 + (str9 == null ? 0 : str9.hashCode())) * 31;
        List<String> list3 = this.cast;
        int iHashCode13 = (iHashCode12 + (list3 == null ? 0 : list3.hashCode())) * 31;
        String str10 = this.type;
        int iHashCode14 = (iHashCode13 + (str10 == null ? 0 : str10.hashCode())) * 31;
        String str11 = this.platform;
        int iHashCode15 = (iHashCode14 + (str11 == null ? 0 : str11.hashCode())) * 31;
        String str12 = this.added_date;
        int iHashCode16 = (iHashCode15 + (str12 == null ? 0 : str12.hashCode())) * 31;
        String str13 = this.trailer;
        int iHashCode17 = (iHashCode16 + (str13 == null ? 0 : str13.hashCode())) * 31;
        String str14 = this.imdb_id;
        int iHashCode18 = (iHashCode17 + (str14 == null ? 0 : str14.hashCode())) * 31;
        String str15 = this.latest_episode;
        return iHashCode18 + (str15 != null ? str15.hashCode() : 0);
    }

    public String toString() {
        return "DizipalSeries(url=" + this.url + ", title=" + this.title + ", original_title=" + this.original_title + ", tmdb_id=" + this.tmdb_id + ", year=" + this.year + ", description=" + this.description + ", poster=" + this.poster + ", cover_image=" + this.cover_image + ", imdb=" + this.imdb + ", genres=" + this.genres + ", episodes=" + this.episodes + ", image=" + this.image + ", videoUrl=" + this.videoUrl + ", cast=" + this.cast + ", type=" + this.type + ", platform=" + this.platform + ", added_date=" + this.added_date + ", trailer=" + this.trailer + ", imdb_id=" + this.imdb_id + ", latest_episode=" + this.latest_episode + ")";
    }

    public DizipalSeries(String url, String title, String str, String str2, String str3, String str4, String str5, String str6, String str7, List<String> list, List<DizipalEpisode> list2, String str8, String str9, List<String> list3, String str10, String str11, String str12, String str13, String str14, String str15) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(title, "title");
        this.url = url;
        this.title = title;
        this.original_title = str;
        this.tmdb_id = str2;
        this.year = str3;
        this.description = str4;
        this.poster = str5;
        this.cover_image = str6;
        this.imdb = str7;
        this.genres = list;
        this.episodes = list2;
        this.image = str8;
        this.videoUrl = str9;
        this.cast = list3;
        this.type = str10;
        this.platform = str11;
        this.added_date = str12;
        this.trailer = str13;
        this.imdb_id = str14;
        this.latest_episode = str15;
    }

    public /* synthetic */ DizipalSeries(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, List list, List list2, String str10, String str11, List list3, String str12, String str13, String str14, String str15, String str16, String str17, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? "" : str, (i & 2) == 0 ? str2 : "", (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4, (i & 16) != 0 ? null : str5, (i & 32) != 0 ? null : str6, (i & 64) != 0 ? null : str7, (i & 128) != 0 ? null : str8, (i & 256) != 0 ? null : str9, (i & 512) != 0 ? null : list, (i & 1024) != 0 ? null : list2, (i & 2048) != 0 ? null : str10, (i & 4096) != 0 ? null : str11, (i & 8192) != 0 ? null : list3, (i & 16384) != 0 ? null : str12, (i & 32768) != 0 ? null : str13, (i & 65536) != 0 ? null : str14, (i & 131072) != 0 ? null : str15, (i & 262144) != 0 ? null : str16, (i & 524288) != 0 ? null : str17);
    }

    public final String getUrl() {
        return this.url;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getOriginal_title() {
        return this.original_title;
    }

    public final String getTmdb_id() {
        return this.tmdb_id;
    }

    public final String getYear() {
        return this.year;
    }

    public final String getDescription() {
        return this.description;
    }

    public final String getPoster() {
        return this.poster;
    }

    public final String getCover_image() {
        return this.cover_image;
    }

    public final String getImdb() {
        return this.imdb;
    }

    public final List<String> getGenres() {
        return this.genres;
    }

    public final List<DizipalEpisode> getEpisodes() {
        return this.episodes;
    }

    public final String getImage() {
        return this.image;
    }

    public final String getVideoUrl() {
        return this.videoUrl;
    }

    public final List<String> getCast() {
        return this.cast;
    }

    public final String getType() {
        return this.type;
    }

    public final String getPlatform() {
        return this.platform;
    }

    public final String getAdded_date() {
        return this.added_date;
    }

    public final String getTrailer() {
        return this.trailer;
    }

    public final String getImdb_id() {
        return this.imdb_id;
    }

    public final String getLatest_episode() {
        return this.latest_episode;
    }
}
