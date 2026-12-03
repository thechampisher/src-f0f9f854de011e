.class final Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
.super Ljava/lang/Object;
.source "HlsInterstitialsAdsLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HlsAdSession"
.end annotation


# instance fields
.field private adPlaybackState:Landroidx/media3/common/AdPlaybackState;

.field private final adsId:Ljava/lang/Object;

.field private final assetListDurations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private awaitingFirstAdToStart:Z

.field private final contentMediaItem:Landroidx/media3/common/MediaItem;

.field private final eventListener:Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

.field private final insertedInterstitialIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastProcessedPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

.field final pendingSnapInResolutions:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Long;",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;",
            ">;"
        }
    .end annotation
.end field

.field final unresolvedAssetLists:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Long;",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;)V
    .locals 1

    .line 2225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2218
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    .line 2226
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adsId:Ljava/lang/Object;

    .line 2227
    iput-object p2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->contentMediaItem:Landroidx/media3/common/MediaItem;

    .line 2228
    iput-object p3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->eventListener:Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    .line 2229
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->insertedInterstitialIds:Ljava/util/Set;

    .line 2230
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    .line 2231
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->pendingSnapInResolutions:Ljava/util/TreeMap;

    .line 2232
    sget-object p1, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    const/4 p1, 0x1

    .line 2233
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->awaitingFirstAdToStart:Z

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;
    .locals 0

    .line 2207
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    return-object p0
.end method

.method static synthetic access$102(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/common/AdPlaybackState;)Landroidx/media3/common/AdPlaybackState;
    .locals 0

    .line 2207
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    return-object p1
.end method

.method static synthetic access$1100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/util/Set;
    .locals 0

    .line 2207
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->insertedInterstitialIds:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;)J
    .locals 0

    .line 2207
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->getSumOfAssetListDurationsUs(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$2000(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Z
    .locals 0

    .line 2207
    iget-boolean p0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->awaitingFirstAdToStart:Z

    return p0
.end method

.method static synthetic access$2002(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Z)Z
    .locals 0

    .line 2207
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->awaitingFirstAdToStart:Z

    return p1
.end method

.method static synthetic access$2900(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;[J)V
    .locals 0

    .line 2207
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->setAssetListDurations(Ljava/lang/String;[J)V

    return-void
.end method

.method static synthetic access$300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .locals 0

    .line 2207
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->lastProcessedPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    return-object p0
.end method

.method static synthetic access$302(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .locals 0

    .line 2207
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->lastProcessedPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    return-object p1
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;)V
    .locals 0

    .line 2207
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->removeAssetListDurations(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/lang/Object;
    .locals 0

    .line 2207
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adsId:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;
    .locals 0

    .line 2207
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->eventListener:Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    return-object p0
.end method

.method private getSumOfAssetListDurationsUs(Ljava/lang/String;)J
    .locals 6

    .line 2306
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    if-nez p1, :cond_0

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    .line 2310
    :cond_0
    array-length v0, p1

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    aget-wide v4, p1, v3

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method private removeAssetListDurations(Ljava/lang/String;)V
    .locals 1

    .line 2292
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setAssetListDurations(Ljava/lang/String;[J)V
    .locals 1

    .line 2280
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method addPendingSnapInResolution(JILandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;)V
    .locals 1

    .line 2332
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;

    iget-object p4, p4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-direct {v0, p3, p4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;-><init>(ILjava/lang/String;)V

    .line 2335
    iget-object p3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->pendingSnapInResolutions:Ljava/util/TreeMap;

    .line 2336
    invoke-virtual {p3}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    .line 2337
    :cond_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_1

    .line 2338
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/Map$Entry;

    .line 2339
    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {v0, p4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 2340
    invoke-interface {p3}, Ljava/util/Iterator;->remove()V

    .line 2344
    :cond_1
    iget-object p3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->pendingSnapInResolutions:Ljava/util/TreeMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p3, p1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method addUnresolvedAssetList(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;IIJJ)V
    .locals 12

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p4, v0

    if-eqz v0, :cond_0

    move-wide/from16 v8, p4

    goto :goto_0

    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    move-wide v8, v0

    .line 2250
    :goto_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    .line 2251
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-instance v2, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->contentMediaItem:Landroidx/media3/common/MediaItem;

    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adsId:Ljava/lang/Object;

    move-object v5, p1

    move v6, p2

    move v7, p3

    move-wide/from16 v10, p6

    invoke-direct/range {v2 .. v11}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;-><init>(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;IIJJ)V

    .line 2250
    invoke-virtual {v0, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method getNextUnresolvedAssetListData(J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;
    .locals 1

    .line 2238
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2239
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method removeUnresolvedAssetList(J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;
    .locals 2

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const-wide p1, 0x7fffffffffffffffL

    .line 2267
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    return-object p1
.end method
