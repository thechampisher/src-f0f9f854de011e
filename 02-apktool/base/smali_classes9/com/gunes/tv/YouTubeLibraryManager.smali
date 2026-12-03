.class public final Lcom/gunes/tv/YouTubeLibraryManager;
.super Ljava/lang/Object;
.source "YouTubeLibraryManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubeLibraryManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubeLibraryManager.kt\ncom/gunes/tv/YouTubeLibraryManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,674:1\n1563#2:675\n1634#2,3:676\n774#2:679\n865#2,2:680\n774#2:682\n865#2,2:683\n295#2,2:685\n295#2,2:688\n774#2:690\n865#2,2:691\n1068#2:693\n827#2:694\n855#2,2:695\n1869#2,2:697\n1761#2,3:699\n827#2:702\n855#2,2:703\n1869#2,2:705\n2746#2,3:707\n774#2:710\n865#2,2:711\n1869#2:713\n1869#2,2:714\n1870#2:716\n1869#2,2:717\n1068#2:719\n295#2,2:720\n1#3:687\n*S KotlinDebug\n*F\n+ 1 YouTubeLibraryManager.kt\ncom/gunes/tv/YouTubeLibraryManager\n*L\n167#1:675\n167#1:676,3\n171#1:679\n171#1:680,2\n173#1:682\n173#1:683,2\n193#1:685,2\n222#1:688,2\n229#1:690\n229#1:691,2\n253#1:693\n260#1:694\n260#1:695,2\n271#1:697,2\n308#1:699,3\n334#1:702\n334#1:703,2\n340#1:705,2\n370#1:707,3\n382#1:710\n382#1:711,2\n390#1:713\n391#1:714,2\n390#1:716\n399#1:717,2\n418#1:719\n450#1:720,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0084\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\r\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001SB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u00172\u0006\u0010\"\u001a\u00020\u0005J6\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u00052\u0006\u0010(\u001a\u00020\u00052\u0006\u0010)\u001a\u00020\u00052\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020+J\u0016\u0010-\u001a\u00020+2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u0005J\u0014\u0010.\u001a\u0008\u0012\u0004\u0012\u00020/0\u00172\u0006\u0010%\u001a\u00020&J\u0014\u00100\u001a\u0008\u0012\u0004\u0012\u00020/0\u00172\u0006\u0010%\u001a\u00020&J\u0016\u00101\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u0005J\u000e\u00102\u001a\u00020$2\u0006\u0010%\u001a\u00020&J\u001e\u00103\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u000c\u00104\u001a\u0008\u0012\u0004\u0012\u00020/0\u0017H\u0002J\u0014\u00105\u001a\u0008\u0012\u0004\u0012\u0002060\u00172\u0006\u0010%\u001a\u00020&J\u0016\u00107\u001a\u0002082\u0006\u0010%\u001a\u00020&2\u0006\u00109\u001a\u00020\u0005J\u001e\u0010:\u001a\u0002082\u0006\u0010%\u001a\u00020&2\u0006\u00109\u001a\u00020\u00052\u0006\u0010)\u001a\u00020\u0005J\u0016\u0010;\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010<\u001a\u000206J\u0016\u0010=\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u00109\u001a\u00020\u0005J\u001e\u0010>\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u000c\u00104\u001a\u0008\u0012\u0004\u0012\u0002060\u0017H\u0002J\u0016\u0010?\u001a\u00020@2\u0006\u0010%\u001a\u00020&2\u0006\u0010A\u001a\u00020\u0005J\u0010\u0010B\u001a\u00020\u00052\u0006\u0010C\u001a\u00020\u0005H\u0002J\u0010\u0010D\u001a\u0004\u0018\u0001062\u0006\u0010E\u001a\u00020\u0005J\u001e\u0010F\u001a\u0008\u0012\u0004\u0012\u00020G0\u00172\u0006\u00109\u001a\u00020\u00052\u0008\u0008\u0002\u0010H\u001a\u000208J\u001e\u0010I\u001a\u0008\u0012\u0004\u0012\u00020G0\u00172\u0006\u0010J\u001a\u00020\u00052\u0006\u0010K\u001a\u00020\u0005H\u0002J\u000e\u0010L\u001a\u00020\u000c2\u0006\u0010M\u001a\u00020\u0005J\u000e\u0010N\u001a\u00020\u00052\u0006\u0010O\u001a\u00020\u000cJ\u001a\u0010P\u001a\u0004\u0018\u00010\u00052\u0006\u0010Q\u001a\u00020\u00052\u0006\u0010R\u001a\u00020\nH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0017\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0017\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u0017\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001aR#\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001f0\u00178F\u00a2\u0006\u0006\u001a\u0004\u0008 \u0010\u001a\u00a8\u0006T"
    }
    d2 = {
        "Lcom/gunes/tv/YouTubeLibraryManager;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PREFS_NAME",
        "KEY_HISTORY_JSON",
        "KEY_CHANNELS_JSON",
        "MAX_HISTORY_ITEMS",
        "",
        "RSS_CACHE_TTL_MS",
        "",
        "CATEGORY_TRENDING",
        "CATEGORY_NEWS",
        "CATEGORY_TECH_SCIENCE",
        "CATEGORY_CULTURE_DOC",
        "CATEGORY_SPORTS",
        "CATEGORY_MUSIC",
        "rssFeedCache",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;",
        "DISCOVER_CATEGORIES",
        "",
        "Lcom/gunes/tv/YouTubeCatalogCategory;",
        "getDISCOVER_CATEGORIES",
        "()Ljava/util/List;",
        "CATALOG_CHANNELS",
        "Lcom/gunes/tv/YouTubeCatalogChannel;",
        "getCATALOG_CHANNELS",
        "QUICK_ADD_CHANNEL_SUGGESTIONS",
        "Lkotlin/Pair;",
        "getQUICK_ADD_CHANNEL_SUGGESTIONS",
        "getChannelsForDiscoverCategory",
        "categoryId",
        "saveProgress",
        "",
        "context",
        "Landroid/content/Context;",
        "videoId",
        "title",
        "channelName",
        "positionSec",
        "",
        "durationSec",
        "getResumePositionSec",
        "getContinueWatching",
        "Lcom/gunes/tv/YouTubeHistoryEntry;",
        "getRecentHistory",
        "removeHistoryItem",
        "clearHistory",
        "persistHistory",
        "items",
        "getSavedChannels",
        "Lcom/gunes/tv/YouTubeSavedChannel;",
        "isChannelSaved",
        "",
        "channelId",
        "toggleChannelSubscription",
        "addChannel",
        "channel",
        "removeChannel",
        "persistChannels",
        "searchInCatalogAndFeeds",
        "Lcom/gunes/tv/YouTubeHubSearchResult;",
        "rawQuery",
        "normalizeForSearch",
        "text",
        "resolveChannelFromInput",
        "rawInput",
        "fetchChannelFeedRss",
        "Lcom/gunes/tv/YouTubeFeedVideo;",
        "forceRefresh",
        "parseYouTubeRssXml",
        "xml",
        "fallbackChannelId",
        "parseIsoTimestampMs",
        "iso",
        "formatRelativePublishTime",
        "epochMs",
        "httpGetText",
        "urlStr",
        "maxBytes",
        "CachedFeed",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final CATALOG_CHANNELS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogChannel;",
            ">;"
        }
    .end annotation
.end field

.field public static final CATEGORY_CULTURE_DOC:Ljava/lang/String; = "culture_doc"

.field public static final CATEGORY_MUSIC:Ljava/lang/String; = "music"

.field public static final CATEGORY_NEWS:Ljava/lang/String; = "news"

.field public static final CATEGORY_SPORTS:Ljava/lang/String; = "sports"

.field public static final CATEGORY_TECH_SCIENCE:Ljava/lang/String; = "tech_science"

.field public static final CATEGORY_TRENDING:Ljava/lang/String; = "trending"

.field private static final DISCOVER_CATEGORIES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogCategory;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

.field private static final KEY_CHANNELS_JSON:Ljava/lang/String; = "yt_saved_channels_v1"

.field private static final KEY_HISTORY_JSON:Ljava/lang/String; = "yt_watch_history_v1"

.field private static final MAX_HISTORY_ITEMS:I = 0x28

.field public static final PREFS_NAME:Ljava/lang/String; = "youtube_library_prefs"

.field private static final RSS_CACHE_TTL_MS:J = 0x927c0L

.field private static final TAG:Ljava/lang/String; = "YouTubeLibrary"

.field private static final rssFeedCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$8vg1iz7bplLI0dRa7AtWObmWyc0(Ljava/lang/String;Lcom/gunes/tv/YouTubeHistoryEntry;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->saveProgress$lambda$1(Ljava/lang/String;Lcom/gunes/tv/YouTubeHistoryEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Xg_ghxgNVH5qCXPpDHlq3NNicvg(Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeSavedChannel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->addChannel$lambda$0(Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeSavedChannel;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 23

    new-instance v0, Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-direct {v0}, Lcom/gunes/tv/YouTubeLibraryManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    .line 110
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->rssFeedCache:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x6

    .line 113
    new-array v1, v0, [Lcom/gunes/tv/YouTubeCatalogCategory;

    new-instance v2, Lcom/gunes/tv/YouTubeCatalogCategory;

    const-string/jumbo v3, "trending"

    const-string/jumbo v4, "\ud83d\udd25 G\u00fcn\u00fcn Yeni Videolar\u0131"

    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/YouTubeCatalogCategory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 114
    new-instance v2, Lcom/gunes/tv/YouTubeCatalogCategory;

    const-string v4, "news"

    const-string/jumbo v5, "\ud83d\udcf0 Haber & G\u00fcndem"

    invoke-direct {v2, v4, v5}, Lcom/gunes/tv/YouTubeCatalogCategory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 115
    new-instance v2, Lcom/gunes/tv/YouTubeCatalogCategory;

    const-string/jumbo v5, "tech_science"

    const-string/jumbo v6, "\ud83d\udcbb Bilim & Teknoloji"

    invoke-direct {v2, v5, v6}, Lcom/gunes/tv/YouTubeCatalogCategory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x2

    aput-object v2, v1, v5

    .line 116
    new-instance v2, Lcom/gunes/tv/YouTubeCatalogCategory;

    const-string v6, "culture_doc"

    const-string/jumbo v7, "\ud83c\udfac K\u00fclt\u00fcr & Belgesel"

    invoke-direct {v2, v6, v7}, Lcom/gunes/tv/YouTubeCatalogCategory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x3

    aput-object v2, v1, v6

    .line 117
    new-instance v2, Lcom/gunes/tv/YouTubeCatalogCategory;

    const-string/jumbo v7, "sports"

    const-string/jumbo v8, "\u26bd Spor"

    invoke-direct {v2, v7, v8}, Lcom/gunes/tv/YouTubeCatalogCategory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x4

    aput-object v2, v1, v7

    .line 118
    new-instance v2, Lcom/gunes/tv/YouTubeCatalogCategory;

    const-string v8, "music"

    const-string/jumbo v9, "\ud83c\udfb5 M\u00fczik & E\u011flence"

    invoke-direct {v2, v8, v9}, Lcom/gunes/tv/YouTubeCatalogCategory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x5

    aput-object v2, v1, v8

    .line 112
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/gunes/tv/YouTubeLibraryManager;->DISCOVER_CATEGORIES:Ljava/util/List;

    const/16 v1, 0x1c

    .line 128
    new-array v1, v1, [Lcom/gunes/tv/YouTubeCatalogChannel;

    new-instance v9, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v14, "\ud83d\udcf0 Haber & G\u00fcndem"

    const/4 v15, 0x1

    const-string v10, "UCBgTP2LOFVPmq15W-RH-WXA"

    const-string v11, "TRT Haber"

    const-string v12, "@trthaber"

    const-string v13, "news"

    invoke-direct/range {v9 .. v15}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    aput-object v9, v1, v3

    .line 129
    new-instance v10, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v15, "\ud83d\udcf0 Haber & G\u00fcndem"

    const/16 v16, 0x1

    const-string v11, "UC9TDTjbOjFB9jADmPhSAPsw"

    const-string v12, "NTV"

    const-string v13, "@ntv"

    const-string v14, "news"

    invoke-direct/range {v10 .. v16}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    aput-object v10, v1, v4

    .line 130
    new-instance v11, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v18, 0x20

    const/16 v19, 0x0

    const-string v12, "UClGZC_r-sUcBdElAtDSrQ5g"

    const-string v13, "Habert\u00fcrk"

    const-string v14, "@haberturk"

    const-string v15, "news"

    const-string/jumbo v16, "\ud83d\udcf0 Haber & G\u00fcndem"

    const/16 v17, 0x0

    invoke-direct/range {v11 .. v19}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    aput-object v11, v1, v5

    .line 131
    new-instance v12, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v19, 0x20

    const/16 v20, 0x0

    const-string v13, "UCV6zcRug6Hqp1UX_FdyUeBg"

    const-string v14, "CNN T\u00dcRK"

    const-string v15, "@cnnturk"

    const-string v16, "news"

    const-string/jumbo v17, "\ud83d\udcf0 Haber & G\u00fcndem"

    const/16 v18, 0x0

    invoke-direct/range {v12 .. v20}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    aput-object v12, v1, v6

    .line 132
    new-instance v13, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v18, "\ud83d\udcf0 Haber & G\u00fcndem"

    const/16 v19, 0x1

    const-string v14, "UCpi_jv70749NkAmkdugyiPQ"

    const-string v15, "DW T\u00fcrk\u00e7e"

    const-string v16, "@dwturkce"

    const-string v17, "news"

    invoke-direct/range {v13 .. v19}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    aput-object v13, v1, v7

    .line 133
    new-instance v14, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v21, 0x20

    const/16 v22, 0x0

    const-string v15, "UCun2Dl8daN--PBivgQJZn_w"

    const-string v16, "T24"

    const-string v17, "@T24"

    const-string v18, "news"

    const-string/jumbo v19, "\ud83d\udcf0 Haber & G\u00fcndem"

    const/16 v20, 0x0

    invoke-direct/range {v14 .. v22}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    aput-object v14, v1, v8

    .line 136
    new-instance v15, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v20, "\ud83d\udcbb Bilim & Teknoloji"

    const/16 v21, 0x1

    const-string v16, "UCv6jcPwFujuTIwFQ11jt1Yw"

    const-string v17, "Bar\u0131\u015f \u00d6zcan"

    const-string v18, "@BarisOzcan"

    const-string/jumbo v19, "tech_science"

    invoke-direct/range {v15 .. v21}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    aput-object v15, v1, v0

    .line 137
    new-instance v2, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v7, "\ud83d\udcbb Bilim & Teknoloji"

    const/4 v8, 0x1

    const-string v3, "UCatnasFAiXUvWwH8NlSdd3A"

    const-string v4, "Evrim A\u011fac\u0131"

    const-string v5, "@evrimagaci"

    const-string/jumbo v6, "tech_science"

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v0, 0x7

    aput-object v2, v1, v0

    .line 138
    new-instance v3, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v8, "\ud83d\udcbb Bilim & Teknoloji"

    const/4 v9, 0x1

    const-string v4, "UCzNu79N8Lq1wUY52MkhWKSA"

    const-string v5, "ShiftDelete.Net"

    const-string v6, "@shiftdeletenet"

    const-string/jumbo v7, "tech_science"

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v0, 0x8

    aput-object v3, v1, v0

    .line 139
    new-instance v4, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v9, "\ud83d\udcbb Bilim & Teknoloji"

    const/4 v10, 0x1

    const-string v5, "UCIw9uiVhJtpzkyQLOOpbjrg"

    const-string v6, "Webtekno"

    const-string v7, "@webtekno"

    const-string/jumbo v8, "tech_science"

    invoke-direct/range {v4 .. v10}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v2, 0x9

    aput-object v4, v1, v2

    .line 140
    new-instance v5, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v12, 0x20

    const/4 v13, 0x0

    const-string v6, "UC-gs6ml23jQKvLC86LzpQ0g"

    const-string v7, "Technopat"

    const-string v8, "@technopat"

    const-string/jumbo v9, "tech_science"

    const-string/jumbo v10, "\ud83d\udcbb Bilim & Teknoloji"

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v13}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xa

    aput-object v5, v1, v2

    .line 141
    new-instance v6, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v13, 0x20

    const/4 v14, 0x0

    const-string v7, "UCDTSUkdlbcgEU-IGH_mHgmw"

    const-string v8, "Bebar Bilim"

    const-string v9, "@BebarBilim"

    const-string/jumbo v10, "tech_science"

    const-string/jumbo v11, "\ud83d\udcbb Bilim & Teknoloji"

    const/4 v12, 0x0

    invoke-direct/range {v6 .. v14}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xb

    aput-object v6, v1, v2

    .line 142
    new-instance v7, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v14, 0x20

    const/4 v15, 0x0

    const-string v8, "UCsXVk37bltHxD1rDPwtNM8Q"

    const-string v9, "Kurzgesagt"

    const-string v10, "@kurzgesagt"

    const-string/jumbo v11, "tech_science"

    const-string/jumbo v12, "\ud83d\udcbb Bilim & Teknoloji"

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xc

    aput-object v7, v1, v2

    .line 143
    new-instance v8, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v15, 0x20

    const/16 v16, 0x0

    const-string v9, "UCLA_DiR1FfKNvjuUpBHmylQ"

    const-string v10, "NASA"

    const-string v11, "@NASA"

    const-string/jumbo v12, "tech_science"

    const-string/jumbo v13, "\ud83d\udcbb Bilim & Teknoloji"

    const/4 v14, 0x0

    invoke-direct/range {v8 .. v16}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xd

    aput-object v8, v1, v2

    .line 146
    new-instance v9, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v14, "\ud83c\udfac K\u00fclt\u00fcr & Belgesel"

    const/4 v15, 0x1

    const-string v10, "UCdVBWUBCuREx1Q2Ikw9R8Mw"

    const-string v11, "TRT Belgesel"

    const-string v12, "@trtbelgesel"

    const-string v13, "culture_doc"

    invoke-direct/range {v9 .. v15}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v2, 0xe

    aput-object v9, v1, v2

    .line 147
    new-instance v10, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v15, "\ud83c\udfac K\u00fclt\u00fcr & Belgesel"

    const/16 v16, 0x1

    const-string v11, "UCpfg5f3R5uqQM6Q2dI2KU2A"

    const-string v12, "Portal"

    const-string v13, "@PortalVideo"

    const-string v14, "culture_doc"

    invoke-direct/range {v10 .. v16}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v2, 0xf

    aput-object v10, v1, v2

    .line 148
    new-instance v11, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v18, 0x20

    const/16 v19, 0x0

    const-string v12, "UCO-_F5ZEUhy0oKrSa69DLMw"

    const-string v13, "140journos"

    const-string v14, "@140journos"

    const-string v15, "culture_doc"

    const-string/jumbo v16, "\ud83c\udfac K\u00fclt\u00fcr & Belgesel"

    const/16 v17, 0x0

    invoke-direct/range {v11 .. v19}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x10

    aput-object v11, v1, v2

    .line 149
    new-instance v12, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v19, 0x20

    const/16 v20, 0x0

    const-string v13, "UCmyX_2TElziRFdTEFCtf6Nw"

    const-string v14, "StoryBox"

    const-string v15, "@StoryBox"

    const-string v16, "culture_doc"

    const-string/jumbo v17, "\ud83c\udfac K\u00fclt\u00fcr & Belgesel"

    const/16 v18, 0x0

    invoke-direct/range {v12 .. v20}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x11

    aput-object v12, v1, v2

    .line 150
    new-instance v3, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v10, 0x20

    const/4 v11, 0x0

    const-string v4, "UCCKvXsPR5nbm13qfkvT8d3g"

    const-string v5, "GA\u0130N"

    const-string v6, "@GainMedya"

    const-string v7, "culture_doc"

    const-string/jumbo v8, "\ud83c\udfac K\u00fclt\u00fcr & Belgesel"

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v11}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x12

    aput-object v3, v1, v2

    .line 153
    new-instance v4, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v9, "\u26bd Spor"

    const/4 v10, 0x1

    const-string v5, "UCPe9vNjHF1kEExT5kHwc7aw"

    const-string v6, "beIN SPORTS T\u00fcrkiye"

    const-string v7, "@beinsportsturkiye"

    const-string/jumbo v8, "sports"

    invoke-direct/range {v4 .. v10}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v2, 0x13

    aput-object v4, v1, v2

    .line 154
    new-instance v5, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v10, "\u26bd Spor"

    const/4 v11, 0x1

    const-string v6, "UCfYNqluOf8EbQkL44otydMw"

    const-string v7, "TRT SPOR"

    const-string v8, "@trtspor"

    const-string/jumbo v9, "sports"

    invoke-direct/range {v5 .. v11}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v2, 0x14

    aput-object v5, v1, v2

    .line 155
    new-instance v6, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v13, 0x20

    const/4 v14, 0x0

    const-string v7, "UCJElRTCNEmLemgirqvsW63Q"

    const-string v8, "A Spor"

    const-string v9, "@aspor"

    const-string/jumbo v10, "sports"

    const-string/jumbo v11, "\u26bd Spor"

    const/4 v12, 0x0

    invoke-direct/range {v6 .. v14}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x15

    aput-object v6, v1, v2

    .line 156
    new-instance v7, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v14, 0x20

    const/4 v15, 0x0

    const-string v8, "UCvgwLFmnppZoPVBQJwPaNsA"

    const-string v9, "Socrates Dergi"

    const-string v10, "@SocratesDergi"

    const-string/jumbo v11, "sports"

    const-string/jumbo v12, "\u26bd Spor"

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x16

    aput-object v7, v1, v2

    .line 157
    new-instance v8, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v15, 0x20

    const/16 v16, 0x0

    const-string v9, "UC-fnKq0uZNonkbLI5p_gjnw"

    const-string v10, "Mackolik"

    const-string v11, "@mackolik"

    const-string/jumbo v12, "sports"

    const-string/jumbo v13, "\u26bd Spor"

    const/4 v14, 0x0

    invoke-direct/range {v8 .. v16}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x17

    aput-object v8, v1, v2

    .line 160
    new-instance v9, Lcom/gunes/tv/YouTubeCatalogChannel;

    const-string/jumbo v14, "\ud83c\udfb5 M\u00fczik & E\u011flence"

    const/4 v15, 0x1

    const-string v10, "UCR5wZcXtOUka8jTA57flzMg"

    const-string v11, "netd m\u00fczik"

    const-string v12, "@netdmuzik"

    const-string v13, "music"

    invoke-direct/range {v9 .. v15}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v2, 0x18

    aput-object v9, v1, v2

    .line 161
    new-instance v10, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v17, 0x20

    const/16 v18, 0x0

    const-string v11, "UCzZ1I1j--g9sFVB-6-1yzWw"

    const-string v12, "Poll Production"

    const-string v13, "@PollProduction"

    const-string v14, "music"

    const-string/jumbo v15, "\ud83c\udfb5 M\u00fczik & E\u011flence"

    const/16 v16, 0x0

    invoke-direct/range {v10 .. v18}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x19

    aput-object v10, v1, v2

    .line 162
    new-instance v11, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v18, 0x20

    const/16 v19, 0x0

    const-string v12, "UCazM5oX41f0eDAcb4N63l-w"

    const-string v13, "MuzikPlay"

    const-string v14, "@MuzikPlay"

    const-string v15, "music"

    const-string/jumbo v16, "\ud83c\udfb5 M\u00fczik & E\u011flence"

    const/16 v17, 0x0

    invoke-direct/range {v11 .. v19}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x1a

    aput-object v11, v1, v2

    .line 163
    new-instance v12, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v19, 0x20

    const-string v13, "UCSJ4gkVC6NrvII8umztf0Ow"

    const-string v14, "Lofi Girl"

    const-string v15, "@LofiGirl"

    const-string v16, "music"

    const-string/jumbo v17, "\ud83c\udfb5 M\u00fczik & E\u011flence"

    const/16 v18, 0x0

    invoke-direct/range {v12 .. v20}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x1b

    aput-object v12, v1, v2

    .line 126
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/gunes/tv/YouTubeLibraryManager;->CATALOG_CHANNELS:Ljava/util/List;

    sput v0, Lcom/gunes/tv/YouTubeLibraryManager;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final addChannel$lambda$0(Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeSavedChannel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 326
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic fetchChannelFeedRss$default(Lcom/gunes/tv/YouTubeLibraryManager;Ljava/lang/String;ZILjava/lang/Object;)Ljava/util/List;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 514
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeLibraryManager;->fetchChannelFeedRss(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final httpGetText(Ljava/lang/String;I)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    .line 646
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x1f40

    .line 647
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 648
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x1

    .line 649
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 650
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 11) AppleWebKit/537.36 Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 651
    const-string v2, "Accept-Language"

    const-string/jumbo v3, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 653
    :try_start_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-gt v3, v2, :cond_1

    const/16 v3, 0x12c

    if-ge v2, v3, :cond_1

    .line 654
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    check-cast v2, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    move-object v3, v2

    check-cast v3, Ljava/io/InputStream;

    const/16 v4, 0x2000

    .line 655
    new-array v5, v4, [B

    .line 656
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, p2, :cond_0

    sub-int v9, p2, v8

    .line 659
    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-virtual {v3, v5, v7, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    if-lez v9, :cond_0

    .line 661
    invoke-virtual {v6, v5, v7, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v8, v9

    goto :goto_0

    .line 664
    :cond_0
    const-string p2, "UTF-8"

    invoke-virtual {v6, p2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 654
    :try_start_3
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 670
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p2

    :catchall_0
    move-exception p2

    .line 654
    :try_start_4
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-static {v2, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 670
    :cond_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catch_0
    move-exception p2

    goto :goto_1

    :catchall_2
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p2

    move-object v1, v0

    .line 667
    :goto_1
    :try_start_6
    const-string v2, "YouTubeLibrary"

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP iste\u011fi ba\u015far\u0131s\u0131z ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-eqz v1, :cond_2

    .line 670
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-object v0

    :catchall_3
    move-exception p1

    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    throw p1
.end method

.method private final normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 429
    new-instance v0, Ljava/util/Locale;

    const-string/jumbo v1, "tr"

    const-string v2, "TR"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x131

    const/16 v3, 0x69

    const/4 v4, 0x0

    .line 430
    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/16 v8, 0x11f

    const/16 v9, 0x67

    const/4 v10, 0x0

    .line 431
    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/16 v1, 0xfc

    const/16 v2, 0x75

    const/4 v3, 0x0

    .line 432
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/16 v7, 0x15f

    const/16 v8, 0x73

    const/4 v9, 0x0

    .line 433
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf6

    const/16 v2, 0x6f

    .line 434
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xe7

    const/16 v8, 0x63

    .line 435
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe2

    const/16 v2, 0x61

    .line 436
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xee

    const/16 v8, 0x69

    .line 437
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xfb

    const/16 v2, 0x75

    .line 438
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final parseYouTubeRssXml(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            ">;"
        }
    .end annotation

    .line 534
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v0

    check-cast v1, Ljava/util/List;

    .line 535
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/YouTubeLibraryManager;

    .line 536
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 537
    const-string v2, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 538
    new-instance v2, Ljava/io/StringReader;

    move-object/from16 v4, p1

    invoke-direct {v2, v4}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    check-cast v2, Ljava/io/Reader;

    invoke-interface {v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 548
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ""

    move v5, v3

    move/from16 v17, v5

    move-object v6, v4

    move-object v8, v6

    move-object v12, v8

    move-object/from16 v18, v12

    move-object/from16 v19, v18

    :goto_0
    const/4 v7, 0x1

    if-eq v2, v7, :cond_10

    const/4 v9, 0x2

    .line 550
    const-string v10, "entry"

    const-string v11, "author"

    if-eq v2, v9, :cond_6

    const/4 v7, 0x3

    if-eq v2, v7, :cond_0

    goto/16 :goto_1

    .line 573
    :cond_0
    :try_start_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    move-object v2, v4

    .line 574
    :cond_1
    invoke-static {v2, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move/from16 v17, v3

    goto/16 :goto_1

    .line 576
    :cond_2
    invoke-static {v2, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    if-eqz v5, :cond_f

    .line 578
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v5, 0xb

    if-ne v2, v5, :cond_5

    .line 582
    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v2, "YouTube Video"

    :cond_3
    move-object v9, v2

    check-cast v9, Ljava/lang/String;

    .line 583
    move-object/from16 v2, v19

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    move-object/from16 v2, v18

    :cond_4
    move-object v10, v2

    check-cast v10, Ljava/lang/String;

    .line 580
    new-instance v7, Lcom/gunes/tv/YouTubeFeedVideo;

    const-wide/16 v13, 0x0

    const/16 v15, 0x20

    const/16 v16, 0x0

    move-object/from16 v11, p2

    invoke-direct/range {v7 .. v16}, Lcom/gunes/tv/YouTubeFeedVideo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 579
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    move v5, v3

    goto/16 :goto_1

    .line 552
    :cond_6
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7

    move-object v2, v4

    .line 553
    :cond_7
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v13, "nextText(...)"

    sparse-switch v9, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    :try_start_2
    const-string/jumbo v7, "published"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto/16 :goto_1

    :cond_8
    if-eqz v5, :cond_f

    .line 569
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_1

    .line 553
    :sswitch_1
    const-string/jumbo v7, "yt:videoId"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto/16 :goto_1

    :cond_9
    if-eqz v5, :cond_f

    .line 562
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_1

    .line 553
    :sswitch_2
    const-string/jumbo v7, "title"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto/16 :goto_1

    :cond_a
    if-eqz v5, :cond_f

    .line 563
    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_f

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    .line 553
    :sswitch_3
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_1

    :cond_b
    move-object v6, v4

    move-object v8, v6

    move-object v12, v8

    move-object/from16 v19, v12

    move v5, v7

    goto :goto_1

    :sswitch_4
    const-string v7, "name"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_1

    .line 565
    :cond_c
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v5, :cond_d

    if-eqz v17, :cond_d

    move-object/from16 v19, v2

    goto :goto_1

    :cond_d
    if-nez v5, :cond_f

    if-eqz v17, :cond_f

    .line 567
    move-object/from16 v7, v18

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_f

    move-object/from16 v18, v2

    goto :goto_1

    .line 553
    :sswitch_5
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_1

    :cond_e
    move/from16 v17, v7

    .line 592
    :cond_f
    :goto_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_0

    .line 594
    :cond_10
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 535
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 594
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 595
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "YouTube RSS ayr\u0131\u015ft\u0131rma hatas\u0131 ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v11, p2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "YouTubeLibrary"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    :cond_11
    check-cast v1, Ljava/lang/Iterable;

    const/16 v0, 0xf

    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x53d2de75 -> :sswitch_5
        0x337a8b -> :sswitch_4
        0x5c30872 -> :sswitch_3
        0x6942258 -> :sswitch_2
        0x49b9d997 -> :sswitch_1
        0x5645a1ee -> :sswitch_0
    .end sparse-switch
.end method

.method private final persistChannels(Landroid/content/Context;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeSavedChannel;",
            ">;)V"
        }
    .end annotation

    .line 339
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 340
    check-cast p2, Ljava/lang/Iterable;

    .line 705
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 341
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 342
    const-string v3, "channelId"

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 343
    const-string v3, "name"

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeSavedChannel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    const-string v3, "addedAt"

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeSavedChannel;->getAddedAt()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 341
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 347
    :cond_0
    const-string/jumbo p2, "youtube_library_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 348
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 349
    const-string/jumbo p2, "yt_saved_channels_v1"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 350
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final persistHistory(Landroid/content/Context;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            ">;)V"
        }
    .end annotation

    .line 270
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 271
    check-cast p2, Ljava/lang/Iterable;

    .line 697
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 272
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 273
    const-string/jumbo v3, "videoId"

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 274
    const-string/jumbo v3, "title"

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 275
    const-string v3, "channelName"

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 276
    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getLastPositionSec()F

    move-result v3

    float-to-double v3, v3

    const-string v5, "lastPositionSec"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 277
    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getDurationSec()F

    move-result v3

    float-to-double v3, v3

    const-string v5, "durationSec"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 278
    const-string/jumbo v3, "updatedAt"

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getUpdatedAt()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 272
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 281
    :cond_0
    const-string/jumbo p2, "youtube_library_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 282
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 283
    const-string/jumbo p2, "yt_watch_history_v1"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 284
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static final saveProgress$lambda$1(Ljava/lang/String;Lcom/gunes/tv/YouTubeHistoryEntry;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final declared-synchronized addChannel(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 324
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 325
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getSavedChannels(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    .line 326
    new-instance v1, Lcom/gunes/tv/YouTubeLibraryManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2}, Lcom/gunes/tv/YouTubeLibraryManager$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/YouTubeSavedChannel;)V

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    const/4 v1, 0x0

    .line 327
    invoke-interface {v0, v1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 328
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/YouTubeLibraryManager;->persistChannels(Landroid/content/Context;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 329
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized clearHistory(Landroid/content/Context;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "getApplicationContext(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/YouTubeLibraryManager;->persistHistory(Landroid/content/Context;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final fetchChannelFeedRss(Ljava/lang/String;Z)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            ">;"
        }
    .end annotation

    const-string v0, "channelId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 515
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-nez p2, :cond_0

    .line 517
    sget-object p2, Lcom/gunes/tv/YouTubeLibraryManager;->rssFeedCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;

    if-eqz p2, :cond_0

    .line 518
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;->getFetchedAt()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v4, 0x927c0

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 519
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;->getVideos()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 524
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "https://www.youtube.com/feeds/videos.xml?channel_id="

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/high16 v2, 0x40000

    .line 525
    invoke-direct {p0, p2, v2}, Lcom/gunes/tv/YouTubeLibraryManager;->httpGetText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_3

    sget-object p2, Lcom/gunes/tv/YouTubeLibraryManager;->rssFeedCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;->getVideos()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_2
    return-object p1

    .line 526
    :cond_3
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->parseYouTubeRssXml(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 527
    move-object v2, p2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 528
    sget-object v2, Lcom/gunes/tv/YouTubeLibraryManager;->rssFeedCache:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v2, Ljava/util/Map;

    new-instance v3, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;

    invoke-direct {v3, v0, v1, p2}, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;-><init>(JLjava/util/List;)V

    invoke-interface {v2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-object p2
.end method

.method public final formatRelativePublishTime(J)Ljava/lang/String;
    .locals 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    .line 624
    const-string p1, ""

    return-object p1

    .line 625
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, p1

    .line 626
    invoke-static {v2, v3, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    const-wide/32 v0, 0xea60

    .line 627
    div-long v0, p1, v0

    const-wide/32 v2, 0x36ee80

    .line 628
    div-long v2, p1, v2

    const-wide/32 v4, 0x5265c00

    .line 629
    div-long/2addr p1, v4

    const-wide/16 v4, 0x5

    cmp-long v4, v0, v4

    if-gez v4, :cond_1

    .line 632
    const-string p1, "Yeni \u2022 Az \u00f6nce"

    return-object p1

    :cond_1
    const-wide/16 v4, 0x3c

    cmp-long v4, v0, v4

    if-gez v4, :cond_2

    .line 633
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Yeni \u2022 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " dk \u00f6nce"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const-wide/16 v0, 0x18

    cmp-long v0, v2, v0

    if-gez v0, :cond_3

    .line 634
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " saat \u00f6nce"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const-wide/16 v0, 0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_4

    .line 635
    const-string p1, "D\u00fcn"

    return-object p1

    :cond_4
    const-wide/16 v0, 0x7

    cmp-long v0, p1, v0

    if-gez v0, :cond_5

    .line 636
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " g\u00fcn \u00f6nce"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const-wide/16 v0, 0x1e

    cmp-long v0, p1, v0

    if-gez v0, :cond_6

    const/4 v0, 0x7

    int-to-long v0, v0

    .line 637
    div-long/2addr p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " hafta \u00f6nce"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const-wide/16 v0, 0x16d

    cmp-long v0, p1, v0

    if-gez v0, :cond_7

    const/16 v0, 0x1e

    int-to-long v0, v0

    .line 638
    div-long/2addr p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " ay \u00f6nce"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x16d

    int-to-long v0, v0

    .line 639
    div-long/2addr p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " y\u0131l \u00f6nce"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getCATALOG_CHANNELS()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogChannel;",
            ">;"
        }
    .end annotation

    .line 126
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->CATALOG_CHANNELS:Ljava/util/List;

    return-object v0
.end method

.method public final getChannelsForDiscoverCategory(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogChannel;",
            ">;"
        }
    .end annotation

    const-string v0, "categoryId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    const-string/jumbo v0, "trending"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 171
    sget-object p1, Lcom/gunes/tv/YouTubeLibraryManager;->CATALOG_CHANNELS:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 679
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 680
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 171
    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeCatalogChannel;->isTrendingHighlight()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 680
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 681
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0

    .line 173
    :cond_2
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->CATALOG_CHANNELS:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 682
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 683
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 173
    invoke-virtual {v3}, Lcom/gunes/tv/YouTubeCatalogChannel;->getCategoryId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 683
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 684
    :cond_4
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public final getContinueWatching(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            ">;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "getApplicationContext(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getRecentHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 690
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 691
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 229
    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeHistoryEntry;->isInProgress()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 691
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 692
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final getDISCOVER_CATEGORIES()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogCategory;",
            ">;"
        }
    .end annotation

    .line 112
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->DISCOVER_CATEGORIES:Ljava/util/List;

    return-object v0
.end method

.method public final getQUICK_ADD_CHANNEL_SUGGESTIONS()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 167
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->CATALOG_CHANNELS:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 675
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 676
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 677
    check-cast v2, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 167
    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeCatalogChannel;->getHandle()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 677
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 678
    :cond_0
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public final getRecentHistory(Landroid/content/Context;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    const-string v1, "optString(...)"

    const-string v2, "context"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string/jumbo v3, "youtube_library_prefs"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 234
    const-string/jumbo v3, "yt_watch_history_v1"

    const/4 v5, 0x0

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 235
    :cond_0
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v3, p0

    check-cast v3, Lcom/gunes/tv/YouTubeLibraryManager;

    .line 236
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 237
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 238
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    :goto_0
    if-ge v4, v5, :cond_3

    .line 239
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 240
    :cond_1
    const-string/jumbo v7, "videoId"

    invoke-virtual {v6, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 241
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xb

    if-ne v7, v8, :cond_2

    .line 243
    new-instance v8, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 245
    const-string/jumbo v7, "title"

    const-string v10, "YouTube Video"

    invoke-virtual {v6, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 246
    const-string v7, "channelName"

    invoke-virtual {v6, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 247
    const-string v7, "lastPositionSec"

    const-wide/16 v12, 0x0

    invoke-virtual {v6, v7, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    double-to-float v7, v14

    .line 248
    const-string v14, "durationSec"

    invoke-virtual {v6, v14, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v13, v12

    .line 249
    const-string/jumbo v12, "updatedAt"

    const-wide/16 v14, 0x0

    invoke-virtual {v6, v12, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    move v12, v7

    .line 243
    invoke-direct/range {v8 .. v15}, Lcom/gunes/tv/YouTubeHistoryEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)V

    .line 242
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 253
    :cond_3
    check-cast v2, Ljava/lang/Iterable;

    .line 693
    new-instance v0, Lcom/gunes/tv/YouTubeLibraryManager$getRecentHistory$lambda$0$$inlined$sortedByDescending$1;

    invoke-direct {v0}, Lcom/gunes/tv/YouTubeLibraryManager$getRecentHistory$lambda$0$$inlined$sortedByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 235
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 254
    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move-object v0, v1

    :cond_4
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final getResumePositionSec(Landroid/content/Context;Ljava/lang/String;)F
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "videoId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    sget-object v0, Lcom/gunes/tv/YouTubeHelper;->INSTANCE:Lcom/gunes/tv/YouTubeHelper;

    invoke-virtual {v0, p2}, Lcom/gunes/tv/YouTubeHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 222
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "getApplicationContext(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getRecentHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 688
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 222
    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    check-cast p2, Lcom/gunes/tv/YouTubeHistoryEntry;

    const/4 p1, 0x0

    if-nez p2, :cond_3

    return p1

    .line 224
    :cond_3
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->isInProgress()Z

    move-result v0

    if-nez v0, :cond_4

    return p1

    .line 225
    :cond_4
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getLastPositionSec()F

    move-result p1

    return p1
.end method

.method public final getSavedChannels(Landroid/content/Context;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeSavedChannel;",
            ">;"
        }
    .end annotation

    const-string v0, "optString(...)"

    const-string v1, ""

    const-string v2, "context"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 290
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string/jumbo v2, "youtube_library_prefs"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 291
    const-string/jumbo v2, "yt_saved_channels_v1"

    const/4 v4, 0x0

    invoke-interface {p1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 292
    :cond_0
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/YouTubeLibraryManager;

    .line 293
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 294
    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-direct {p1, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 295
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    move v6, v3

    :goto_0
    if-ge v6, v5, :cond_4

    .line 296
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 297
    :cond_1
    const-string v8, "channelId"

    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 298
    const-string v9, "name"

    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 299
    const-string v10, "UC"

    const/4 v11, 0x2

    invoke-static {v8, v10, v3, v11, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v11, 0x14

    if-lt v10, v11, :cond_3

    .line 300
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    move-object v9, v8

    :cond_2
    check-cast v9, Ljava/lang/String;

    const-string v10, "addedAt"

    const-wide/16 v11, 0x0

    invoke-virtual {v7, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    new-instance v7, Lcom/gunes/tv/YouTubeSavedChannel;

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 292
    :cond_4
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 304
    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    move-object p1, v0

    :cond_5
    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public final isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 308
    invoke-virtual {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getSavedChannels(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 699
    instance-of v0, p1, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 700
    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 308
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public final parseIsoTimestampMs(Ljava/lang/String;)J
    .locals 9

    const-string/jumbo v0, "substring(...)"

    const-string v1, "Z"

    const-string v2, "iso"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 601
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 602
    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const-wide/16 v3, 0x0

    if-nez v2, :cond_0

    return-wide v3

    .line 603
    :cond_0
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/YouTubeLibraryManager;

    const/4 v2, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    .line 605
    invoke-static {p1, v1, v6, v5, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "+0000"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 606
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v7, 0x6

    if-lt v1, v7, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v7

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v8, 0x2b

    if-eq v1, v8, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v7

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v7, 0x2d

    if-ne v1, v7, :cond_3

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v7, 0x3a

    if-ne v1, v7, :cond_3

    .line 607
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {p1, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-virtual {p1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 611
    :cond_3
    :goto_0
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v6, v5, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 612
    const-string/jumbo v0, "yyyy-MM-dd\'T\'HH:mm:ss.SSSZ"

    goto :goto_1

    .line 614
    :cond_4
    const-string/jumbo v0, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    .line 616
    :goto_1
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 617
    const-string v0, "UTC"

    invoke-static {v0}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 619
    invoke-virtual {v1, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    goto :goto_2

    :cond_5
    move-wide v0, v3

    :goto_2
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 603
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 620
    :goto_3
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    move-object p1, v0

    :cond_6
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public final declared-synchronized removeChannel(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 333
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 334
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getSavedChannels(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 702
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 703
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 334
    invoke-virtual {v3}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 703
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 704
    :cond_1
    check-cast v1, Ljava/util/List;

    .line 335
    invoke-direct {p0, p1, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->persistChannels(Landroid/content/Context;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized removeHistoryItem(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "videoId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 259
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 260
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getRecentHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 694
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 695
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 260
    invoke-virtual {v3}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 695
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 696
    :cond_1
    check-cast v1, Ljava/util/List;

    .line 261
    invoke-direct {p0, p1, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->persistHistory(Landroid/content/Context;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 262
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final resolveChannelFromInput(Ljava/lang/String;)Lcom/gunes/tv/YouTubeSavedChannel;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string/jumbo v2, "rawInput"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 446
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 447
    move-object v1, v2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v8, 0x0

    if-eqz v3, :cond_0

    return-object v8

    .line 450
    :cond_0
    sget-object v3, Lcom/gunes/tv/YouTubeLibraryManager;->CATALOG_CHANNELS:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .line 720
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "@"

    const/4 v9, 0x1

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 451
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_3

    .line 452
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeCatalogChannel;->getHandle()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_3

    .line 453
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeCatalogChannel;->getHandle()Ljava/lang/String;

    move-result-object v7

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v7, v10}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v2, v10}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_3

    .line 454
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_2
    move-object v4, v8

    .line 450
    :cond_3
    :goto_0
    check-cast v4, Lcom/gunes/tv/YouTubeCatalogChannel;

    if-eqz v4, :cond_4

    .line 457
    new-instance v10, Lcom/gunes/tv/YouTubeSavedChannel;

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v12

    const/4 v15, 0x4

    const/16 v16, 0x0

    const-wide/16 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v10

    .line 460
    :cond_4
    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "^(UC[a-zA-Z0-9_-]{22})$"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 461
    new-instance v4, Lkotlin/text/Regex;

    const-string/jumbo v6, "youtube\\.com/channel/(UC[a-zA-Z0-9_-]{22})"

    sget-object v7, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v4, v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v10, 0x0

    const/4 v11, 0x2

    .line 463
    invoke-static {v3, v1, v10, v11, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_5

    goto :goto_2

    :cond_5
    :goto_1
    move-object v13, v3

    goto :goto_3

    .line 464
    :cond_6
    :goto_2
    invoke-static {v4, v1, v10, v11, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    goto :goto_1

    :cond_7
    move-object v13, v8

    :goto_3
    if-eqz v13, :cond_b

    .line 467
    invoke-virtual {v0, v13, v10}, Lcom/gunes/tv/YouTubeLibraryManager;->fetchChannelFeedRss(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v1

    .line 468
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/YouTubeFeedVideo;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    move-object v8, v1

    :cond_8
    if-nez v8, :cond_9

    goto :goto_4

    :cond_9
    move-object v14, v8

    goto :goto_5

    :cond_a
    :goto_4
    move-object v14, v13

    .line 469
    :goto_5
    new-instance v12, Lcom/gunes/tv/YouTubeSavedChannel;

    const/16 v17, 0x4

    const/16 v18, 0x0

    const-wide/16 v15, 0x0

    invoke-direct/range {v12 .. v18}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v12

    .line 473
    :cond_b
    const-string v1, "http://"

    invoke-static {v2, v1, v9}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "https://"

    invoke-static {v2, v1, v9}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_6

    .line 474
    :cond_c
    invoke-static {v2, v5, v10, v11, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "https://www.youtube.com/"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_d
    const/4 v6, 0x4

    const/4 v7, 0x0

    .line 475
    const-string v3, " "

    const-string v4, ""

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://www.youtube.com/@"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_e
    :goto_6
    move-object v1, v2

    :goto_7
    const/high16 v3, 0x80000

    .line 478
    invoke-direct {v0, v1, v3}, Lcom/gunes/tv/YouTubeLibraryManager;->httpGetText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_f

    return-object v8

    :cond_f
    const/4 v3, 0x7

    .line 480
    new-array v3, v3, [Lkotlin/text/Regex;

    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "<meta\\s+itemprop=\"identifier\"\\s+content=\"(UC[a-zA-Z0-9_-]{22})\""

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    aput-object v4, v3, v10

    .line 481
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "channel_id=(UC[a-zA-Z0-9_-]{22})"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    aput-object v4, v3, v9

    .line 482
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "\"externalId\"\\s*:\\s*\"(UC[a-zA-Z0-9_-]{22})\""

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    aput-object v4, v3, v11

    .line 483
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "\\\\x22externalId\\\\x22\\s*:\\s*\\\\x22(UC[a-zA-Z0-9_-]{22})\\\\x22"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x3

    aput-object v4, v3, v5

    .line 484
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "\"browseId\"\\s*:\\s*\"(UC[a-zA-Z0-9_-]{22})\""

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x4

    aput-object v4, v3, v5

    .line 485
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "\\\\x22browseId\\\\x22\\s*:\\s*\\\\x22(UC[a-zA-Z0-9_-]{22})\\\\x22"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x5

    aput-object v4, v3, v5

    .line 486
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "(UC[a-zA-Z0-9_-]{22})"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x6

    aput-object v4, v3, v5

    .line 479
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 488
    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlin/text/Regex;

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v10, v11, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_11

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_11

    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_8

    :cond_11
    move-object v4, v8

    :goto_8
    if-eqz v4, :cond_10

    move-object v13, v4

    goto :goto_9

    :cond_12
    move-object v13, v8

    :goto_9
    if-nez v13, :cond_13

    return-object v8

    .line 491
    :cond_13
    invoke-virtual {v0, v13, v10}, Lcom/gunes/tv/YouTubeLibraryManager;->fetchChannelFeedRss(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v3

    .line 492
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/YouTubeFeedVideo;

    if-eqz v3, :cond_14

    invoke-virtual {v3}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v3

    goto :goto_a

    :cond_14
    move-object v3, v8

    :goto_a
    const-string v4, ""

    if-nez v3, :cond_15

    move-object v3, v4

    :cond_15
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    .line 493
    move-object v3, v14

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 494
    new-instance v12, Lcom/gunes/tv/YouTubeSavedChannel;

    const/16 v17, 0x4

    const/16 v18, 0x0

    const-wide/16 v15, 0x0

    invoke-direct/range {v12 .. v18}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v12

    .line 497
    :cond_16
    new-instance v3, Lkotlin/text/Regex;

    const-string v5, "<meta\\s+property=\"og:title\"\\s+content=\"([^\"]+)\""

    invoke-direct {v3, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v10, v11, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v3

    if-nez v3, :cond_17

    .line 498
    new-instance v3, Lkotlin/text/Regex;

    const-string v5, "<title>([^<]+)</title>"

    invoke-direct {v3, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v1, v10, v11, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v3

    :cond_17
    if-eqz v3, :cond_18

    .line 499
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_18

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Ljava/lang/String;

    if-eqz v14, :cond_18

    const/16 v18, 0x4

    const/16 v19, 0x0

    .line 500
    const-string v15, " - YouTube"

    const-string v16, ""

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    if-eqz v20, :cond_18

    const/16 v24, 0x4

    const/16 v25, 0x0

    .line 501
    const-string v21, "&amp;"

    const-string v22, "&"

    const/16 v23, 0x0

    invoke-static/range {v20 .. v25}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_18

    const/16 v18, 0x4

    const/16 v19, 0x0

    .line 502
    const-string v15, "&quot;"

    const-string v16, "\""

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    if-eqz v20, :cond_18

    const/16 v24, 0x4

    const/16 v25, 0x0

    .line 503
    const-string v21, "&#39;"

    const-string v22, "\'"

    const/16 v23, 0x0

    invoke-static/range {v20 .. v25}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_18

    .line 499
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_18
    if-nez v8, :cond_19

    goto :goto_b

    :cond_19
    move-object v4, v8

    .line 507
    :goto_b
    move-object v1, v4

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_c

    :cond_1a
    move-object v2, v1

    :goto_c
    move-object v14, v2

    check-cast v14, Ljava/lang/String;

    .line 508
    new-instance v12, Lcom/gunes/tv/YouTubeSavedChannel;

    const/16 v17, 0x4

    const/16 v18, 0x0

    const-wide/16 v15, 0x0

    invoke-direct/range {v12 .. v18}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v12
.end method

.method public final declared-synchronized saveProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FF)V
    .locals 8

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "videoId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "title"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    sget-object v0, Lcom/gunes/tv/YouTubeHelper;->INSTANCE:Lcom/gunes/tv/YouTubeHelper;

    invoke-virtual {v0, p2}, Lcom/gunes/tv/YouTubeHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    move-object v1, v0

    .line 189
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v0, 0xb

    if-eq p2, v0, :cond_1

    monitor-exit p0

    return-void

    .line 191
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 192
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getRecentHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/util/Collection;

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p2

    .line 193
    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .line 685
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 193
    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_3
    move-object v2, v3

    :goto_0
    check-cast v2, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 194
    new-instance v0, Lcom/gunes/tv/YouTubeLibraryManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1}, Lcom/gunes/tv/YouTubeLibraryManager$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {p2, v0}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 196
    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    :cond_4
    move-object p3, v3

    :goto_1
    if-nez p3, :cond_5

    const-string p3, ""

    :cond_5
    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p3, "YouTube Video"

    :cond_6
    check-cast p3, Ljava/lang/String;

    :cond_7
    check-cast p3, Ljava/lang/String;

    .line 197
    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v3

    :cond_8
    if-nez v3, :cond_9

    const-string p4, ""

    goto :goto_2

    :cond_9
    move-object p4, v3

    :cond_a
    :goto_2
    move-object v3, p4

    check-cast v3, Ljava/lang/String;

    const/high16 p4, 0x3f800000    # 1.0f

    cmpl-float v0, p6, p4

    const/4 v4, 0x0

    if-lez v0, :cond_b

    :goto_3
    move v5, p6

    goto :goto_4

    :cond_b
    if-eqz v2, :cond_c

    .line 198
    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getDurationSec()F

    move-result p6

    goto :goto_3

    :cond_c
    move v5, v4

    .line 199
    :goto_4
    invoke-static {p5, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result p5

    cmpl-float p4, v5, p4

    if-lez p4, :cond_d

    .line 200
    invoke-static {p5, v5}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result p5

    :cond_d
    move v4, p5

    .line 205
    new-instance v0, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v2, p3

    .line 205
    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/YouTubeHistoryEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)V

    const/4 p3, 0x0

    .line 203
    invoke-interface {p2, p3, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 214
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    const/16 p4, 0x28

    if-le p3, p4, :cond_e

    .line 215
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    invoke-interface {p2, p4, p3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->clear()V

    .line 217
    :cond_e
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/YouTubeLibraryManager;->persistHistory(Landroid/content/Context;Ljava/util/List;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 218
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final searchInCatalogAndFeeds(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/YouTubeHubSearchResult;
    .locals 20

    move-object/from16 v0, p2

    const-string v1, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v1, "rawQuery"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 359
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 360
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 361
    new-instance v0, Lcom/gunes/tv/YouTubeHubSearchResult;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    const-string v3, ""

    invoke-direct {v0, v3, v1, v2}, Lcom/gunes/tv/YouTubeHubSearchResult;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v0

    :cond_0
    move-object/from16 v1, p0

    .line 363
    invoke-direct {v1, v0}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 366
    invoke-virtual/range {p0 .. p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getSavedChannels(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 367
    new-instance v5, Ljava/util/ArrayList;

    sget-object v6, Lcom/gunes/tv/YouTubeLibraryManager;->CATALOG_CHANNELS:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v7, v8

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 368
    check-cast v6, Ljava/util/Collection;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 369
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 370
    move-object v7, v5

    check-cast v7, Ljava/lang/Iterable;

    .line 707
    instance-of v8, v7, Ljava/util/Collection;

    if-eqz v8, :cond_1

    move-object v8, v7

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_1

    .line 708
    :cond_1
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 370
    invoke-virtual {v8}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_0

    .line 372
    :cond_3
    :goto_1
    new-instance v9, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 373
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v10

    .line 374
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeSavedChannel;->getName()Ljava/lang/String;

    move-result-object v11

    .line 375
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeSavedChannel;->getName()Ljava/lang/String;

    move-result-object v12

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, " "

    const-string v14, ""

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "@"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/16 v16, 0x20

    .line 372
    const-string/jumbo v13, "trending"

    const-string/jumbo v14, "\u2b50 Aboneliklerim"

    invoke-direct/range {v9 .. v17}, Lcom/gunes/tv/YouTubeCatalogChannel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 371
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 382
    :cond_4
    check-cast v5, Ljava/lang/Iterable;

    .line 710
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 711
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 383
    sget-object v11, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    move-object v13, v3

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v12, v13, v9, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6

    .line 384
    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogChannel;->getHandle()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12, v13, v9, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6

    .line 385
    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogChannel;->getCategoryTitle()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v11, v10}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10, v13, v9, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 711
    :cond_6
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 712
    :cond_7
    check-cast v4, Ljava/util/List;

    .line 389
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 390
    sget-object v6, Lcom/gunes/tv/YouTubeLibraryManager;->rssFeedCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    const-string v10, "<get-values>(...)"

    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Iterable;

    .line 713
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;

    .line 391
    invoke-virtual {v11}, Lcom/gunes/tv/YouTubeLibraryManager$CachedFeed;->getVideos()Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .line 714
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_9
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/gunes/tv/YouTubeFeedVideo;

    .line 392
    sget-object v13, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v12}, Lcom/gunes/tv/YouTubeFeedVideo;->getTitle()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    move-object v15, v3

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v14, v15, v9, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_a

    .line 393
    invoke-virtual {v12}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13, v15, v9, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    .line 395
    :cond_a
    invoke-virtual {v12}, Lcom/gunes/tv/YouTubeFeedVideo;->getVideoId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13, v12}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 399
    :cond_b
    invoke-virtual/range {p0 .. p1}, Lcom/gunes/tv/YouTubeLibraryManager;->getRecentHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 717
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 400
    sget-object v11, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    move-object v13, v3

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v12, v13, v9, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_d

    .line 401
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/gunes/tv/YouTubeLibraryManager;->normalizeForSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11, v13, v9, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    .line 404
    :cond_d
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v11

    .line 405
    new-instance v12, Lcom/gunes/tv/YouTubeFeedVideo;

    .line 406
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v13

    .line 407
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v14

    .line 408
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v15

    .line 410
    const-string v17, ""

    .line 411
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeHistoryEntry;->getUpdatedAt()J

    move-result-wide v18

    .line 405
    const-string v16, ""

    invoke-direct/range {v12 .. v19}, Lcom/gunes/tv/YouTubeFeedVideo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 403
    invoke-virtual {v5, v11, v12}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 417
    :cond_e
    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-static {v2, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 719
    new-instance v3, Lcom/gunes/tv/YouTubeLibraryManager$searchInCatalogAndFeeds$$inlined$sortedByDescending$1;

    invoke-direct {v3}, Lcom/gunes/tv/YouTubeLibraryManager$searchInCatalogAndFeeds$$inlined$sortedByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    const/16 v3, 0x1e

    .line 419
    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    .line 421
    new-instance v3, Lcom/gunes/tv/YouTubeHubSearchResult;

    invoke-direct {v3, v0, v2, v4}, Lcom/gunes/tv/YouTubeHubSearchResult;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v3
.end method

.method public final declared-synchronized toggleChannelSubscription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 313
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 314
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeLibraryManager;->removeChannel(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x0

    goto :goto_0

    .line 317
    :cond_0
    new-instance v0, Lcom/gunes/tv/YouTubeSavedChannel;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    move-object v1, p2

    move-object v2, p3

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/YouTubeLibraryManager;->addChannel(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    .line 313
    :goto_0
    monitor-exit p0

    return p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
