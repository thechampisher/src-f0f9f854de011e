package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import android.util.Xml;
import androidx.compose.material3.internal.CalendarModelKt;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import j$.util.DesugarTimeZone;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.StringReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: compiled from: YouTubeLibraryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0084\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0007\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\r\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001SB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0014\u0010!\u001a\b\u0012\u0004\u0012\u00020\u001c0\u00172\u0006\u0010\"\u001a\u00020\u0005J6\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u00052\u0006\u0010(\u001a\u00020\u00052\u0006\u0010)\u001a\u00020\u00052\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020+J\u0016\u0010-\u001a\u00020+2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u0005J\u0014\u0010.\u001a\b\u0012\u0004\u0012\u00020/0\u00172\u0006\u0010%\u001a\u00020&J\u0014\u00100\u001a\b\u0012\u0004\u0012\u00020/0\u00172\u0006\u0010%\u001a\u00020&J\u0016\u00101\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u0005J\u000e\u00102\u001a\u00020$2\u0006\u0010%\u001a\u00020&J\u001e\u00103\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\f\u00104\u001a\b\u0012\u0004\u0012\u00020/0\u0017H\u0002J\u0014\u00105\u001a\b\u0012\u0004\u0012\u0002060\u00172\u0006\u0010%\u001a\u00020&J\u0016\u00107\u001a\u0002082\u0006\u0010%\u001a\u00020&2\u0006\u00109\u001a\u00020\u0005J\u001e\u0010:\u001a\u0002082\u0006\u0010%\u001a\u00020&2\u0006\u00109\u001a\u00020\u00052\u0006\u0010)\u001a\u00020\u0005J\u0016\u0010;\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010<\u001a\u000206J\u0016\u0010=\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u00109\u001a\u00020\u0005J\u001e\u0010>\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\f\u00104\u001a\b\u0012\u0004\u0012\u0002060\u0017H\u0002J\u0016\u0010?\u001a\u00020@2\u0006\u0010%\u001a\u00020&2\u0006\u0010A\u001a\u00020\u0005J\u0010\u0010B\u001a\u00020\u00052\u0006\u0010C\u001a\u00020\u0005H\u0002J\u0010\u0010D\u001a\u0004\u0018\u0001062\u0006\u0010E\u001a\u00020\u0005J\u001e\u0010F\u001a\b\u0012\u0004\u0012\u00020G0\u00172\u0006\u00109\u001a\u00020\u00052\b\b\u0002\u0010H\u001a\u000208J\u001e\u0010I\u001a\b\u0012\u0004\u0012\u00020G0\u00172\u0006\u0010J\u001a\u00020\u00052\u0006\u0010K\u001a\u00020\u0005H\u0002J\u000e\u0010L\u001a\u00020\f2\u0006\u0010M\u001a\u00020\u0005J\u000e\u0010N\u001a\u00020\u00052\u0006\u0010O\u001a\u00020\fJ\u001a\u0010P\u001a\u0004\u0018\u00010\u00052\u0006\u0010Q\u001a\u00020\u00052\u0006\u0010R\u001a\u00020\nH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00180\u0017¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0017\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u001c0\u0017¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001aR#\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001f0\u00178F¢\u0006\u0006\u001a\u0004\b \u0010\u001a¨\u0006T"}, d2 = {"Lcom/gunes/tv/YouTubeLibraryManager;", "", "<init>", "()V", "TAG", "", "PREFS_NAME", "KEY_HISTORY_JSON", "KEY_CHANNELS_JSON", "MAX_HISTORY_ITEMS", "", "RSS_CACHE_TTL_MS", "", "CATEGORY_TRENDING", "CATEGORY_NEWS", "CATEGORY_TECH_SCIENCE", "CATEGORY_CULTURE_DOC", "CATEGORY_SPORTS", "CATEGORY_MUSIC", "rssFeedCache", "Ljava/util/concurrent/ConcurrentHashMap;", "Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;", "DISCOVER_CATEGORIES", "", "Lcom/gunes/tv/YouTubeCatalogCategory;", "getDISCOVER_CATEGORIES", "()Ljava/util/List;", "CATALOG_CHANNELS", "Lcom/gunes/tv/YouTubeCatalogChannel;", "getCATALOG_CHANNELS", "QUICK_ADD_CHANNEL_SUGGESTIONS", "Lkotlin/Pair;", "getQUICK_ADD_CHANNEL_SUGGESTIONS", "getChannelsForDiscoverCategory", "categoryId", "saveProgress", "", "context", "Landroid/content/Context;", "videoId", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channelName", "positionSec", "", "durationSec", "getResumePositionSec", "getContinueWatching", "Lcom/gunes/tv/YouTubeHistoryEntry;", "getRecentHistory", "removeHistoryItem", "clearHistory", "persistHistory", FirebaseAnalytics.Param.ITEMS, "getSavedChannels", "Lcom/gunes/tv/YouTubeSavedChannel;", "isChannelSaved", "", "channelId", "toggleChannelSubscription", "addChannel", TvContractCompat.PARAM_CHANNEL, "removeChannel", "persistChannels", "searchInCatalogAndFeeds", "Lcom/gunes/tv/YouTubeHubSearchResult;", "rawQuery", "normalizeForSearch", "text", "resolveChannelFromInput", "rawInput", "fetchChannelFeedRss", "Lcom/gunes/tv/YouTubeFeedVideo;", "forceRefresh", "parseYouTubeRssXml", "xml", "fallbackChannelId", "parseIsoTimestampMs", "iso", "formatRelativePublishTime", "epochMs", "httpGetText", "urlStr", "maxBytes", "CachedFeed", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class YouTubeLibraryManager {
    private static final String KEY_CHANNELS_JSON = "yt_saved_channels_v1";
    private static final String KEY_HISTORY_JSON = "yt_watch_history_v1";
    private static final int MAX_HISTORY_ITEMS = 40;
    public static final String PREFS_NAME = "youtube_library_prefs";
    private static final long RSS_CACHE_TTL_MS = 600000;
    private static final String TAG = "YouTubeLibrary";
    public static final YouTubeLibraryManager INSTANCE = new YouTubeLibraryManager();
    private static final ConcurrentHashMap<String, CachedFeed> rssFeedCache = new ConcurrentHashMap<>();
    public static final String CATEGORY_TRENDING = "trending";
    public static final String CATEGORY_NEWS = "news";
    public static final String CATEGORY_TECH_SCIENCE = "tech_science";
    public static final String CATEGORY_CULTURE_DOC = "culture_doc";
    public static final String CATEGORY_SPORTS = "sports";
    public static final String CATEGORY_MUSIC = "music";
    private static final List<YouTubeCatalogCategory> DISCOVER_CATEGORIES = CollectionsKt.listOf((Object[]) new YouTubeCatalogCategory[]{new YouTubeCatalogCategory(CATEGORY_TRENDING, "🔥 Günün Yeni Videoları"), new YouTubeCatalogCategory(CATEGORY_NEWS, "📰 Haber & Gündem"), new YouTubeCatalogCategory(CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji"), new YouTubeCatalogCategory(CATEGORY_CULTURE_DOC, "🎬 Kültür & Belgesel"), new YouTubeCatalogCategory(CATEGORY_SPORTS, "⚽ Spor"), new YouTubeCatalogCategory(CATEGORY_MUSIC, "🎵 Müzik & Eğlence")});
    private static final List<YouTubeCatalogChannel> CATALOG_CHANNELS = CollectionsKt.listOf((Object[]) new YouTubeCatalogChannel[]{new YouTubeCatalogChannel("UCBgTP2LOFVPmq15W-RH-WXA", "TRT Haber", "@trthaber", CATEGORY_NEWS, "📰 Haber & Gündem", true), new YouTubeCatalogChannel("UC9TDTjbOjFB9jADmPhSAPsw", "NTV", "@ntv", CATEGORY_NEWS, "📰 Haber & Gündem", true), new YouTubeCatalogChannel("UClGZC_r-sUcBdElAtDSrQ5g", "Habertürk", "@haberturk", CATEGORY_NEWS, "📰 Haber & Gündem", false, 32, null), new YouTubeCatalogChannel("UCV6zcRug6Hqp1UX_FdyUeBg", "CNN TÜRK", "@cnnturk", CATEGORY_NEWS, "📰 Haber & Gündem", false, 32, null), new YouTubeCatalogChannel("UCpi_jv70749NkAmkdugyiPQ", "DW Türkçe", "@dwturkce", CATEGORY_NEWS, "📰 Haber & Gündem", true), new YouTubeCatalogChannel("UCun2Dl8daN--PBivgQJZn_w", "T24", "@T24", CATEGORY_NEWS, "📰 Haber & Gündem", false, 32, null), new YouTubeCatalogChannel("UCv6jcPwFujuTIwFQ11jt1Yw", "Barış Özcan", "@BarisOzcan", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", true), new YouTubeCatalogChannel("UCatnasFAiXUvWwH8NlSdd3A", "Evrim Ağacı", "@evrimagaci", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", true), new YouTubeCatalogChannel("UCzNu79N8Lq1wUY52MkhWKSA", "ShiftDelete.Net", "@shiftdeletenet", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", true), new YouTubeCatalogChannel("UCIw9uiVhJtpzkyQLOOpbjrg", "Webtekno", "@webtekno", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", true), new YouTubeCatalogChannel("UC-gs6ml23jQKvLC86LzpQ0g", "Technopat", "@technopat", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", false, 32, null), new YouTubeCatalogChannel("UCDTSUkdlbcgEU-IGH_mHgmw", "Bebar Bilim", "@BebarBilim", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", false, 32, null), new YouTubeCatalogChannel("UCsXVk37bltHxD1rDPwtNM8Q", "Kurzgesagt", "@kurzgesagt", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", false, 32, null), new YouTubeCatalogChannel("UCLA_DiR1FfKNvjuUpBHmylQ", "NASA", "@NASA", CATEGORY_TECH_SCIENCE, "💻 Bilim & Teknoloji", false, 32, null), new YouTubeCatalogChannel("UCdVBWUBCuREx1Q2Ikw9R8Mw", "TRT Belgesel", "@trtbelgesel", CATEGORY_CULTURE_DOC, "🎬 Kültür & Belgesel", true), new YouTubeCatalogChannel("UCpfg5f3R5uqQM6Q2dI2KU2A", "Portal", "@PortalVideo", CATEGORY_CULTURE_DOC, "🎬 Kültür & Belgesel", true), new YouTubeCatalogChannel("UCO-_F5ZEUhy0oKrSa69DLMw", "140journos", "@140journos", CATEGORY_CULTURE_DOC, "🎬 Kültür & Belgesel", false, 32, null), new YouTubeCatalogChannel("UCmyX_2TElziRFdTEFCtf6Nw", "StoryBox", "@StoryBox", CATEGORY_CULTURE_DOC, "🎬 Kültür & Belgesel", false, 32, null), new YouTubeCatalogChannel("UCCKvXsPR5nbm13qfkvT8d3g", "GAİN", "@GainMedya", CATEGORY_CULTURE_DOC, "🎬 Kültür & Belgesel", false, 32, null), new YouTubeCatalogChannel("UCPe9vNjHF1kEExT5kHwc7aw", "beIN SPORTS Türkiye", "@beinsportsturkiye", CATEGORY_SPORTS, "⚽ Spor", true), new YouTubeCatalogChannel("UCfYNqluOf8EbQkL44otydMw", "TRT SPOR", "@trtspor", CATEGORY_SPORTS, "⚽ Spor", true), new YouTubeCatalogChannel("UCJElRTCNEmLemgirqvsW63Q", "A Spor", "@aspor", CATEGORY_SPORTS, "⚽ Spor", false, 32, null), new YouTubeCatalogChannel("UCvgwLFmnppZoPVBQJwPaNsA", "Socrates Dergi", "@SocratesDergi", CATEGORY_SPORTS, "⚽ Spor", false, 32, null), new YouTubeCatalogChannel("UC-fnKq0uZNonkbLI5p_gjnw", "Mackolik", "@mackolik", CATEGORY_SPORTS, "⚽ Spor", false, 32, null), new YouTubeCatalogChannel("UCR5wZcXtOUka8jTA57flzMg", "netd müzik", "@netdmuzik", CATEGORY_MUSIC, "🎵 Müzik & Eğlence", true), new YouTubeCatalogChannel("UCzZ1I1j--g9sFVB-6-1yzWw", "Poll Production", "@PollProduction", CATEGORY_MUSIC, "🎵 Müzik & Eğlence", false, 32, null), new YouTubeCatalogChannel("UCazM5oX41f0eDAcb4N63l-w", "MuzikPlay", "@MuzikPlay", CATEGORY_MUSIC, "🎵 Müzik & Eğlence", false, 32, null), new YouTubeCatalogChannel("UCSJ4gkVC6NrvII8umztf0Ow", "Lofi Girl", "@LofiGirl", CATEGORY_MUSIC, "🎵 Müzik & Eğlence", false, 32, null)});
    public static final int $stable = 8;

    private YouTubeLibraryManager() {
    }

    /* JADX INFO: compiled from: YouTubeLibraryManager.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J#\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;", "", "fetchedAt", "", "videos", "", "Lcom/gunes/tv/YouTubeFeedVideo;", "<init>", "(JLjava/util/List;)V", "getFetchedAt", "()J", "getVideos", "()Ljava/util/List;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class CachedFeed {
        private final long fetchedAt;
        private final List<YouTubeFeedVideo> videos;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ CachedFeed copy$default(CachedFeed cachedFeed, long j, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                j = cachedFeed.fetchedAt;
            }
            if ((i & 2) != 0) {
                list = cachedFeed.videos;
            }
            return cachedFeed.copy(j, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getFetchedAt() {
            return this.fetchedAt;
        }

        public final List<YouTubeFeedVideo> component2() {
            return this.videos;
        }

        public final CachedFeed copy(long fetchedAt, List<YouTubeFeedVideo> videos) {
            Intrinsics.checkNotNullParameter(videos, "videos");
            return new CachedFeed(fetchedAt, videos);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CachedFeed)) {
                return false;
            }
            CachedFeed cachedFeed = (CachedFeed) other;
            return this.fetchedAt == cachedFeed.fetchedAt && Intrinsics.areEqual(this.videos, cachedFeed.videos);
        }

        public int hashCode() {
            return (Long.hashCode(this.fetchedAt) * 31) + this.videos.hashCode();
        }

        public String toString() {
            return "CachedFeed(fetchedAt=" + this.fetchedAt + ", videos=" + this.videos + ")";
        }

        public CachedFeed(long j, List<YouTubeFeedVideo> videos) {
            Intrinsics.checkNotNullParameter(videos, "videos");
            this.fetchedAt = j;
            this.videos = videos;
        }

        public final long getFetchedAt() {
            return this.fetchedAt;
        }

        public final List<YouTubeFeedVideo> getVideos() {
            return this.videos;
        }
    }

    public final List<YouTubeCatalogCategory> getDISCOVER_CATEGORIES() {
        return DISCOVER_CATEGORIES;
    }

    public final List<YouTubeCatalogChannel> getCATALOG_CHANNELS() {
        return CATALOG_CHANNELS;
    }

    public final List<Pair<String, String>> getQUICK_ADD_CHANNEL_SUGGESTIONS() {
        List<YouTubeCatalogChannel> list = CATALOG_CHANNELS;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (YouTubeCatalogChannel youTubeCatalogChannel : list) {
            arrayList.add(TuplesKt.to(youTubeCatalogChannel.getName(), youTubeCatalogChannel.getHandle()));
        }
        return arrayList;
    }

    public final List<YouTubeCatalogChannel> getChannelsForDiscoverCategory(String categoryId) {
        Intrinsics.checkNotNullParameter(categoryId, "categoryId");
        if (Intrinsics.areEqual(categoryId, CATEGORY_TRENDING)) {
            List<YouTubeCatalogChannel> list = CATALOG_CHANNELS;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                if (((YouTubeCatalogChannel) obj).isTrendingHighlight()) {
                    arrayList.add(obj);
                }
            }
            return arrayList;
        }
        List<YouTubeCatalogChannel> list2 = CATALOG_CHANNELS;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : list2) {
            if (Intrinsics.areEqual(((YouTubeCatalogChannel) obj2).getCategoryId(), categoryId)) {
                arrayList2.add(obj2);
            }
        }
        return arrayList2;
    }

    public final synchronized void saveProgress(Context context, String videoId, String title, String channelName, float positionSec, float durationSec) {
        Object next;
        float f;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(videoId);
        if (strExtractVideoId == null) {
            strExtractVideoId = StringsKt.trim((CharSequence) videoId).toString();
        }
        final String str = strExtractVideoId;
        if (str.length() != 11) {
            return;
        }
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNull(applicationContext);
        List<YouTubeHistoryEntry> mutableList = CollectionsKt.toMutableList((Collection) getRecentHistory(applicationContext));
        Iterator<T> it = mutableList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((YouTubeHistoryEntry) next).getVideoId(), str));
        YouTubeHistoryEntry youTubeHistoryEntry = (YouTubeHistoryEntry) next;
        CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.YouTubeLibraryManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(YouTubeLibraryManager.saveProgress$lambda$1(str, (YouTubeHistoryEntry) obj));
            }
        });
        String string = StringsKt.trim((CharSequence) title).toString();
        if (StringsKt.isBlank(string)) {
            String title2 = youTubeHistoryEntry != null ? youTubeHistoryEntry.getTitle() : null;
            if (title2 == null) {
                title2 = "";
            }
            String str2 = title2;
            if (StringsKt.isBlank(str2)) {
                str2 = "YouTube Video";
            }
            string = str2;
        }
        String str3 = string;
        String string2 = StringsKt.trim((CharSequence) channelName).toString();
        if (StringsKt.isBlank(string2)) {
            String channelName2 = youTubeHistoryEntry != null ? youTubeHistoryEntry.getChannelName() : null;
            string2 = channelName2 == null ? "" : channelName2;
        }
        String str4 = string2;
        if (durationSec > 1.0f) {
            f = durationSec;
        } else if (youTubeHistoryEntry != null) {
            durationSec = youTubeHistoryEntry.getDurationSec();
            f = durationSec;
        } else {
            f = 0.0f;
        }
        float fCoerceAtLeast = RangesKt.coerceAtLeast(positionSec, 0.0f);
        if (f > 1.0f) {
            fCoerceAtLeast = RangesKt.coerceAtMost(fCoerceAtLeast, f);
        }
        mutableList.add(0, new YouTubeHistoryEntry(str, str3, str4, fCoerceAtLeast, f, System.currentTimeMillis()));
        if (mutableList.size() > 40) {
            mutableList.subList(40, mutableList.size()).clear();
        }
        persistHistory(applicationContext, mutableList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveProgress$lambda$1(String str, YouTubeHistoryEntry it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getVideoId(), str);
    }

    public final float getResumePositionSec(Context context, String videoId) {
        Object next;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(videoId);
        if (strExtractVideoId == null) {
            strExtractVideoId = StringsKt.trim((CharSequence) videoId).toString();
        }
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        Iterator<T> it = getRecentHistory(applicationContext).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((YouTubeHistoryEntry) next).getVideoId(), strExtractVideoId));
        YouTubeHistoryEntry youTubeHistoryEntry = (YouTubeHistoryEntry) next;
        if (youTubeHistoryEntry != null && youTubeHistoryEntry.isInProgress()) {
            return youTubeHistoryEntry.getLastPositionSec();
        }
        return 0.0f;
    }

    public final List<YouTubeHistoryEntry> getContinueWatching(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        List<YouTubeHistoryEntry> recentHistory = getRecentHistory(applicationContext);
        ArrayList arrayList = new ArrayList();
        for (Object obj : recentHistory) {
            if (((YouTubeHistoryEntry) obj).isInProgress()) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    public final List<YouTubeHistoryEntry> getRecentHistory(Context context) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        String string = context.getApplicationContext().getSharedPreferences(PREFS_NAME, 0).getString(KEY_HISTORY_JSON, null);
        if (string == null) {
            return CollectionsKt.emptyList();
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubeLibraryManager youTubeLibraryManager = this;
            JSONArray jSONArray = new JSONArray(string);
            ArrayList arrayList = new ArrayList(jSONArray.length());
            int length = jSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    String strOptString = jSONObjectOptJSONObject.optString("videoId", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                    String string2 = StringsKt.trim((CharSequence) strOptString).toString();
                    if (string2.length() == 11) {
                        String strOptString2 = jSONObjectOptJSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "YouTube Video");
                        Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                        String strOptString3 = jSONObjectOptJSONObject.optString("channelName", "");
                        Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                        arrayList.add(new YouTubeHistoryEntry(string2, strOptString2, strOptString3, (float) jSONObjectOptJSONObject.optDouble("lastPositionSec", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE), (float) jSONObjectOptJSONObject.optDouble("durationSec", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE), jSONObjectOptJSONObject.optLong("updatedAt", 0L)));
                    }
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.YouTubeLibraryManager$getRecentHistory$lambda$0$$inlined$sortedByDescending$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((YouTubeHistoryEntry) t2).getUpdatedAt()), Long.valueOf(((YouTubeHistoryEntry) t).getUpdatedAt()));
                }
            }));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList = CollectionsKt.emptyList();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = listEmptyList;
        }
        return (List) objM11376constructorimpl;
    }

    public final synchronized void removeHistoryItem(Context context, String videoId) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNull(applicationContext);
        List<YouTubeHistoryEntry> recentHistory = getRecentHistory(applicationContext);
        ArrayList arrayList = new ArrayList();
        for (Object obj : recentHistory) {
            if (!Intrinsics.areEqual(((YouTubeHistoryEntry) obj).getVideoId(), videoId)) {
                arrayList.add(obj);
            }
        }
        persistHistory(applicationContext, arrayList);
    }

    public final synchronized void clearHistory(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        persistHistory(applicationContext, CollectionsKt.emptyList());
    }

    private final void persistHistory(Context context, List<YouTubeHistoryEntry> items) throws JSONException {
        JSONArray jSONArray = new JSONArray();
        for (YouTubeHistoryEntry youTubeHistoryEntry : items) {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("videoId", youTubeHistoryEntry.getVideoId());
            jSONObject.put(TvContractCompat.ProgramColumns.COLUMN_TITLE, youTubeHistoryEntry.getTitle());
            jSONObject.put("channelName", youTubeHistoryEntry.getChannelName());
            jSONObject.put("lastPositionSec", youTubeHistoryEntry.getLastPositionSec());
            jSONObject.put("durationSec", youTubeHistoryEntry.getDurationSec());
            jSONObject.put("updatedAt", youTubeHistoryEntry.getUpdatedAt());
            jSONArray.put(jSONObject);
        }
        context.getSharedPreferences(PREFS_NAME, 0).edit().putString(KEY_HISTORY_JSON, jSONArray.toString()).apply();
    }

    public final List<YouTubeSavedChannel> getSavedChannels(Context context) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        String string = context.getApplicationContext().getSharedPreferences(PREFS_NAME, 0).getString(KEY_CHANNELS_JSON, null);
        if (string == null) {
            return CollectionsKt.emptyList();
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubeLibraryManager youTubeLibraryManager = this;
            JSONArray jSONArray = new JSONArray(string);
            ArrayList arrayList = new ArrayList(jSONArray.length());
            int length = jSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    String strOptString = jSONObjectOptJSONObject.optString("channelId", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                    String string2 = StringsKt.trim((CharSequence) strOptString).toString();
                    String strOptString2 = jSONObjectOptJSONObject.optString("name", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                    String string3 = StringsKt.trim((CharSequence) strOptString2).toString();
                    if (StringsKt.startsWith$default(string2, "UC", false, 2, (Object) null) && string2.length() >= 20) {
                        String str = string3;
                        if (StringsKt.isBlank(str)) {
                            str = string2;
                        }
                        arrayList.add(new YouTubeSavedChannel(string2, str, jSONObjectOptJSONObject.optLong("addedAt", 0L)));
                    }
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(arrayList);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList = CollectionsKt.emptyList();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = listEmptyList;
        }
        return (List) objM11376constructorimpl;
    }

    public final boolean isChannelSaved(Context context, String channelId) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        List<YouTubeSavedChannel> savedChannels = getSavedChannels(context);
        if ((savedChannels instanceof Collection) && savedChannels.isEmpty()) {
            return false;
        }
        Iterator<T> it = savedChannels.iterator();
        while (it.hasNext()) {
            if (Intrinsics.areEqual(((YouTubeSavedChannel) it.next()).getChannelId(), channelId)) {
                return true;
            }
        }
        return false;
    }

    public final synchronized boolean toggleChannelSubscription(Context context, String channelId, String channelName) {
        boolean z;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        if (isChannelSaved(context, channelId)) {
            removeChannel(context, channelId);
            z = false;
        } else {
            addChannel(context, new YouTubeSavedChannel(channelId, channelName, 0L, 4, null));
            z = true;
        }
        return z;
    }

    public final synchronized void addChannel(Context context, final YouTubeSavedChannel channel) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(channel, "channel");
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNull(applicationContext);
        List<YouTubeSavedChannel> mutableList = CollectionsKt.toMutableList((Collection) getSavedChannels(applicationContext));
        CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.YouTubeLibraryManager$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(YouTubeLibraryManager.addChannel$lambda$0(channel, (YouTubeSavedChannel) obj));
            }
        });
        mutableList.add(0, channel);
        persistChannels(applicationContext, mutableList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean addChannel$lambda$0(YouTubeSavedChannel youTubeSavedChannel, YouTubeSavedChannel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getChannelId(), youTubeSavedChannel.getChannelId());
    }

    public final synchronized void removeChannel(Context context, String channelId) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNull(applicationContext);
        List<YouTubeSavedChannel> savedChannels = getSavedChannels(applicationContext);
        ArrayList arrayList = new ArrayList();
        for (Object obj : savedChannels) {
            if (!Intrinsics.areEqual(((YouTubeSavedChannel) obj).getChannelId(), channelId)) {
                arrayList.add(obj);
            }
        }
        persistChannels(applicationContext, arrayList);
    }

    private final void persistChannels(Context context, List<YouTubeSavedChannel> items) throws JSONException {
        JSONArray jSONArray = new JSONArray();
        for (YouTubeSavedChannel youTubeSavedChannel : items) {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("channelId", youTubeSavedChannel.getChannelId());
            jSONObject.put("name", youTubeSavedChannel.getName());
            jSONObject.put("addedAt", youTubeSavedChannel.getAddedAt());
            jSONArray.put(jSONObject);
        }
        context.getSharedPreferences(PREFS_NAME, 0).edit().putString(KEY_CHANNELS_JSON, jSONArray.toString()).apply();
    }

    public final YouTubeHubSearchResult searchInCatalogAndFeeds(Context context, String rawQuery) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(rawQuery, "rawQuery");
        String string = StringsKt.trim((CharSequence) rawQuery).toString();
        if (StringsKt.isBlank(string)) {
            return new YouTubeHubSearchResult("", CollectionsKt.emptyList(), CollectionsKt.emptyList());
        }
        String strNormalizeForSearch = normalizeForSearch(string);
        List<YouTubeSavedChannel> savedChannels = getSavedChannels(context);
        List<YouTubeCatalogChannel> list = CATALOG_CHANNELS;
        ArrayList arrayList = new ArrayList(list.size() + savedChannels.size());
        arrayList.addAll(list);
        for (YouTubeSavedChannel youTubeSavedChannel : savedChannels) {
            ArrayList arrayList2 = arrayList;
            if (!(arrayList2 instanceof Collection) || !arrayList2.isEmpty()) {
                Iterator it = arrayList2.iterator();
                do {
                    if (it.hasNext()) {
                    }
                } while (!Intrinsics.areEqual(((YouTubeCatalogChannel) it.next()).getChannelId(), youTubeSavedChannel.getChannelId()));
            }
            arrayList.add(new YouTubeCatalogChannel(youTubeSavedChannel.getChannelId(), youTubeSavedChannel.getName(), "@" + StringsKt.replace$default(youTubeSavedChannel.getName(), " ", "", false, 4, (Object) null), CATEGORY_TRENDING, "⭐ Aboneliklerim", false, 32, null));
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList) {
            YouTubeCatalogChannel youTubeCatalogChannel = (YouTubeCatalogChannel) obj;
            YouTubeLibraryManager youTubeLibraryManager = INSTANCE;
            String str = strNormalizeForSearch;
            if (StringsKt.contains$default((CharSequence) youTubeLibraryManager.normalizeForSearch(youTubeCatalogChannel.getName()), (CharSequence) str, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) youTubeLibraryManager.normalizeForSearch(youTubeCatalogChannel.getHandle()), (CharSequence) str, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) youTubeLibraryManager.normalizeForSearch(youTubeCatalogChannel.getCategoryTitle()), (CharSequence) str, false, 2, (Object) null)) {
                arrayList3.add(obj);
            }
        }
        ArrayList arrayList4 = arrayList3;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Collection<CachedFeed> collectionValues = rssFeedCache.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        Iterator<T> it2 = collectionValues.iterator();
        while (it2.hasNext()) {
            for (YouTubeFeedVideo youTubeFeedVideo : ((CachedFeed) it2.next()).getVideos()) {
                YouTubeLibraryManager youTubeLibraryManager2 = INSTANCE;
                String str2 = strNormalizeForSearch;
                if (StringsKt.contains$default((CharSequence) youTubeLibraryManager2.normalizeForSearch(youTubeFeedVideo.getTitle()), (CharSequence) str2, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) youTubeLibraryManager2.normalizeForSearch(youTubeFeedVideo.getChannelName()), (CharSequence) str2, false, 2, (Object) null)) {
                    linkedHashMap.putIfAbsent(youTubeFeedVideo.getVideoId(), youTubeFeedVideo);
                }
            }
        }
        for (YouTubeHistoryEntry youTubeHistoryEntry : getRecentHistory(context)) {
            YouTubeLibraryManager youTubeLibraryManager3 = INSTANCE;
            String str3 = strNormalizeForSearch;
            if (StringsKt.contains$default((CharSequence) youTubeLibraryManager3.normalizeForSearch(youTubeHistoryEntry.getTitle()), (CharSequence) str3, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) youTubeLibraryManager3.normalizeForSearch(youTubeHistoryEntry.getChannelName()), (CharSequence) str3, false, 2, (Object) null)) {
                linkedHashMap.putIfAbsent(youTubeHistoryEntry.getVideoId(), new YouTubeFeedVideo(youTubeHistoryEntry.getVideoId(), youTubeHistoryEntry.getTitle(), youTubeHistoryEntry.getChannelName(), "", "", youTubeHistoryEntry.getUpdatedAt()));
            }
        }
        Collection collectionValues2 = linkedHashMap.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues2, "<get-values>(...)");
        return new YouTubeHubSearchResult(string, CollectionsKt.take(CollectionsKt.sortedWith(collectionValues2, new Comparator() { // from class: com.gunes.tv.YouTubeLibraryManager$searchInCatalogAndFeeds$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((YouTubeFeedVideo) t2).getPublishedEpochMs()), Long.valueOf(((YouTubeFeedVideo) t).getPublishedEpochMs()));
            }
        }), 30), arrayList4);
    }

    private final String normalizeForSearch(String text) {
        String lowerCase = text.toLowerCase(new Locale("tr", "TR"));
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(lowerCase, (char) 305, 'i', false, 4, (Object) null), (char) 287, 'g', false, 4, (Object) null), (char) 252, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null), (char) 351, 's', false, 4, (Object) null), (char) 246, 'o', false, 4, (Object) null), (char) 231, 'c', false, 4, (Object) null), (char) 226, 'a', false, 4, (Object) null), (char) 238, 'i', false, 4, (Object) null), (char) 251, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:47:0x00e8  */
    public final YouTubeSavedChannel resolveChannelFromInput(String rawInput) throws Throwable {
        Object next;
        String str;
        List<String> groupValues;
        String str2;
        String str3;
        List<String> groupValues2;
        String str4;
        String strReplace$default;
        String strReplace$default2;
        String strReplace$default3;
        String strReplace$default4;
        List<String> groupValues3;
        String str5;
        String channelName;
        List<String> groupValues4;
        YouTubeCatalogChannel youTubeCatalogChannel;
        Intrinsics.checkNotNullParameter(rawInput, "rawInput");
        String string = StringsKt.trim((CharSequence) rawInput).toString();
        String str6 = string;
        String string2 = null;
        if (StringsKt.isBlank(str6)) {
            return null;
        }
        Iterator<T> it = CATALOG_CHANNELS.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            youTubeCatalogChannel = (YouTubeCatalogChannel) next;
            if (StringsKt.equals(youTubeCatalogChannel.getChannelId(), string, true) || StringsKt.equals(youTubeCatalogChannel.getHandle(), string, true) || StringsKt.equals(StringsKt.removePrefix(youTubeCatalogChannel.getHandle(), (CharSequence) "@"), StringsKt.removePrefix(string, (CharSequence) "@"), true)) {
                break;
            }
        } while (!StringsKt.equals(youTubeCatalogChannel.getName(), string, true));
        YouTubeCatalogChannel youTubeCatalogChannel2 = (YouTubeCatalogChannel) next;
        if (youTubeCatalogChannel2 != null) {
            return new YouTubeSavedChannel(youTubeCatalogChannel2.getChannelId(), youTubeCatalogChannel2.getName(), 0L, 4, null);
        }
        Regex regex = new Regex("^(UC[a-zA-Z0-9_-]{22})$");
        Regex regex2 = new Regex("youtube\\.com/channel/(UC[a-zA-Z0-9_-]{22})", RegexOption.IGNORE_CASE);
        MatchResult matchResultFind$default = Regex.find$default(regex, str6, 0, 2, null);
        if (matchResultFind$default == null || (groupValues4 = matchResultFind$default.getGroupValues()) == null || (str = groupValues4.get(1)) == null) {
            MatchResult matchResultFind$default2 = Regex.find$default(regex2, str6, 0, 2, null);
            if (matchResultFind$default2 == null || (groupValues = matchResultFind$default2.getGroupValues()) == null) {
                str = null;
            } else {
                String str7 = groupValues.get(1);
                str = str7;
            }
        } else {
            str = str7;
        }
        if (str != null) {
            YouTubeFeedVideo youTubeFeedVideo = (YouTubeFeedVideo) CollectionsKt.firstOrNull((List) fetchChannelFeedRss(str, false));
            if (youTubeFeedVideo == null || (channelName = youTubeFeedVideo.getChannelName()) == null) {
                str5 = str;
            } else {
                string2 = StringsKt.isBlank(channelName) ? null : channelName;
                if (string2 == null) {
                    str5 = str;
                } else {
                    str5 = string2;
                }
            }
            return new YouTubeSavedChannel(str, str5, 0L, 4, null);
        }
        if (StringsKt.startsWith(string, "http://", true) || StringsKt.startsWith(string, "https://", true)) {
            str2 = string;
        } else if (StringsKt.startsWith$default(string, "@", false, 2, (Object) null)) {
            str2 = "https://www.youtube.com/" + string;
        } else {
            str2 = "https://www.youtube.com/@" + StringsKt.replace$default(string, " ", "", false, 4, (Object) null);
        }
        String strHttpGetText = httpGetText(str2, 524288);
        if (strHttpGetText == null) {
            return null;
        }
        Iterator it2 = CollectionsKt.listOf((Object[]) new Regex[]{new Regex("<meta\\s+itemprop=\"identifier\"\\s+content=\"(UC[a-zA-Z0-9_-]{22})\""), new Regex("channel_id=(UC[a-zA-Z0-9_-]{22})"), new Regex("\"externalId\"\\s*:\\s*\"(UC[a-zA-Z0-9_-]{22})\""), new Regex("\\\\x22externalId\\\\x22\\s*:\\s*\\\\x22(UC[a-zA-Z0-9_-]{22})\\\\x22"), new Regex("\"browseId\"\\s*:\\s*\"(UC[a-zA-Z0-9_-]{22})\""), new Regex("\\\\x22browseId\\\\x22\\s*:\\s*\\\\x22(UC[a-zA-Z0-9_-]{22})\\\\x22"), new Regex("(UC[a-zA-Z0-9_-]{22})")}).iterator();
        while (true) {
            if (!it2.hasNext()) {
                str3 = null;
                break;
            }
            MatchResult matchResultFind$default3 = Regex.find$default((Regex) it2.next(), strHttpGetText, 0, 2, null);
            String str8 = (matchResultFind$default3 == null || (groupValues3 = matchResultFind$default3.getGroupValues()) == null) ? null : groupValues3.get(1);
            if (str8 != null) {
                str3 = str8;
                break;
            }
        }
        if (str3 == null) {
            return null;
        }
        YouTubeFeedVideo youTubeFeedVideo2 = (YouTubeFeedVideo) CollectionsKt.firstOrNull((List) fetchChannelFeedRss(str3, false));
        String channelName2 = youTubeFeedVideo2 != null ? youTubeFeedVideo2.getChannelName() : null;
        if (channelName2 == null) {
            channelName2 = "";
        }
        String string3 = StringsKt.trim((CharSequence) channelName2).toString();
        if (!StringsKt.isBlank(string3)) {
            return new YouTubeSavedChannel(str3, string3, 0L, 4, null);
        }
        String str9 = strHttpGetText;
        MatchResult matchResultFind$default4 = Regex.find$default(new Regex("<meta\\s+property=\"og:title\"\\s+content=\"([^\"]+)\""), str9, 0, 2, null);
        if (matchResultFind$default4 == null) {
            matchResultFind$default4 = Regex.find$default(new Regex("<title>([^<]+)</title>"), str9, 0, 2, null);
        }
        if (matchResultFind$default4 != null && (groupValues2 = matchResultFind$default4.getGroupValues()) != null && (str4 = groupValues2.get(1)) != null && (strReplace$default = StringsKt.replace$default(str4, " - YouTube", "", false, 4, (Object) null)) != null && (strReplace$default2 = StringsKt.replace$default(strReplace$default, "&amp;", "&", false, 4, (Object) null)) != null && (strReplace$default3 = StringsKt.replace$default(strReplace$default2, "&quot;", "\"", false, 4, (Object) null)) != null && (strReplace$default4 = StringsKt.replace$default(strReplace$default3, "&#39;", "'", false, 4, (Object) null)) != null) {
            string2 = StringsKt.trim((CharSequence) strReplace$default4).toString();
        }
        String str10 = string2 != null ? string2 : "";
        if (!StringsKt.isBlank(str10)) {
            string = str10;
        }
        return new YouTubeSavedChannel(str3, string, 0L, 4, null);
    }

    public static /* synthetic */ List fetchChannelFeedRss$default(YouTubeLibraryManager youTubeLibraryManager, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return youTubeLibraryManager.fetchChannelFeedRss(str, z);
    }

    public final List<YouTubeFeedVideo> fetchChannelFeedRss(String channelId, boolean forceRefresh) throws Throwable {
        CachedFeed cachedFeed;
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (!forceRefresh && (cachedFeed = rssFeedCache.get(channelId)) != null && jCurrentTimeMillis - cachedFeed.getFetchedAt() < 600000) {
            return cachedFeed.getVideos();
        }
        String strHttpGetText = httpGetText("https://www.youtube.com/feeds/videos.xml?channel_id=" + channelId, 262144);
        if (strHttpGetText == null) {
            CachedFeed cachedFeed2 = rssFeedCache.get(channelId);
            List<YouTubeFeedVideo> videos = cachedFeed2 != null ? cachedFeed2.getVideos() : null;
            return videos == null ? CollectionsKt.emptyList() : videos;
        }
        List<YouTubeFeedVideo> youTubeRssXml = parseYouTubeRssXml(strHttpGetText, channelId);
        if (!youTubeRssXml.isEmpty()) {
            rssFeedCache.put(channelId, new CachedFeed(jCurrentTimeMillis, youTubeRssXml));
        }
        return youTubeRssXml;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final List<YouTubeFeedVideo> parseYouTubeRssXml(String xml, String fallbackChannelId) {
        Object objM11376constructorimpl;
        ArrayList arrayList = new ArrayList();
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubeLibraryManager youTubeLibraryManager = this;
            XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
            xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
            xmlPullParserNewPullParser.setInput(new StringReader(xml));
            boolean z = false;
            boolean z2 = false;
            String string = "";
            String string2 = string;
            String string3 = string2;
            String str = string3;
            String str2 = str;
            for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                if (eventType == 2) {
                    String name = xmlPullParserNewPullParser.getName();
                    if (name == null) {
                        name = "";
                    }
                    switch (name.hashCode()) {
                        case -1406328437:
                            if (name.equals(TvContractCompat.PreviewProgramColumns.COLUMN_AUTHOR)) {
                                z2 = true;
                            }
                            break;
                        case 3373707:
                            if (name.equals("name")) {
                                String strNextText = xmlPullParserNewPullParser.nextText();
                                Intrinsics.checkNotNullExpressionValue(strNextText, "nextText(...)");
                                String string4 = StringsKt.trim((CharSequence) strNextText).toString();
                                if (z && z2) {
                                    str2 = string4;
                                } else if (!z && z2 && str.length() == 0) {
                                    str = string4;
                                }
                            }
                            break;
                        case 96667762:
                            if (name.equals("entry")) {
                                string = "";
                                string2 = string;
                                string3 = string2;
                                str2 = string3;
                                z = true;
                            }
                            break;
                        case 110371416:
                            if (name.equals(TvContractCompat.ProgramColumns.COLUMN_TITLE) && z && string.length() == 0) {
                                String strNextText2 = xmlPullParserNewPullParser.nextText();
                                Intrinsics.checkNotNullExpressionValue(strNextText2, "nextText(...)");
                                string = StringsKt.trim((CharSequence) strNextText2).toString();
                            }
                            break;
                        case 1236916631:
                            if (name.equals("yt:videoId") && z) {
                                String strNextText3 = xmlPullParserNewPullParser.nextText();
                                Intrinsics.checkNotNullExpressionValue(strNextText3, "nextText(...)");
                                string2 = StringsKt.trim((CharSequence) strNextText3).toString();
                            }
                            break;
                        case 1447404014:
                            if (name.equals("published") && z) {
                                String strNextText4 = xmlPullParserNewPullParser.nextText();
                                Intrinsics.checkNotNullExpressionValue(strNextText4, "nextText(...)");
                                string3 = StringsKt.trim((CharSequence) strNextText4).toString();
                            }
                            break;
                    }
                } else if (eventType == 3) {
                    String name2 = xmlPullParserNewPullParser.getName();
                    if (name2 == null) {
                        name2 = "";
                    }
                    if (Intrinsics.areEqual(name2, TvContractCompat.PreviewProgramColumns.COLUMN_AUTHOR)) {
                        z2 = false;
                    } else if (Intrinsics.areEqual(name2, "entry") && z) {
                        if (string2.length() == 11) {
                            String str3 = string;
                            if (StringsKt.isBlank(str3)) {
                                str3 = "YouTube Video";
                            }
                            String str4 = str3;
                            String str5 = str2;
                            if (StringsKt.isBlank(str5)) {
                                str5 = str;
                            }
                            arrayList.add(new YouTubeFeedVideo(string2, str4, str5, fallbackChannelId, string3, 0L, 32, null));
                        }
                        z = false;
                    }
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "YouTube RSS ayrıştırma hatası (" + fallbackChannelId + "): " + thM11379exceptionOrNullimpl.getMessage());
        }
        return CollectionsKt.take(arrayList, 15);
    }

    public final long parseIsoTimestampMs(String iso) {
        Object objM11376constructorimpl;
        String str;
        Intrinsics.checkNotNullParameter(iso, "iso");
        String string = StringsKt.trim((CharSequence) iso).toString();
        if (string.length() == 0) {
            return 0L;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            YouTubeLibraryManager youTubeLibraryManager = this;
            if (StringsKt.endsWith$default(string, "Z", false, 2, (Object) null)) {
                string = StringsKt.removeSuffix(string, (CharSequence) "Z") + "+0000";
            } else if (string.length() >= 6 && ((string.charAt(string.length() - 6) == '+' || string.charAt(string.length() - 6) == '-') && string.charAt(string.length() - 3) == ':')) {
                String strSubstring = string.substring(0, string.length() - 3);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                String strSubstring2 = string.substring(string.length() - 2);
                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                string = strSubstring + strSubstring2;
            }
            if (StringsKt.contains$default((CharSequence) string, (CharSequence) ".", false, 2, (Object) null)) {
                str = "yyyy-MM-dd'T'HH:mm:ss.SSSZ";
            } else {
                str = "yyyy-MM-dd'T'HH:mm:ssZ";
            }
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat(str, Locale.US);
            simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
            Date date = simpleDateFormat.parse(string);
            objM11376constructorimpl = Result.m11376constructorimpl(Long.valueOf(date != null ? date.getTime() : 0L));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = 0L;
        }
        return ((Number) objM11376constructorimpl).longValue();
    }

    public final String formatRelativePublishTime(long epochMs) {
        if (epochMs <= 0) {
            return "";
        }
        long jCoerceAtLeast = RangesKt.coerceAtLeast(System.currentTimeMillis() - epochMs, 0L);
        long j = jCoerceAtLeast / 60000;
        long j2 = jCoerceAtLeast / 3600000;
        long j3 = jCoerceAtLeast / CalendarModelKt.MillisecondsIn24Hours;
        if (j < 5) {
            return "Yeni • Az önce";
        }
        if (j < 60) {
            return "Yeni • " + j + " dk önce";
        }
        if (j2 < 24) {
            return j2 + " saat önce";
        }
        if (j3 == 1) {
            return "Dün";
        }
        if (j3 < 7) {
            return j3 + " gün önce";
        }
        if (j3 < 30) {
            return (j3 / ((long) 7)) + " hafta önce";
        }
        if (j3 < 365) {
            return (j3 / ((long) 30)) + " ay önce";
        }
        return (j3 / ((long) 365)) + " yıl önce";
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00a9  */
    /* JADX WARN: Not initialized variable reg: 1, insn: 0x00a6: MOVE (r0 I:??[OBJECT, ARRAY]) = (r1 I:??[OBJECT, ARRAY]), block:B:36:0x00a6 */
    private final String httpGetText(String urlStr, int maxBytes) throws Throwable {
        HttpURLConnection httpURLConnection;
        HttpURLConnection httpURLConnection2;
        HttpURLConnection httpURLConnection3 = null;
        try {
            try {
                URLConnection uRLConnectionOpenConnection = new URL(urlStr).openConnection();
                Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                httpURLConnection.setConnectTimeout(8000);
                httpURLConnection.setReadTimeout(8000);
                httpURLConnection.setInstanceFollowRedirects(true);
                httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 11) AppleWebKit/537.36 Chrome/120.0.0.0 Mobile Safari/537.36");
                httpURLConnection.setRequestProperty(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
                try {
                    int responseCode = httpURLConnection.getResponseCode();
                    if (200 <= responseCode && responseCode < 300) {
                        InputStream inputStream = httpURLConnection.getInputStream();
                        try {
                            InputStream inputStream2 = inputStream;
                            byte[] bArr = new byte[8192];
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                            int i = 0;
                            while (i < maxBytes) {
                                int i2 = inputStream2.read(bArr, 0, Math.min(8192, maxBytes - i));
                                if (i2 <= 0) {
                                    break;
                                }
                                byteArrayOutputStream.write(bArr, 0, i2);
                                i += i2;
                            }
                            String string = byteArrayOutputStream.toString("UTF-8");
                            CloseableKt.closeFinally(inputStream, null);
                            httpURLConnection.disconnect();
                            return string;
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(inputStream, th);
                                throw th2;
                            }
                        }
                    }
                    httpURLConnection.disconnect();
                    return null;
                } catch (Exception e) {
                    e = e;
                    Log.w(TAG, "HTTP isteği başarısız (" + urlStr + "): " + e.getMessage());
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
            } catch (Throwable th3) {
                th = th3;
                httpURLConnection3 = httpURLConnection2;
                if (httpURLConnection3 != null) {
                    httpURLConnection3.disconnect();
                }
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            httpURLConnection = null;
        } catch (Throwable th4) {
            th = th4;
            if (httpURLConnection3 != null) {
                httpURLConnection3.disconnect();
            }
            throw th;
        }
    }
}
