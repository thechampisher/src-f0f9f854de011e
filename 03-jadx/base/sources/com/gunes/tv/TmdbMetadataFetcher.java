package com.gunes.tv;

import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;
import kotlinx.coroutines.Dispatchers;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\bÇ\u0002\u0018\u00002\u00020\u0001:\u0002!\"B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000b\u001a\u00020\u0005H\u0002J\u0018\u0010\f\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010\u000fJ*\u0010\u0010\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0011\u001a\u00020\u00052\b\u0010\u0012\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0013\u001a\u00020\u0014H\u0086@¢\u0006\u0002\u0010\u0015J \u0010\u0016\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0013\u001a\u00020\u0014H\u0086@¢\u0006\u0002\u0010\u0019J,\u0010\u001a\u001a\u0016\u0012\u0004\u0012\u00020\u0018\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001d0\u001c\u0018\u00010\u001b2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u001e\u001a\u00020\u0018H\u0002J \u0010\u001f\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0013\u001a\u00020\u0014H\u0086@¢\u0006\u0002\u0010\u0019J$\u0010 \u001a\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u001b2\u0006\u0010\u000e\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010\u000fR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006#"}, d2 = {"Lcom/gunes/tv/TmdbMetadataFetcher;", "", "<init>", "()V", "TMDB_ACCESS_TOKEN", "", "BASE_URL", "IMAGE_BASE_URL", "IMAGE_ORIGINAL_BASE_URL", "makeRequest", "Lorg/json/JSONObject;", ImagesContract.URL, "fetchMetadataByImdbId", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "imdbId", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMetadataBySearch", TvContractCompat.ProgramColumns.COLUMN_TITLE, "year", "isMovie", "", "(Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMetadataByTmdbId", "tmdbId", "", "(IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchSeasonDetails", "Lkotlin/Pair;", "", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbEpisode;", "seasonNumber", "resolveImdbIdForTmdb", "resolveTmdbIdForImdb", "TmdbResult", "TmdbEpisode", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class TmdbMetadataFetcher {
    public static final int $stable = 0;
    private static final String BASE_URL = "https://api.themoviedb.org/3";
    private static final String IMAGE_BASE_URL = "https://image.tmdb.org/t/p/w500";
    private static final String IMAGE_ORIGINAL_BASE_URL = "https://image.tmdb.org/t/p/original";
    public static final TmdbMetadataFetcher INSTANCE = new TmdbMetadataFetcher();
    private static final String TMDB_ACCESS_TOKEN = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGNlODJmMWRlOTEyMzJmNTQyNjYwZTk5YTlkMTMzNiIsIm5iZiI6MTc1MjI1MDA4NS4xNjEsInN1YiI6IjY4NzEzNmU1MGEyZWE0Nzc4MzUxZjgyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5hT42P6gCtY11pQRwofB4kVdSA-EuNUOXXFwOVYZk58";

    private TmdbMetadataFetcher() {
    }

    /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010$\n\u0002\u0010\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b%\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B\u009f\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\f\u001a\u0004\u0018\u00010\u0003\u0012\u001c\b\u0002\u0010\r\u001a\u0016\u0012\u0004\u0012\u00020\u000f\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00110\u0010\u0018\u00010\u000e\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u000f\u0012\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0014\u0010\u0015J\t\u0010'\u001a\u00020\u0003HÆ\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010+\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010-\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010.\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010/\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00100\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u001d\u00101\u001a\u0016\u0012\u0004\u0012\u00020\u000f\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00110\u0010\u0018\u00010\u000eHÆ\u0003J\u0010\u00102\u001a\u0004\u0018\u00010\u000fHÆ\u0003¢\u0006\u0002\u0010$J\u000b\u00103\u001a\u0004\u0018\u00010\u0003HÆ\u0003Jº\u0001\u00104\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00032\u001c\b\u0002\u0010\r\u001a\u0016\u0012\u0004\u0012\u00020\u000f\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00110\u0010\u0018\u00010\u000e2\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u00105J\u0013\u00106\u001a\u0002072\b\u00108\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00109\u001a\u00020\u000fHÖ\u0001J\t\u0010:\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0017R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0017R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0017R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0017R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0017R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0017R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0017R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0017R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0017R%\u0010\r\u001a\u0016\u0012\u0004\u0012\u00020\u000f\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00110\u0010\u0018\u00010\u000e¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"R\u0015\u0010\u0012\u001a\u0004\u0018\u00010\u000f¢\u0006\n\n\u0002\u0010%\u001a\u0004\b#\u0010$R\u0013\u0010\u0013\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\u0017¨\u0006;"}, d2 = {"Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "", "type", "", "plot", "posterUrl", "coverImageUrl", "rating", "genres", "year", "cast", "director", "trailer", "seasonsMap", "", "", "", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbEpisode;", "tmdbId", "imdbId", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;Ljava/lang/String;)V", "getType", "()Ljava/lang/String;", "getPlot", "getPosterUrl", "getCoverImageUrl", "getRating", "getGenres", "getYear", "getCast", "getDirector", "getTrailer", "getSeasonsMap", "()Ljava/util/Map;", "getTmdbId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getImdbId", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;Ljava/lang/String;)Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class TmdbResult {
        public static final int $stable = 8;
        private final String cast;
        private final String coverImageUrl;
        private final String director;
        private final String genres;
        private final String imdbId;
        private final String plot;
        private final String posterUrl;
        private final String rating;
        private final Map<Integer, List<TmdbEpisode>> seasonsMap;
        private final Integer tmdbId;
        private final String trailer;
        private final String type;
        private final String year;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ TmdbResult copy$default(TmdbResult tmdbResult, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, Map map, Integer num, String str11, int i, Object obj) {
            if ((i & 1) != 0) {
                str = tmdbResult.type;
            }
            return tmdbResult.copy(str, (i & 2) != 0 ? tmdbResult.plot : str2, (i & 4) != 0 ? tmdbResult.posterUrl : str3, (i & 8) != 0 ? tmdbResult.coverImageUrl : str4, (i & 16) != 0 ? tmdbResult.rating : str5, (i & 32) != 0 ? tmdbResult.genres : str6, (i & 64) != 0 ? tmdbResult.year : str7, (i & 128) != 0 ? tmdbResult.cast : str8, (i & 256) != 0 ? tmdbResult.director : str9, (i & 512) != 0 ? tmdbResult.trailer : str10, (i & 1024) != 0 ? tmdbResult.seasonsMap : map, (i & 2048) != 0 ? tmdbResult.tmdbId : num, (i & 4096) != 0 ? tmdbResult.imdbId : str11);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getType() {
            return this.type;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final String getTrailer() {
            return this.trailer;
        }

        public final Map<Integer, List<TmdbEpisode>> component11() {
            return this.seasonsMap;
        }

        /* JADX INFO: renamed from: component12, reason: from getter */
        public final Integer getTmdbId() {
            return this.tmdbId;
        }

        /* JADX INFO: renamed from: component13, reason: from getter */
        public final String getImdbId() {
            return this.imdbId;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getPlot() {
            return this.plot;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getPosterUrl() {
            return this.posterUrl;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCoverImageUrl() {
            return this.coverImageUrl;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getRating() {
            return this.rating;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getGenres() {
            return this.genres;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getYear() {
            return this.year;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getCast() {
            return this.cast;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getDirector() {
            return this.director;
        }

        public final TmdbResult copy(String type, String plot, String posterUrl, String coverImageUrl, String rating, String genres, String year, String cast, String director, String trailer, Map<Integer, ? extends List<TmdbEpisode>> seasonsMap, Integer tmdbId, String imdbId) {
            Intrinsics.checkNotNullParameter(type, "type");
            return new TmdbResult(type, plot, posterUrl, coverImageUrl, rating, genres, year, cast, director, trailer, seasonsMap, tmdbId, imdbId);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof TmdbResult)) {
                return false;
            }
            TmdbResult tmdbResult = (TmdbResult) other;
            return Intrinsics.areEqual(this.type, tmdbResult.type) && Intrinsics.areEqual(this.plot, tmdbResult.plot) && Intrinsics.areEqual(this.posterUrl, tmdbResult.posterUrl) && Intrinsics.areEqual(this.coverImageUrl, tmdbResult.coverImageUrl) && Intrinsics.areEqual(this.rating, tmdbResult.rating) && Intrinsics.areEqual(this.genres, tmdbResult.genres) && Intrinsics.areEqual(this.year, tmdbResult.year) && Intrinsics.areEqual(this.cast, tmdbResult.cast) && Intrinsics.areEqual(this.director, tmdbResult.director) && Intrinsics.areEqual(this.trailer, tmdbResult.trailer) && Intrinsics.areEqual(this.seasonsMap, tmdbResult.seasonsMap) && Intrinsics.areEqual(this.tmdbId, tmdbResult.tmdbId) && Intrinsics.areEqual(this.imdbId, tmdbResult.imdbId);
        }

        public int hashCode() {
            int iHashCode = this.type.hashCode() * 31;
            String str = this.plot;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.posterUrl;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.coverImageUrl;
            int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.rating;
            int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.genres;
            int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.year;
            int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
            String str7 = this.cast;
            int iHashCode8 = (iHashCode7 + (str7 == null ? 0 : str7.hashCode())) * 31;
            String str8 = this.director;
            int iHashCode9 = (iHashCode8 + (str8 == null ? 0 : str8.hashCode())) * 31;
            String str9 = this.trailer;
            int iHashCode10 = (iHashCode9 + (str9 == null ? 0 : str9.hashCode())) * 31;
            Map<Integer, List<TmdbEpisode>> map = this.seasonsMap;
            int iHashCode11 = (iHashCode10 + (map == null ? 0 : map.hashCode())) * 31;
            Integer num = this.tmdbId;
            int iHashCode12 = (iHashCode11 + (num == null ? 0 : num.hashCode())) * 31;
            String str10 = this.imdbId;
            return iHashCode12 + (str10 != null ? str10.hashCode() : 0);
        }

        public String toString() {
            return "TmdbResult(type=" + this.type + ", plot=" + this.plot + ", posterUrl=" + this.posterUrl + ", coverImageUrl=" + this.coverImageUrl + ", rating=" + this.rating + ", genres=" + this.genres + ", year=" + this.year + ", cast=" + this.cast + ", director=" + this.director + ", trailer=" + this.trailer + ", seasonsMap=" + this.seasonsMap + ", tmdbId=" + this.tmdbId + ", imdbId=" + this.imdbId + ")";
        }

        /* JADX WARN: Multi-variable type inference failed */
        public TmdbResult(String type, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, Map<Integer, ? extends List<TmdbEpisode>> map, Integer num, String str10) {
            Intrinsics.checkNotNullParameter(type, "type");
            this.type = type;
            this.plot = str;
            this.posterUrl = str2;
            this.coverImageUrl = str3;
            this.rating = str4;
            this.genres = str5;
            this.year = str6;
            this.cast = str7;
            this.director = str8;
            this.trailer = str9;
            this.seasonsMap = map;
            this.tmdbId = num;
            this.imdbId = str10;
        }

        public /* synthetic */ TmdbResult(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, Map map, Integer num, String str11, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, str3, str4, str5, str6, str7, str8, str9, str10, (i & 1024) != 0 ? null : map, (i & 2048) != 0 ? null : num, (i & 4096) != 0 ? null : str11);
        }

        public final String getType() {
            return this.type;
        }

        public final String getPlot() {
            return this.plot;
        }

        public final String getPosterUrl() {
            return this.posterUrl;
        }

        public final String getCoverImageUrl() {
            return this.coverImageUrl;
        }

        public final String getRating() {
            return this.rating;
        }

        public final String getGenres() {
            return this.genres;
        }

        public final String getYear() {
            return this.year;
        }

        public final String getCast() {
            return this.cast;
        }

        public final String getDirector() {
            return this.director;
        }

        public final String getTrailer() {
            return this.trailer;
        }

        public final Map<Integer, List<TmdbEpisode>> getSeasonsMap() {
            return this.seasonsMap;
        }

        public final Integer getTmdbId() {
            return this.tmdbId;
        }

        public final String getImdbId() {
            return this.imdbId;
        }
    }

    /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005HÆ\u0003J+\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/TmdbMetadataFetcher$TmdbEpisode;", "", "episodeNumber", "", "thumbnail", "", "plot", "<init>", "(ILjava/lang/String;Ljava/lang/String;)V", "getEpisodeNumber", "()I", "getThumbnail", "()Ljava/lang/String;", "getPlot", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class TmdbEpisode {
        public static final int $stable = 0;
        private final int episodeNumber;
        private final String plot;
        private final String thumbnail;

        public static /* synthetic */ TmdbEpisode copy$default(TmdbEpisode tmdbEpisode, int i, String str, String str2, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = tmdbEpisode.episodeNumber;
            }
            if ((i2 & 2) != 0) {
                str = tmdbEpisode.thumbnail;
            }
            if ((i2 & 4) != 0) {
                str2 = tmdbEpisode.plot;
            }
            return tmdbEpisode.copy(i, str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getEpisodeNumber() {
            return this.episodeNumber;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getThumbnail() {
            return this.thumbnail;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getPlot() {
            return this.plot;
        }

        public final TmdbEpisode copy(int episodeNumber, String thumbnail, String plot) {
            return new TmdbEpisode(episodeNumber, thumbnail, plot);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof TmdbEpisode)) {
                return false;
            }
            TmdbEpisode tmdbEpisode = (TmdbEpisode) other;
            return this.episodeNumber == tmdbEpisode.episodeNumber && Intrinsics.areEqual(this.thumbnail, tmdbEpisode.thumbnail) && Intrinsics.areEqual(this.plot, tmdbEpisode.plot);
        }

        public int hashCode() {
            int iHashCode = Integer.hashCode(this.episodeNumber) * 31;
            String str = this.thumbnail;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.plot;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "TmdbEpisode(episodeNumber=" + this.episodeNumber + ", thumbnail=" + this.thumbnail + ", plot=" + this.plot + ")";
        }

        public TmdbEpisode(int i, String str, String str2) {
            this.episodeNumber = i;
            this.thumbnail = str;
            this.plot = str2;
        }

        public final int getEpisodeNumber() {
            return this.episodeNumber;
        }

        public final String getThumbnail() {
            return this.thumbnail;
        }

        public final String getPlot() {
            return this.plot;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final JSONObject makeRequest(String url) {
        JSONObject jSONObject;
        try {
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(url).addHeader("Authorization", "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGNlODJmMWRlOTEyMzJmNTQyNjYwZTk5YTlkMTMzNiIsIm5iZiI6MTc1MjI1MDA4NS4xNjEsInN1YiI6IjY4NzEzNmU1MGEyZWE0Nzc4MzUxZjgyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5hT42P6gCtY11pQRwofB4kVdSA-EuNUOXXFwOVYZk58").addHeader("Accept", "application/json").build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString != null) {
                        jSONObject = new JSONObject(strString);
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    return jSONObject;
                }
                Log.w("TmdbFetcher", "API Error: " + response.code() + " for " + url);
                jSONObject = null;
                CloseableKt.closeFinally(responseExecute, null);
                return jSONObject;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Exception e) {
            Log.e("TmdbFetcher", "Network Error: " + e.getMessage(), e);
            return null;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByImdbId$2, reason: invalid class name */
    /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByImdbId$2", f = "TmdbMetadataFetcher.kt", i = {0, 0, 0, 0, 0, 0}, l = {94}, m = "invokeSuspend", n = {"findUrl", "findResponse", "movieResults", "tvResults", "tmdbId", "isMovie"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "I$0"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super TmdbResult>, Object> {
        final /* synthetic */ String $imdbId;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$imdbId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$imdbId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super TmdbResult> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r7v0 */
        /* JADX WARN: Type inference failed for: r7v1, types: [boolean, int] */
        /* JADX WARN: Type inference failed for: r7v3 */
        /* JADX WARN: Type inference failed for: r7v4 */
        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Integer numBoxInt;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                return obj;
            }
            ResultKt.throwOnFailure(obj);
            String str = "https://api.themoviedb.org/3/find/" + this.$imdbId + "?external_source=imdb_id&language=tr-TR";
            JSONObject jSONObjectMakeRequest = TmdbMetadataFetcher.INSTANCE.makeRequest(str);
            if (jSONObjectMakeRequest == null) {
                return null;
            }
            JSONArray jSONArrayOptJSONArray = jSONObjectMakeRequest.optJSONArray("movie_results");
            JSONArray jSONArrayOptJSONArray2 = jSONObjectMakeRequest.optJSONArray("tv_results");
            ?? r7 = 0;
            r7 = 0;
            if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
                numBoxInt = Boxing.boxInt(jSONArrayOptJSONArray.getJSONObject(0).optInt("id"));
                r7 = 1;
            } else {
                numBoxInt = (jSONArrayOptJSONArray2 == null || jSONArrayOptJSONArray2.length() <= 0) ? null : Boxing.boxInt(jSONArrayOptJSONArray2.getJSONObject(0).optInt("id"));
            }
            if (numBoxInt == null) {
                return null;
            }
            this.L$0 = SpillingKt.nullOutSpilledVariable(str);
            this.L$1 = SpillingKt.nullOutSpilledVariable(jSONObjectMakeRequest);
            this.L$2 = SpillingKt.nullOutSpilledVariable(jSONArrayOptJSONArray);
            this.L$3 = SpillingKt.nullOutSpilledVariable(jSONArrayOptJSONArray2);
            this.L$4 = SpillingKt.nullOutSpilledVariable(numBoxInt);
            this.I$0 = r7;
            this.label = 1;
            Object objFetchMetadataByTmdbId = TmdbMetadataFetcher.INSTANCE.fetchMetadataByTmdbId(numBoxInt.intValue(), r7, this);
            return objFetchMetadataByTmdbId == coroutine_suspended ? coroutine_suspended : objFetchMetadataByTmdbId;
        }
    }

    public final Object fetchMetadataByImdbId(String str, Continuation<? super TmdbResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.TmdbMetadataFetcher$fetchMetadataBySearch$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataBySearch$2", f = "TmdbMetadataFetcher.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {133}, m = "invokeSuspend", n = {"cleanTitle", "encodedTitle", "type", "yearParam", "searchUrl", "searchResponse", "results", "topResult", "tmdbId"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "I$0"}, v = 1)
    static final class C06832 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super TmdbResult>, Object> {
        final /* synthetic */ boolean $isMovie;
        final /* synthetic */ String $title;
        final /* synthetic */ String $year;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06832(String str, boolean z, String str2, Continuation<? super C06832> continuation) {
            super(2, continuation);
            this.$title = str;
            this.$isMovie = z;
            this.$year = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06832(this.$title, this.$isMovie, this.$year, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super TmdbResult> continuation) {
            return ((C06832) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws UnsupportedEncodingException {
            String string;
            JSONObject jSONObject;
            int iOptInt;
            String str;
            StringBuilder sb;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                return obj;
            }
            ResultKt.throwOnFailure(obj);
            String string2 = StringsKt.trim((CharSequence) new Regex("\\s*\\[.*?\\]\\s*").replace(new Regex("\\s*\\(.*?\\)\\s*").replace(this.$title, " "), " ")).toString();
            if (StringsKt.isBlank(string2)) {
                return null;
            }
            String strEncode = URLEncoder.encode(string2, "UTF-8");
            String str2 = this.$isMovie ? "movie" : "tv";
            String str3 = this.$year;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                if (this.$isMovie) {
                    str = this.$year;
                    sb = new StringBuilder("&year=");
                } else {
                    str = this.$year;
                    sb = new StringBuilder("&first_air_date_year=");
                }
                sb.append(str);
                string = sb.toString();
            } else {
                string = "";
            }
            String str4 = "https://api.themoviedb.org/3/search/" + str2 + "?query=" + strEncode + "&language=tr-TR" + string;
            JSONObject jSONObjectMakeRequest = TmdbMetadataFetcher.INSTANCE.makeRequest(str4);
            JSONArray jSONArrayOptJSONArray = jSONObjectMakeRequest != null ? jSONObjectMakeRequest.optJSONArray("results") : null;
            if ((jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() == 0) && !StringsKt.isBlank(string)) {
                str4 = "https://api.themoviedb.org/3/search/" + str2 + "?query=" + strEncode + "&language=tr-TR";
                jSONObjectMakeRequest = TmdbMetadataFetcher.INSTANCE.makeRequest(str4);
                jSONArrayOptJSONArray = jSONObjectMakeRequest != null ? jSONObjectMakeRequest.optJSONArray("results") : null;
            }
            if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() == 0 || (iOptInt = (jSONObject = jSONArrayOptJSONArray.getJSONObject(0)).optInt("id", -1)) <= 0) {
                return null;
            }
            this.L$0 = SpillingKt.nullOutSpilledVariable(string2);
            this.L$1 = SpillingKt.nullOutSpilledVariable(strEncode);
            this.L$2 = SpillingKt.nullOutSpilledVariable(str2);
            this.L$3 = SpillingKt.nullOutSpilledVariable(string);
            this.L$4 = SpillingKt.nullOutSpilledVariable(str4);
            this.L$5 = SpillingKt.nullOutSpilledVariable(jSONObjectMakeRequest);
            this.L$6 = SpillingKt.nullOutSpilledVariable(jSONArrayOptJSONArray);
            this.L$7 = SpillingKt.nullOutSpilledVariable(jSONObject);
            this.I$0 = iOptInt;
            this.label = 1;
            Object objFetchMetadataByTmdbId = TmdbMetadataFetcher.INSTANCE.fetchMetadataByTmdbId(iOptInt, this.$isMovie, this);
            return objFetchMetadataByTmdbId == coroutine_suspended ? coroutine_suspended : objFetchMetadataByTmdbId;
        }
    }

    public final Object fetchMetadataBySearch(String str, String str2, boolean z, Continuation<? super TmdbResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06832(str, z, str2, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2", f = "TmdbMetadataFetcher.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {218, 229}, m = "invokeSuspend", n = {"type", "detailsUrl", "detailsResponse", "plot", "posterPath", "backdropPath", "rating", "externalIds", "imdbId", "genresArray", "genresList", "genres", "year", "cast", "director", "credits", "trailerUrl", "fallbackVideoUrl", "videos", "seasonsArray", "fetchSeasonTasks", "type", "detailsUrl", "detailsResponse", "plot", "posterPath", "backdropPath", "rating", "externalIds", "imdbId", "genresArray", "genresList", "genres", "year", "cast", "director", "credits", "trailerUrl", "fallbackVideoUrl", "videos", "seasonsArray", "fetchSeasonTasks"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$17", "L$18", "L$19", "L$20", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$17", "L$18", "L$19", "L$20"}, v = 1)
    static final class C06842 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super TmdbResult>, Object> {
        final /* synthetic */ boolean $isMovie;
        final /* synthetic */ int $tmdbId;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$15;
        Object L$16;
        Object L$17;
        Object L$18;
        Object L$19;
        Object L$2;
        Object L$20;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06842(boolean z, int i, Continuation<? super C06842> continuation) {
            super(2, continuation);
            this.$isMovie = z;
            this.$tmdbId = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06842(this.$isMovie, this.$tmdbId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super TmdbResult> continuation) {
            return ((C06842) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:103:0x0332  */
        /* JADX WARN: Code duplicated, block: B:104:0x033a  */
        /* JADX WARN: Code duplicated, block: B:106:0x033d  */
        /* JADX WARN: Code duplicated, block: B:108:0x0346  */
        /* JADX WARN: Code duplicated, block: B:110:0x0360  */
        /* JADX WARN: Code duplicated, block: B:112:0x0372  */
        /* JADX WARN: Code duplicated, block: B:115:0x0390 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:116:0x0392  */
        /* JADX WARN: Code duplicated, block: B:118:0x039d  */
        /* JADX WARN: Code duplicated, block: B:121:0x03b2  */
        /* JADX WARN: Code duplicated, block: B:126:0x03c4  */
        /* JADX WARN: Code duplicated, block: B:127:0x03c7  */
        /* JADX WARN: Code duplicated, block: B:130:0x03d0  */
        /* JADX WARN: Code duplicated, block: B:142:0x04d9  */
        /* JADX WARN: Code duplicated, block: B:143:0x04f4  */
        /* JADX WARN: Code duplicated, block: B:148:0x051e  */
        /* JADX WARN: Code duplicated, block: B:149:0x0521  */
        /* JADX WARN: Code duplicated, block: B:151:0x0528  */
        /* JADX WARN: Code duplicated, block: B:152:0x0539  */
        /* JADX WARN: Code duplicated, block: B:154:0x053d  */
        /* JADX WARN: Code duplicated, block: B:155:0x054e  */
        /* JADX WARN: Code duplicated, block: B:160:0x031a A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:161:0x030b A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:162:0x03bd A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:163:0x0383 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:52:0x01d1  */
        /* JADX WARN: Code duplicated, block: B:57:0x01e3  */
        /* JADX WARN: Code duplicated, block: B:92:0x02ed  */
        /* JADX WARN: Code duplicated, block: B:94:0x02f5  */
        /* JADX WARN: Code duplicated, block: B:97:0x0313 A[LOOP:2: B:93:0x02f3->B:97:0x0313, LOOP_END] */
        /* JADX WARN: Instruction removed from duplicated block: B:151:0x0528, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:154:0x053d, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws JSONException {
            String strOptString;
            String str;
            String str2;
            String strOptString2;
            String strOptString3;
            String str3;
            String str4;
            JSONObject jSONObject;
            JSONArray jSONArray;
            String strSubstringBefore$default;
            Object obj2;
            JSONObject jSONObject2;
            ArrayList arrayList;
            String str5;
            String strOptString4;
            JSONObject jSONObjectOptJSONObject;
            JSONArray jSONArrayOptJSONArray;
            JSONArray jSONArray2;
            String str6;
            String str7;
            String str8;
            String str9;
            String str10;
            String str11;
            String str12;
            String str13;
            String str14;
            String str15;
            JSONArray jSONArrayOptJSONArray2;
            JSONObject jSONObject3;
            Object obj3;
            JSONArray jSONArray3;
            List list;
            String str16;
            String str17;
            String str18;
            String str19;
            String str20;
            List list2;
            String str21;
            String str22;
            String str23;
            String str24;
            int length;
            int i;
            String str25;
            JSONObject jSONObject4;
            int i2;
            String strOptString5;
            String strOptString6;
            String strJoinToString$default;
            JSONArray jSONArrayOptJSONArray3;
            int length2;
            int i3;
            JSONObject jSONObject5;
            String str26;
            Object objAwaitAll;
            String str27;
            Map map;
            String str28;
            String str29;
            String str30;
            List listFilterNotNull;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i4 = this.label;
            String str31 = "movie";
            if (i4 == 0) {
                ResultKt.throwOnFailure(obj);
                String str32 = this.$isMovie ? "movie" : "tv";
                String str33 = "https://api.themoviedb.org/3/" + str32 + "/" + this.$tmdbId + "?language=tr-TR&append_to_response=credits,videos,external_ids";
                JSONObject jSONObjectMakeRequest = TmdbMetadataFetcher.INSTANCE.makeRequest(str33);
                if (jSONObjectMakeRequest == null) {
                    return null;
                }
                String strOptString7 = jSONObjectMakeRequest.optString("overview", null);
                String str34 = (strOptString7 == null || StringsKt.isBlank(strOptString7)) ? null : strOptString7;
                strOptString = jSONObjectMakeRequest.optString("poster_path", null);
                if (strOptString == null || StringsKt.isBlank(strOptString) || Intrinsics.areEqual(strOptString, AbstractJsonLexerKt.NULL)) {
                    strOptString = null;
                }
                String strOptString8 = jSONObjectMakeRequest.optString("backdrop_path", null);
                str = (strOptString8 == null || StringsKt.isBlank(strOptString8) || Intrinsics.areEqual(strOptString8, AbstractJsonLexerKt.NULL)) ? null : strOptString8;
                double dOptDouble = jSONObjectMakeRequest.optDouble("vote_average", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE);
                if (dOptDouble > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                    StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                    str2 = String.format(Locale.US, "%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dOptDouble)}, 1));
                    Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
                } else {
                    str2 = null;
                }
                JSONObject jSONObjectOptJSONObject2 = jSONObjectMakeRequest.optJSONObject("external_ids");
                if (jSONObjectOptJSONObject2 == null || (strOptString3 = jSONObjectOptJSONObject2.optString("imdb_id", null)) == null) {
                    strOptString2 = jSONObjectMakeRequest.optString("imdb_id", null);
                    if (strOptString2 != null || StringsKt.isBlank(strOptString2)) {
                        strOptString3 = null;
                    } else {
                        strOptString3 = strOptString2;
                    }
                } else {
                    if (StringsKt.isBlank(strOptString3)) {
                        strOptString3 = null;
                    }
                    if (strOptString3 == null) {
                        strOptString2 = jSONObjectMakeRequest.optString("imdb_id", null);
                        if (strOptString2 != null) {
                            strOptString3 = null;
                        } else {
                            strOptString3 = null;
                        }
                    }
                }
                JSONArray jSONArrayOptJSONArray4 = jSONObjectMakeRequest.optJSONArray("genres");
                ArrayList arrayList2 = new ArrayList();
                str3 = str32;
                if (jSONArrayOptJSONArray4 != null) {
                    int length3 = jSONArrayOptJSONArray4.length();
                    int i5 = 0;
                    while (i5 < length3) {
                        int i6 = length3;
                        String strOptString9 = jSONArrayOptJSONArray4.getJSONObject(i5).optString("name");
                        Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                        arrayList2.add(strOptString9);
                        i5++;
                        length3 = i6;
                    }
                }
                String strJoinToString$default2 = !arrayList2.isEmpty() ? CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null) : null;
                if (this.$isMovie) {
                    str4 = str33;
                    jSONObject = jSONObjectOptJSONObject2;
                    String strOptString10 = jSONObjectMakeRequest.optString(TvContractCompat.PreviewProgramColumns.COLUMN_RELEASE_DATE, null);
                    jSONArray = jSONArrayOptJSONArray4;
                    strSubstringBefore$default = strOptString10 != null ? StringsKt.substringBefore$default(strOptString10, "-", (String) null, 2, (Object) null) : null;
                } else {
                    str4 = str33;
                    jSONObject = jSONObjectOptJSONObject2;
                    jSONArray = jSONArrayOptJSONArray4;
                    String strOptString11 = jSONObjectMakeRequest.optString("first_air_date", null);
                    strSubstringBefore$default = strOptString11 != null ? StringsKt.substringBefore$default(strOptString11, "-", (String) null, 2, (Object) null) : null;
                }
                JSONObject jSONObjectOptJSONObject3 = jSONObjectMakeRequest.optJSONObject("credits");
                if (jSONObjectOptJSONObject3 != null) {
                    JSONArray jSONArrayOptJSONArray5 = jSONObjectOptJSONObject3.optJSONArray("cast");
                    if (jSONArrayOptJSONArray5 != null) {
                        ArrayList arrayList3 = new ArrayList();
                        arrayList = arrayList2;
                        obj2 = coroutine_suspended;
                        int iMin = Math.min(jSONArrayOptJSONArray5.length(), 10);
                        int i7 = 0;
                        while (i7 < iMin) {
                            int i8 = iMin;
                            String strOptString12 = jSONArrayOptJSONArray5.getJSONObject(i7).optString("name");
                            Intrinsics.checkNotNullExpressionValue(strOptString12, "optString(...)");
                            arrayList3.add(strOptString12);
                            i7++;
                            iMin = i8;
                        }
                        strJoinToString$default = arrayList3.isEmpty() ? null : CollectionsKt.joinToString$default(arrayList3, ", ", null, null, 0, null, null, 62, null);
                        jSONArrayOptJSONArray3 = jSONObjectOptJSONObject3.optJSONArray("crew");
                        if (jSONArrayOptJSONArray3 != null) {
                            length2 = jSONArrayOptJSONArray3.length();
                            i3 = 0;
                            while (true) {
                                if (i3 < length2) {
                                    jSONObject5 = jSONArrayOptJSONArray3.getJSONObject(i3);
                                    str26 = strJoinToString$default;
                                    jSONObject2 = jSONObjectOptJSONObject3;
                                    if (Intrinsics.areEqual(jSONObject5.optString("job"), "Director")) {
                                        strOptString4 = jSONObject5.optString("name");
                                        str5 = str26;
                                    } else {
                                        i3++;
                                        strJoinToString$default = str26;
                                        jSONObjectOptJSONObject3 = jSONObject2;
                                    }
                                }
                                jSONObjectOptJSONObject = jSONObjectMakeRequest.optJSONObject("videos");
                                if (jSONObjectOptJSONObject != null) {
                                    jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("results");
                                } else {
                                    jSONArrayOptJSONArray = null;
                                }
                                if (jSONArrayOptJSONArray != null) {
                                    length = jSONArrayOptJSONArray.length();
                                    i = 0;
                                    str25 = null;
                                    while (true) {
                                        if (i >= length) {
                                            jSONArray2 = jSONArrayOptJSONArray;
                                            str7 = str25;
                                            str6 = null;
                                            break;
                                        }
                                        jSONObject4 = jSONArrayOptJSONArray.getJSONObject(i);
                                        jSONArray2 = jSONArrayOptJSONArray;
                                        int i9 = length;
                                        str7 = str25;
                                        if (StringsKt.equals(jSONObject4.optString("site"), "YouTube", true)) {
                                            strOptString5 = jSONObject4.optString("key");
                                            Intrinsics.checkNotNull(strOptString5);
                                            if (StringsKt.isBlank(strOptString5)) {
                                                i2 = i;
                                                str25 = str7;
                                            } else {
                                                strOptString6 = jSONObject4.optString("type");
                                                if (StringsKt.equals(strOptString6, HttpHeaders.TRAILER, true)) {
                                                    str6 = "https://www.youtube.com/watch?v=" + strOptString5;
                                                    break;
                                                }
                                                if (str7 == null) {
                                                    i2 = i;
                                                    if (!StringsKt.equals(strOptString6, "Teaser", true) || StringsKt.equals(strOptString6, "Clip", true)) {
                                                        str25 = "https://www.youtube.com/watch?v=" + strOptString5;
                                                    }
                                                } else {
                                                    i2 = i;
                                                }
                                                str25 = str7;
                                            }
                                        } else {
                                            i2 = i;
                                            str25 = str7;
                                        }
                                        i = i2 + 1;
                                        jSONArrayOptJSONArray = jSONArray2;
                                        length = i9;
                                    }
                                    if (str6 == null) {
                                        str6 = str7;
                                    }
                                } else {
                                    jSONArray2 = jSONArrayOptJSONArray;
                                    str6 = null;
                                    str7 = null;
                                }
                                if (this.$isMovie && (jSONArrayOptJSONArray2 = jSONObjectMakeRequest.optJSONArray("seasons")) != null) {
                                    ArrayList arrayList4 = new ArrayList();
                                    jSONObject3 = jSONObjectMakeRequest;
                                    this.L$0 = SpillingKt.nullOutSpilledVariable(str3);
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(str4);
                                    this.L$2 = SpillingKt.nullOutSpilledVariable(jSONObject3);
                                    this.L$3 = str34;
                                    this.L$4 = strOptString;
                                    this.L$5 = str;
                                    this.L$6 = str2;
                                    this.L$7 = SpillingKt.nullOutSpilledVariable(jSONObject);
                                    this.L$8 = strOptString3;
                                    this.L$9 = SpillingKt.nullOutSpilledVariable(jSONArray);
                                    this.L$10 = SpillingKt.nullOutSpilledVariable(arrayList);
                                    this.L$11 = strJoinToString$default2;
                                    this.L$12 = strSubstringBefore$default;
                                    this.L$13 = str5;
                                    this.L$14 = strOptString4;
                                    this.L$15 = SpillingKt.nullOutSpilledVariable(jSONObject2);
                                    this.L$16 = str6;
                                    this.L$17 = SpillingKt.nullOutSpilledVariable(str7);
                                    this.L$18 = SpillingKt.nullOutSpilledVariable(jSONArray2);
                                    this.L$19 = SpillingKt.nullOutSpilledVariable(jSONArrayOptJSONArray2);
                                    this.L$20 = arrayList4;
                                    this.label = 1;
                                    obj3 = obj2;
                                    if (CoroutineScopeKt.coroutineScope(new AnonymousClass1(jSONArrayOptJSONArray2, arrayList4, this.$tmdbId, null), this) != obj3) {
                                        String str35 = strSubstringBefore$default;
                                        jSONArray3 = jSONArray2;
                                        list = arrayList4;
                                        str16 = str5;
                                        str17 = str6;
                                        str18 = str35;
                                        str19 = strOptString;
                                        str20 = str2;
                                        list2 = arrayList;
                                        str21 = str;
                                        str22 = strOptString3;
                                        str23 = str34;
                                        str24 = strJoinToString$default2;
                                    }
                                    return obj3;
                                }
                                str8 = str5;
                                str9 = strJoinToString$default2;
                                str10 = strSubstringBefore$default;
                                str11 = strOptString4;
                                str12 = str6;
                                str13 = str34;
                                str14 = str2;
                                str15 = strOptString3;
                                map = null;
                                if (this.$isMovie) {
                                    str28 = str31;
                                } else {
                                    str28 = "series";
                                }
                                if (strOptString != null) {
                                    str29 = TmdbMetadataFetcher.IMAGE_BASE_URL + strOptString;
                                } else {
                                    str29 = null;
                                }
                                if (str != null) {
                                    str30 = TmdbMetadataFetcher.IMAGE_ORIGINAL_BASE_URL + str;
                                } else {
                                    str30 = null;
                                }
                                return new TmdbResult(str28, str13, str29, str30, str14, str9, str10, str8, str11, str12, map, Boxing.boxInt(this.$tmdbId), str15);
                            }
                        }
                        jSONObject2 = jSONObjectOptJSONObject3;
                        str5 = strJoinToString$default;
                    } else {
                        obj2 = coroutine_suspended;
                        arrayList = arrayList2;
                    }
                    jSONArrayOptJSONArray3 = jSONObjectOptJSONObject3.optJSONArray("crew");
                    if (jSONArrayOptJSONArray3 != null) {
                        length2 = jSONArrayOptJSONArray3.length();
                        i3 = 0;
                        while (true) {
                            if (i3 < length2) {
                                jSONObject5 = jSONArrayOptJSONArray3.getJSONObject(i3);
                                str26 = strJoinToString$default;
                                jSONObject2 = jSONObjectOptJSONObject3;
                                if (Intrinsics.areEqual(jSONObject5.optString("job"), "Director")) {
                                    strOptString4 = jSONObject5.optString("name");
                                    str5 = str26;
                                } else {
                                    i3++;
                                    strJoinToString$default = str26;
                                    jSONObjectOptJSONObject3 = jSONObject2;
                                }
                            }
                            jSONObjectOptJSONObject = jSONObjectMakeRequest.optJSONObject("videos");
                            if (jSONObjectOptJSONObject != null) {
                                jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("results");
                            } else {
                                jSONArrayOptJSONArray = null;
                            }
                            if (jSONArrayOptJSONArray != null) {
                                length = jSONArrayOptJSONArray.length();
                                i = 0;
                                str25 = null;
                                while (true) {
                                    if (i >= length) {
                                        jSONArray2 = jSONArrayOptJSONArray;
                                        str7 = str25;
                                        str6 = null;
                                        break;
                                    }
                                    jSONObject4 = jSONArrayOptJSONArray.getJSONObject(i);
                                    jSONArray2 = jSONArrayOptJSONArray;
                                    int i10 = length;
                                    str7 = str25;
                                    if (StringsKt.equals(jSONObject4.optString("site"), "YouTube", true)) {
                                        strOptString5 = jSONObject4.optString("key");
                                        Intrinsics.checkNotNull(strOptString5);
                                        if (StringsKt.isBlank(strOptString5)) {
                                            strOptString6 = jSONObject4.optString("type");
                                            if (StringsKt.equals(strOptString6, HttpHeaders.TRAILER, true)) {
                                                str6 = "https://www.youtube.com/watch?v=" + strOptString5;
                                                break;
                                            }
                                            if (str7 == null) {
                                                i2 = i;
                                                if (!StringsKt.equals(strOptString6, "Teaser", true)) {
                                                }
                                                str25 = "https://www.youtube.com/watch?v=" + strOptString5;
                                            } else {
                                                i2 = i;
                                            }
                                            str25 = str7;
                                        } else {
                                            i2 = i;
                                            str25 = str7;
                                        }
                                    } else {
                                        i2 = i;
                                        str25 = str7;
                                    }
                                    i = i2 + 1;
                                    jSONArrayOptJSONArray = jSONArray2;
                                    length = i10;
                                }
                                if (str6 == null) {
                                    str6 = str7;
                                }
                            } else {
                                jSONArray2 = jSONArrayOptJSONArray;
                                str6 = null;
                                str7 = null;
                            }
                            if (this.$isMovie) {
                            }
                            str8 = str5;
                            str9 = strJoinToString$default2;
                            str10 = strSubstringBefore$default;
                            str11 = strOptString4;
                            str12 = str6;
                            str13 = str34;
                            str14 = str2;
                            str15 = strOptString3;
                            map = null;
                            if (this.$isMovie) {
                                str28 = str31;
                            } else {
                                str28 = "series";
                            }
                            if (strOptString != null) {
                                str29 = TmdbMetadataFetcher.IMAGE_BASE_URL + strOptString;
                            } else {
                                str29 = null;
                            }
                            if (str != null) {
                                str30 = TmdbMetadataFetcher.IMAGE_ORIGINAL_BASE_URL + str;
                            } else {
                                str30 = null;
                            }
                            return new TmdbResult(str28, str13, str29, str30, str14, str9, str10, str8, str11, str12, map, Boxing.boxInt(this.$tmdbId), str15);
                        }
                    }
                    jSONObject2 = jSONObjectOptJSONObject3;
                    str5 = strJoinToString$default;
                } else {
                    obj2 = coroutine_suspended;
                    jSONObject2 = jSONObjectOptJSONObject3;
                    arrayList = arrayList2;
                    str5 = null;
                }
                strOptString4 = null;
                jSONObjectOptJSONObject = jSONObjectMakeRequest.optJSONObject("videos");
                if (jSONObjectOptJSONObject != null) {
                    jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("results");
                } else {
                    jSONArrayOptJSONArray = null;
                }
                if (jSONArrayOptJSONArray != null) {
                    length = jSONArrayOptJSONArray.length();
                    i = 0;
                    str25 = null;
                    while (true) {
                        if (i >= length) {
                            jSONArray2 = jSONArrayOptJSONArray;
                            str7 = str25;
                            str6 = null;
                            break;
                        }
                        jSONObject4 = jSONArrayOptJSONArray.getJSONObject(i);
                        jSONArray2 = jSONArrayOptJSONArray;
                        int i11 = length;
                        str7 = str25;
                        if (StringsKt.equals(jSONObject4.optString("site"), "YouTube", true)) {
                            strOptString5 = jSONObject4.optString("key");
                            Intrinsics.checkNotNull(strOptString5);
                            if (StringsKt.isBlank(strOptString5)) {
                                strOptString6 = jSONObject4.optString("type");
                                if (StringsKt.equals(strOptString6, HttpHeaders.TRAILER, true)) {
                                    str6 = "https://www.youtube.com/watch?v=" + strOptString5;
                                    break;
                                }
                                if (str7 == null) {
                                    i2 = i;
                                    if (!StringsKt.equals(strOptString6, "Teaser", true)) {
                                    }
                                    str25 = "https://www.youtube.com/watch?v=" + strOptString5;
                                } else {
                                    i2 = i;
                                }
                                str25 = str7;
                            } else {
                                i2 = i;
                                str25 = str7;
                            }
                        } else {
                            i2 = i;
                            str25 = str7;
                        }
                        i = i2 + 1;
                        jSONArrayOptJSONArray = jSONArray2;
                        length = i11;
                    }
                    if (str6 == null) {
                        str6 = str7;
                    }
                } else {
                    jSONArray2 = jSONArrayOptJSONArray;
                    str6 = null;
                    str7 = null;
                }
                if (this.$isMovie) {
                }
                str8 = str5;
                str9 = strJoinToString$default2;
                str10 = strSubstringBefore$default;
                str11 = strOptString4;
                str12 = str6;
                str13 = str34;
                str14 = str2;
                str15 = strOptString3;
                map = null;
                if (this.$isMovie) {
                    str28 = str31;
                } else {
                    str28 = "series";
                }
                if (strOptString != null) {
                    str29 = TmdbMetadataFetcher.IMAGE_BASE_URL + strOptString;
                } else {
                    str29 = null;
                }
                if (str != null) {
                    str30 = TmdbMetadataFetcher.IMAGE_ORIGINAL_BASE_URL + str;
                } else {
                    str30 = null;
                }
                return new TmdbResult(str28, str13, str29, str30, str14, str9, str10, str8, str11, str12, map, Boxing.boxInt(this.$tmdbId), str15);
            }
            if (i4 == 1) {
                List list3 = (List) this.L$20;
                JSONArray jSONArray4 = (JSONArray) this.L$19;
                JSONArray jSONArray5 = (JSONArray) this.L$18;
                String str36 = (String) this.L$17;
                String str37 = (String) this.L$16;
                JSONObject jSONObject6 = (JSONObject) this.L$15;
                String str38 = (String) this.L$14;
                str16 = (String) this.L$13;
                String str39 = (String) this.L$12;
                String str40 = (String) this.L$11;
                list2 = (List) this.L$10;
                JSONArray jSONArray6 = (JSONArray) this.L$9;
                String str41 = (String) this.L$8;
                JSONObject jSONObject7 = (JSONObject) this.L$7;
                String str42 = (String) this.L$6;
                String str43 = (String) this.L$5;
                String str44 = (String) this.L$4;
                String str45 = (String) this.L$3;
                JSONObject jSONObject8 = (JSONObject) this.L$2;
                String str46 = (String) this.L$1;
                String str47 = (String) this.L$0;
                ResultKt.throwOnFailure(obj);
                str7 = str36;
                jSONObject2 = jSONObject6;
                list = list3;
                str21 = str43;
                str31 = "movie";
                str22 = str41;
                jSONArray3 = jSONArray5;
                str24 = str40;
                str19 = str44;
                str23 = str45;
                str4 = str46;
                jSONObject = jSONObject7;
                jSONObject3 = jSONObject8;
                jSONArray = jSONArray6;
                strOptString4 = str38;
                jSONArrayOptJSONArray2 = jSONArray4;
                str18 = str39;
                obj3 = coroutine_suspended;
                str17 = str37;
                str20 = str42;
                str3 = str47;
            } else {
                if (i4 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str17 = (String) this.L$16;
                String str48 = (String) this.L$14;
                String str49 = (String) this.L$13;
                str18 = (String) this.L$12;
                str24 = (String) this.L$11;
                str22 = (String) this.L$8;
                str20 = (String) this.L$6;
                str21 = (String) this.L$5;
                str27 = (String) this.L$4;
                String str50 = (String) this.L$3;
                ResultKt.throwOnFailure(obj);
                str31 = "movie";
                str23 = str50;
                str16 = str49;
                strOptString4 = str48;
                objAwaitAll = obj;
            }
            listFilterNotNull = CollectionsKt.filterNotNull((Iterable) objAwaitAll);
            if (listFilterNotNull.isEmpty()) {
                str12 = str17;
                str11 = strOptString4;
                str10 = str18;
                str9 = str24;
                str15 = str22;
                str14 = str20;
                str = str21;
                strOptString = str27;
                str8 = str16;
                str13 = str23;
                map = null;
            } else {
                str12 = str17;
                map = MapsKt.toMap(listFilterNotNull);
                str11 = strOptString4;
                str10 = str18;
                str9 = str24;
                str15 = str22;
                str14 = str20;
                str = str21;
                strOptString = str27;
                str8 = str16;
                str13 = str23;
            }
            if (this.$isMovie) {
                str28 = str31;
            } else {
                str28 = "series";
            }
            if (strOptString != null) {
                str29 = TmdbMetadataFetcher.IMAGE_BASE_URL + strOptString;
            } else {
                str29 = null;
            }
            if (str != null) {
                str30 = TmdbMetadataFetcher.IMAGE_ORIGINAL_BASE_URL + str;
            } else {
                str30 = null;
            }
            return new TmdbResult(str28, str13, str29, str30, str14, str9, str10, str8, str11, str12, map, Boxing.boxInt(this.$tmdbId), str15);
            this.L$0 = SpillingKt.nullOutSpilledVariable(str3);
            this.L$1 = SpillingKt.nullOutSpilledVariable(str4);
            this.L$2 = SpillingKt.nullOutSpilledVariable(jSONObject3);
            this.L$3 = str23;
            this.L$4 = str19;
            this.L$5 = str21;
            this.L$6 = str20;
            this.L$7 = SpillingKt.nullOutSpilledVariable(jSONObject);
            this.L$8 = str22;
            this.L$9 = SpillingKt.nullOutSpilledVariable(jSONArray);
            this.L$10 = SpillingKt.nullOutSpilledVariable(list2);
            this.L$11 = str24;
            this.L$12 = str18;
            this.L$13 = str16;
            this.L$14 = strOptString4;
            this.L$15 = SpillingKt.nullOutSpilledVariable(jSONObject2);
            this.L$16 = str17;
            this.L$17 = SpillingKt.nullOutSpilledVariable(str7);
            this.L$18 = SpillingKt.nullOutSpilledVariable(jSONArray3);
            this.L$19 = SpillingKt.nullOutSpilledVariable(jSONArrayOptJSONArray2);
            this.L$20 = SpillingKt.nullOutSpilledVariable(list);
            this.label = 2;
            objAwaitAll = AwaitKt.awaitAll(list, this);
            if (objAwaitAll != obj3) {
                str27 = str19;
                listFilterNotNull = CollectionsKt.filterNotNull((Iterable) objAwaitAll);
                if (listFilterNotNull.isEmpty()) {
                    str12 = str17;
                    map = MapsKt.toMap(listFilterNotNull);
                    str11 = strOptString4;
                    str10 = str18;
                    str9 = str24;
                    str15 = str22;
                    str14 = str20;
                    str = str21;
                    strOptString = str27;
                    str8 = str16;
                    str13 = str23;
                } else {
                    str12 = str17;
                    str11 = strOptString4;
                    str10 = str18;
                    str9 = str24;
                    str15 = str22;
                    str14 = str20;
                    str = str21;
                    strOptString = str27;
                    str8 = str16;
                    str13 = str23;
                    map = null;
                }
                if (this.$isMovie) {
                    str28 = str31;
                } else {
                    str28 = "series";
                }
                if (strOptString != null) {
                    str29 = TmdbMetadataFetcher.IMAGE_BASE_URL + strOptString;
                } else {
                    str29 = null;
                }
                if (str != null) {
                    str30 = TmdbMetadataFetcher.IMAGE_ORIGINAL_BASE_URL + str;
                } else {
                    str30 = null;
                }
                return new TmdbResult(str28, str13, str29, str30, str14, str9, str10, str8, str11, str12, map, Boxing.boxInt(this.$tmdbId), str15);
            }
            return obj3;
        }

        /* JADX INFO: renamed from: com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1", f = "TmdbMetadataFetcher.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<Deferred<Pair<Integer, List<TmdbEpisode>>>> $fetchSeasonTasks;
            final /* synthetic */ JSONArray $seasonsArray;
            final /* synthetic */ int $tmdbId;
            private /* synthetic */ Object L$0;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(JSONArray jSONArray, List<Deferred<Pair<Integer, List<TmdbEpisode>>>> list, int i, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$seasonsArray = jSONArray;
                this.$fetchSeasonTasks = list;
                this.$tmdbId = i;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$seasonsArray, this.$fetchSeasonTasks, this.$tmdbId, continuation);
                anonymousClass1.L$0 = obj;
                return anonymousClass1;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                int length = this.$seasonsArray.length();
                for (int i = 0; i < length; i++) {
                    int iOptInt = this.$seasonsArray.getJSONObject(i).optInt(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, -1);
                    if (iOptInt > 0) {
                        this.$fetchSeasonTasks.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new C01691(this.$tmdbId, iOptInt, null), 3, null));
                    }
                }
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1$1, reason: invalid class name and collision with other inner class name */
            /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
            @Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0016\u0012\u0004\u0012\u00020\u0002\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0001*\u00020\u0005H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "", "", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbEpisode;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
            @DebugMetadata(c = "com.gunes.tv.TmdbMetadataFetcher$fetchMetadataByTmdbId$2$1$1", f = "TmdbMetadataFetcher.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
            static final class C01691 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends Integer, ? extends List<? extends TmdbEpisode>>>, Object> {
                final /* synthetic */ int $seasonNumber;
                final /* synthetic */ int $tmdbId;
                int label;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                C01691(int i, int i2, Continuation<? super C01691> continuation) {
                    super(2, continuation);
                    this.$tmdbId = i;
                    this.$seasonNumber = i2;
                }

                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                    return new C01691(this.$tmdbId, this.$seasonNumber, continuation);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends Integer, ? extends List<? extends TmdbEpisode>>> continuation) {
                    return invoke2(coroutineScope, (Continuation<? super Pair<Integer, ? extends List<TmdbEpisode>>>) continuation);
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<Integer, ? extends List<TmdbEpisode>>> continuation) {
                    return ((C01691) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                }

                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                public final Object invokeSuspend(Object obj) {
                    IntrinsicsKt.getCOROUTINE_SUSPENDED();
                    if (this.label == 0) {
                        ResultKt.throwOnFailure(obj);
                        return TmdbMetadataFetcher.INSTANCE.fetchSeasonDetails(this.$tmdbId, this.$seasonNumber);
                    }
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
            }
        }
    }

    public final Object fetchMetadataByTmdbId(int i, boolean z, Continuation<? super TmdbResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06842(z, i, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Pair<Integer, List<TmdbEpisode>> fetchSeasonDetails(int tmdbId, int seasonNumber) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        JSONObject jSONObjectMakeRequest = makeRequest("https://api.themoviedb.org/3/tv/" + tmdbId + "/season/" + seasonNumber + "?language=tr-TR");
        if (jSONObjectMakeRequest == null || (jSONArrayOptJSONArray = jSONObjectMakeRequest.optJSONArray("episodes")) == null) {
            return null;
        }
        String str = new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(new Date());
        ArrayList arrayList = new ArrayList();
        int length = jSONArrayOptJSONArray.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i);
            String strOptString = jSONObject.optString("air_date", null);
            if (strOptString == null || StringsKt.isBlank(strOptString) || Intrinsics.areEqual(strOptString, AbstractJsonLexerKt.NULL)) {
                strOptString = null;
            }
            if (strOptString != null) {
                Intrinsics.checkNotNull(str);
                if (strOptString.compareTo(str) <= 0) {
                    int iOptInt = jSONObject.optInt(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER);
                    String strOptString2 = jSONObject.optString("still_path", null);
                    if (strOptString2 == null || StringsKt.isBlank(strOptString2) || Intrinsics.areEqual(strOptString2, AbstractJsonLexerKt.NULL)) {
                        strOptString2 = null;
                    }
                    String strOptString3 = jSONObject.optString("overview", null);
                    if (strOptString3 == null || StringsKt.isBlank(strOptString3)) {
                        strOptString3 = null;
                    }
                    arrayList.add(new TmdbEpisode(iOptInt, strOptString2 != null ? IMAGE_BASE_URL + strOptString2 : null, strOptString3));
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return TuplesKt.to(Integer.valueOf(seasonNumber), arrayList);
    }

    /* JADX INFO: renamed from: com.gunes.tv.TmdbMetadataFetcher$resolveImdbIdForTmdb$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TmdbMetadataFetcher$resolveImdbIdForTmdb$2", f = "TmdbMetadataFetcher.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06852 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ boolean $isMovie;
        final /* synthetic */ int $tmdbId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06852(boolean z, int i, Continuation<? super C06852> continuation) {
            super(2, continuation);
            this.$isMovie = z;
            this.$tmdbId = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06852(this.$isMovie, this.$tmdbId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((C06852) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String strOptString;
            String strOptString2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                String str = this.$isMovie ? "movie" : "tv";
                JSONObject jSONObjectMakeRequest = TmdbMetadataFetcher.INSTANCE.makeRequest("https://api.themoviedb.org/3/" + str + "/" + this.$tmdbId + "/external_ids");
                if (jSONObjectMakeRequest == null || (strOptString = jSONObjectMakeRequest.optString("imdb_id", null)) == null || StringsKt.isBlank(strOptString)) {
                    strOptString = null;
                }
                if (strOptString != null) {
                    return strOptString;
                }
                String str2 = this.$isMovie ? "tv" : "movie";
                JSONObject jSONObjectMakeRequest2 = TmdbMetadataFetcher.INSTANCE.makeRequest("https://api.themoviedb.org/3/" + str2 + "/" + this.$tmdbId + "/external_ids");
                if (jSONObjectMakeRequest2 != null && (strOptString2 = jSONObjectMakeRequest2.optString("imdb_id", null)) != null && !StringsKt.isBlank(strOptString2)) {
                    return strOptString2;
                }
            } catch (Exception unused) {
            }
            return null;
        }
    }

    public final Object resolveImdbIdForTmdb(int i, boolean z, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06852(z, i, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.TmdbMetadataFetcher$resolveTmdbIdForImdb$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TmdbMetadataFetcher.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TmdbMetadataFetcher$resolveTmdbIdForImdb$2", f = "TmdbMetadataFetcher.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06862 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends Integer, ? extends Boolean>>, Object> {
        final /* synthetic */ String $imdbId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06862(String str, Continuation<? super C06862> continuation) {
            super(2, continuation);
            this.$imdbId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06862(this.$imdbId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends Integer, ? extends Boolean>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super Pair<Integer, Boolean>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<Integer, Boolean>> continuation) {
            return ((C06862) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                JSONObject jSONObjectMakeRequest = TmdbMetadataFetcher.INSTANCE.makeRequest("https://api.themoviedb.org/3/find/" + this.$imdbId + "?external_source=imdb_id");
                if (jSONObjectMakeRequest == null) {
                    return null;
                }
                JSONArray jSONArrayOptJSONArray = jSONObjectMakeRequest.optJSONArray("movie_results");
                JSONArray jSONArrayOptJSONArray2 = jSONObjectMakeRequest.optJSONArray("tv_results");
                if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
                    return new Pair(Boxing.boxInt(jSONArrayOptJSONArray.getJSONObject(0).optInt("id")), Boxing.boxBoolean(true));
                }
                if (jSONArrayOptJSONArray2 != null && jSONArrayOptJSONArray2.length() > 0) {
                    return new Pair(Boxing.boxInt(jSONArrayOptJSONArray2.getJSONObject(0).optInt("id")), Boxing.boxBoolean(false));
                }
                return null;
            } catch (Exception unused) {
            }
        }
    }

    public final Object resolveTmdbIdForImdb(String str, Continuation<? super Pair<Integer, Boolean>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06862(str, null), continuation);
    }
}
