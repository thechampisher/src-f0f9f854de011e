.class public final Lcom/gunes/tv/SharedPlaybackSegmentCache;
.super Ljava/lang/Object;
.source "SharedPlaybackSegmentCache.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSharedPlaybackSegmentCache.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SharedPlaybackSegmentCache.kt\ncom/gunes/tv/SharedPlaybackSegmentCache\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,615:1\n1#2:616\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000q\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0016\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0012\n\u0002\u0008\n*\u0001\u000f\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001GB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u001c\u001a\u00020\u001d2\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020 0\u001f2\u0008\u0008\u0002\u0010!\u001a\u00020\"J\u0006\u0010#\u001a\u00020\u001dJ\u0015\u0010$\u001a\u0004\u0018\u00010\u000b2\u0006\u0010%\u001a\u00020\u000b\u00a2\u0006\u0002\u0010&J$\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u001f2\u0006\u0010(\u001a\u00020\u000b2\u0006\u0010)\u001a\u00020\u00072\u0006\u0010*\u001a\u00020\u0007J\u000e\u0010+\u001a\u00020\u001d2\u0006\u0010,\u001a\u00020\"J\u0006\u0010-\u001a\u00020\"J\u000e\u0010.\u001a\u00020\u001d2\u0006\u0010/\u001a\u00020\"J\u0006\u00100\u001a\u00020\"J\u000e\u00101\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u0006\u00103\u001a\u00020\u001dJ\u0006\u00104\u001a\u00020\u001dJ\u0006\u00105\u001a\u00020\u001dJ\u0010\u00106\u001a\u0004\u0018\u0001072\u0006\u00102\u001a\u00020\u0005J\u001a\u00108\u001a\u0004\u0018\u0001072\u0006\u00102\u001a\u00020\u00052\u0008\u0008\u0002\u00109\u001a\u00020\u000bJ\u000e\u0010:\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u000e\u0010;\u001a\u00020\u001d2\u0006\u00102\u001a\u00020\u0005J\"\u0010<\u001a\u00020\u001d2\u0006\u00102\u001a\u00020\u00052\u0006\u0010=\u001a\u00020>2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u0005J\"\u0010@\u001a\u00020\u001d2\u0006\u00102\u001a\u00020\u00052\u0006\u0010=\u001a\u00020>2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u0005J\u0006\u0010A\u001a\u00020\u001dJ\u0006\u0010B\u001a\u00020\u001dJ\u000e\u0010C\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u000e\u0010D\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u0010\u0010E\u001a\u00020\"2\u0006\u0010=\u001a\u00020>H\u0002J\u0010\u0010F\u001a\u00020\u00052\u0006\u00102\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0010R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00130\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006H"
    }
    d2 = {
        "Lcom/gunes/tv/SharedPlaybackSegmentCache;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "MAX_CACHE_BYTES",
        "",
        "MAX_SINGLE_ENTRY_BYTES",
        "MAX_PREVIEW_TS_READ_BYTES",
        "VOD_MANIFEST_TTL_MS",
        "",
        "LIVE_MANIFEST_TTL_MS",
        "SEGMENT_TTL_MS",
        "memoryCache",
        "com/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1",
        "Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;",
        "inFlightLatches",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Ljava/util/concurrent/CountDownLatch;",
        "userSeeking",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "previewSeekActive",
        "activePreviewNetworkFetches",
        "Ljava/util/concurrent/atomic/AtomicInteger;",
        "vodHlsSegmentStartTimesMs",
        "",
        "previewHlsSegmentStartTimesMs",
        "updateVodHlsSegmentStartTimes",
        "",
        "segments",
        "",
        "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;",
        "isPreview",
        "",
        "clearVodHlsSegmentStartTimes",
        "snapToHlsSegmentStartMs",
        "positionMs",
        "(J)Ljava/lang/Long;",
        "getAdjacentHlsSegmentStartsMs",
        "basePositionMs",
        "direction",
        "count",
        "setUserSeeking",
        "seeking",
        "isUserSeeking",
        "setPreviewSeekActive",
        "active",
        "isPreviewSeekActive",
        "isCachedOrInFlight",
        "url",
        "onPreviewNetworkFetchStarted",
        "onPreviewNetworkFetchEnded",
        "yieldIfPreviewFetchingFromNetwork",
        "get",
        "Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;",
        "awaitInFlightOrGet",
        "timeoutMs",
        "beginInFlight",
        "endInFlight",
        "putSegment",
        "bytes",
        "",
        "contentType",
        "putManifestOrResource",
        "clear",
        "clearSegmentsOnly",
        "isCacheableRequest",
        "isLikelyPlaylistUrl",
        "startsWithExtM3u",
        "normalizeKey",
        "CachedResource",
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

.field public static final INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

.field private static final LIVE_MANIFEST_TTL_MS:J = 0xbb8L

.field private static final MAX_CACHE_BYTES:I = 0x4000000

.field public static final MAX_PREVIEW_TS_READ_BYTES:I = 0x226c80

.field public static final MAX_SINGLE_ENTRY_BYTES:I = 0xe00000

.field private static final SEGMENT_TTL_MS:J = 0x124f80L

.field private static final TAG:Ljava/lang/String; = "SharedSegmentCache"

.field private static final VOD_MANIFEST_TTL_MS:J = 0xdbba0L

.field private static final activePreviewNetworkFetches:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final inFlightLatches:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/CountDownLatch;",
            ">;"
        }
    .end annotation
.end field

.field private static final memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

.field private static volatile previewHlsSegmentStartTimesMs:[J

.field private static final previewSeekActive:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final userSeeking:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile vodHlsSegmentStartTimesMs:[J


# direct methods
.method public static synthetic $r8$lambda$50O1DkWEKwYVIU0y5lAW4SPn_cY(I)I
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->onPreviewNetworkFetchEnded$lambda$0(I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-direct {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;-><init>()V

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    .line 70
    new-instance v0, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    invoke-direct {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    .line 76
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->inFlightLatches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 77
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->userSeeking:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 78
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewSeekActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 79
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->activePreviewNetworkFetches:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 85
    new-array v0, v1, [J

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->vodHlsSegmentStartTimesMs:[J

    .line 87
    new-array v0, v1, [J

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewHlsSegmentStartTimesMs:[J

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic awaitInFlightOrGet$default(Lcom/gunes/tv/SharedPlaybackSegmentCache;Ljava/lang/String;JILjava/lang/Object;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const-wide/16 p2, 0xdac

    .line 214
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->awaitInFlightOrGet(Ljava/lang/String;J)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object p0

    return-object p0
.end method

.method private final normalizeKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 356
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static final onPreviewNetworkFetchEnded$lambda$0(I)I
    .locals 1

    add-int/lit8 p0, p0, -0x1

    const/4 v0, 0x0

    .line 173
    invoke-static {p0, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    return p0
.end method

.method public static synthetic putManifestOrResource$default(Lcom/gunes/tv/SharedPlaybackSegmentCache;Ljava/lang/String;[BLjava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 252
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V

    return-void
.end method

.method public static synthetic putSegment$default(Lcom/gunes/tv/SharedPlaybackSegmentCache;Ljava/lang/String;[BLjava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 238
    const-string/jumbo p3, "video/mp2t"

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putSegment(Ljava/lang/String;[BLjava/lang/String;)V

    return-void
.end method

.method private final startsWithExtM3u([B)Z
    .locals 4

    .line 351
    array-length v0, p1

    const/4 v1, 0x7

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    new-instance v0, Ljava/lang/String;

    .line 352
    array-length v1, p1

    const/16 v3, 0x10

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v2, v1, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/4 p1, 0x4

    new-array p1, p1, [C

    fill-array-data p1, :array_0

    invoke-static {v0, p1}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 353
    const-string v0, "#EXTM3U"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :array_0
    .array-data 2
        -0x101s
        0x20s
        0xas
        0xds
    .end array-data
.end method

.method public static synthetic updateVodHlsSegmentStartTimes$default(Lcom/gunes/tv/SharedPlaybackSegmentCache;Ljava/util/List;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 89
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->updateVodHlsSegmentStartTimes(Ljava/util/List;Z)V

    return-void
.end method


# virtual methods
.method public final awaitInFlightOrGet(Ljava/lang/String;J)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    .locals 3

    .line 215
    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->get(Ljava/lang/String;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 216
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 217
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->inFlightLatches:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 219
    :cond_1
    :try_start_0
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p2, p3, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 220
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->get(Ljava/lang/String;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v1
.end method

.method public final beginInFlight(Ljava/lang/String;)Z
    .locals 3

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 227
    invoke-direct {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 228
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 229
    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->inFlightLatches:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/CountDownLatch;

    if-nez p1, :cond_0

    return v1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final clear()V
    .locals 2

    .line 289
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    monitor-enter v0

    .line 290
    :try_start_0
    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;->evictAll()V

    .line 291
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 289
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final clearSegmentsOnly()V
    .locals 7

    .line 300
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    monitor-enter v0

    .line 301
    :try_start_0
    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;->snapshot()Ljava/util/Map;

    move-result-object v1

    .line 304
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    .line 305
    sget-object v4, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, v3}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isLikelyPlaylistUrl(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 306
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, "#EXT-X-KEY"

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_0

    .line 307
    invoke-virtual {v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v4

    array-length v4, v4

    const/high16 v5, 0x10000

    if-gt v4, v5, :cond_1

    goto :goto_0

    .line 309
    :cond_1
    sget-object v4, Lcom/gunes/tv/SharedPlaybackSegmentCache;->memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    invoke-virtual {v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v2

    array-length v2, v2

    goto :goto_0

    .line 317
    :cond_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final clearVodHlsSegmentStartTimes()V
    .locals 2

    const/4 v0, 0x0

    .line 103
    new-array v1, v0, [J

    sput-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->vodHlsSegmentStartTimesMs:[J

    .line 104
    new-array v0, v0, [J

    sput-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewHlsSegmentStartTimesMs:[J

    return-void
.end method

.method public final endInFlight(Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    invoke-direct {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 235
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->inFlightLatches:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/CountDownLatch;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_0
    return-void
.end method

.method public final get(Ljava/lang/String;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    .locals 6

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 196
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 197
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    monitor-enter v0

    .line 198
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 197
    monitor-exit v0

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    .line 201
    invoke-static {v2, v3, v4, v5, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->isExpired$default(Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;JILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 202
    monitor-enter v0

    .line 203
    :try_start_1
    invoke-virtual {v0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 202
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    :cond_2
    return-object v2

    :catchall_1
    move-exception p1

    .line 197
    monitor-exit v0

    throw p1
.end method

.method public final getAdjacentHlsSegmentStartsMs(JII)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JII)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 129
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewHlsSegmentStartTimesMs:[J

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    .line 130
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewHlsSegmentStartTimesMs:[J

    goto :goto_1

    .line 132
    :cond_1
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->vodHlsSegmentStartTimesMs:[J

    :goto_1
    move-object v3, v0

    .line 134
    array-length v0, v3

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    if-gtz p4, :cond_3

    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_3
    const-wide/16 v4, 0x0

    .line 135
    invoke-static {p1, p2, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v4

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 136
    invoke-static/range {v3 .. v9}, Lkotlin/collections/ArraysKt;->binarySearch$default([JJIIILjava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_4

    goto :goto_3

    :cond_4
    neg-int p1, p1

    add-int/lit8 p1, p1, -0x2

    .line 137
    invoke-static {p1, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    :goto_3
    invoke-static {v3}, Lkotlin/collections/ArraysKt;->getLastIndex([J)I

    move-result p2

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    if-ltz p3, :cond_5

    move p2, v2

    goto :goto_4

    :cond_5
    const/4 p2, -0x1

    .line 139
    :goto_4
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    if-gt v2, p4, :cond_7

    :goto_5
    mul-int v0, v2, p2

    add-int/2addr v0, p1

    if-ltz v0, :cond_6

    .line 142
    array-length v1, v3

    if-ge v0, v1, :cond_6

    .line 143
    aget-wide v0, v3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    if-eq v2, p4, :cond_7

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 146
    :cond_7
    check-cast p3, Ljava/util/List;

    return-object p3
.end method

.method public final isCacheableRequest(Ljava/lang/String;)Z
    .locals 5

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 322
    const-string v0, "file://"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "content://"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 323
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v4, "127.0.0.1"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "localhost"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x3f

    .line 327
    invoke-static {p1, v0, v3, v2, v3}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 330
    const-string v0, ".mkv"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".avi"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".webm"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v1
.end method

.method public final isCachedOrInFlight(Ljava/lang/String;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 163
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->get(Ljava/lang/String;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 164
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 165
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->inFlightLatches:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isLikelyPlaylistUrl(Ljava/lang/String;)Z
    .locals 6

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 337
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x3f

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 338
    invoke-static {p1, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 339
    const-string v3, ".m3u8"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 340
    const-string v5, "/master.txt"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 341
    const-string v5, "/playlist.txt"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 342
    const-string v5, "/index.txt"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 343
    check-cast p1, Ljava/lang/CharSequence;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {p1, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 344
    const-string v0, "nm.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 345
    const-string v0, "nl.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 346
    const-string v0, "m.php?v="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 347
    const-string/jumbo v0, "stream.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return v4

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public final isPreviewSeekActive()Z
    .locals 1

    .line 159
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewSeekActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public final isUserSeeking()Z
    .locals 1

    .line 153
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->userSeeking:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public final onPreviewNetworkFetchEnded()V
    .locals 2

    .line 173
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->activePreviewNetworkFetches:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Lcom/gunes/tv/SharedPlaybackSegmentCache$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->updateAndGet(Ljava/util/function/IntUnaryOperator;)I

    return-void
.end method

.method public final onPreviewNetworkFetchStarted()V
    .locals 1

    .line 169
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->activePreviewNetworkFetches:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method public final putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V
    .locals 9

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bytes"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    array-length v0, p2

    if-nez v0, :cond_0

    return-void

    :cond_0
    array-length v0, p2

    const/high16 v1, 0xe00000

    if-le v0, v1, :cond_1

    goto/16 :goto_5

    .line 254
    :cond_1
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isLikelyPlaylistUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 255
    array-length v0, p2

    const/high16 v1, 0x80000

    if-ge v0, v1, :cond_2

    invoke-direct {p0, p2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->startsWithExtM3u([B)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const-wide/32 v0, 0x124f80

    :goto_0
    move-wide v7, v0

    goto :goto_4

    .line 257
    :cond_3
    :goto_1
    new-instance v0, Ljava/lang/String;

    .line 258
    array-length v1, p2

    const v2, 0x8000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v4, 0x0

    invoke-direct {v0, p2, v4, v1, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 259
    array-length v1, p2

    if-le v1, v2, :cond_4

    new-instance v1, Ljava/lang/String;

    .line 260
    array-length v2, p2

    const/16 v3, 0x1000

    sub-int/2addr v2, v3

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p2, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_2

    :cond_4
    move-object v1, v0

    .line 264
    :goto_2
    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "#EXT-X-STREAM-INF"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_6

    .line 265
    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "#EXT-X-ENDLIST"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_6

    .line 266
    const-string v1, "#EXT-X-PLAYLIST-TYPE:VOD"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    const-wide/16 v0, 0xbb8

    goto :goto_0

    :cond_6
    :goto_3
    const-wide/32 v0, 0xdbba0

    goto :goto_0

    .line 276
    :goto_4
    invoke-direct {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 277
    new-instance v2, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    .line 280
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    move-object v3, p2

    move-object v4, p3

    .line 277
    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;-><init>([BLjava/lang/String;JJ)V

    .line 283
    sget-object p2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    monitor-enter p2

    .line 284
    :try_start_0
    invoke-virtual {p2, p1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    monitor-exit p2

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit p2

    throw p1

    :cond_7
    :goto_5
    return-void
.end method

.method public final putSegment(Ljava/lang/String;[BLjava/lang/String;)V
    .locals 7

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bytes"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    array-length v0, p2

    if-nez v0, :cond_0

    return-void

    :cond_0
    array-length v0, p2

    const/high16 v1, 0xe00000

    if-le v0, v1, :cond_1

    goto :goto_0

    .line 240
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 241
    new-instance v0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    .line 244
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/32 v5, 0x124f80

    move-object v1, p2

    move-object v2, p3

    .line 241
    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;-><init>([BLjava/lang/String;JJ)V

    .line 247
    sget-object p2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->memoryCache:Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;

    monitor-enter p2

    .line 248
    :try_start_0
    invoke-virtual {p2, p1, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 247
    monitor-exit p2

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit p2

    throw p1

    :cond_2
    :goto_0
    return-void
.end method

.method public final setPreviewSeekActive(Z)V
    .locals 1

    .line 156
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewSeekActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public final setUserSeeking(Z)V
    .locals 1

    .line 150
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->userSeeking:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public final snapToHlsSegmentStartMs(J)Ljava/lang/Long;
    .locals 9

    .line 112
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewHlsSegmentStartTimesMs:[J

    array-length v0, v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    .line 113
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewHlsSegmentStartTimesMs:[J

    goto :goto_1

    .line 115
    :cond_1
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->vodHlsSegmentStartTimesMs:[J

    :goto_1
    move-object v2, v0

    .line 117
    array-length v0, v2

    if-nez v0, :cond_2

    const/4 p1, 0x0

    return-object p1

    :cond_2
    const-wide/16 v3, 0x0

    .line 118
    invoke-static {p1, p2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 119
    invoke-static/range {v2 .. v8}, Lkotlin/collections/ArraysKt;->binarySearch$default([JJIIILjava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_3

    goto :goto_2

    :cond_3
    neg-int p1, p1

    add-int/lit8 p1, p1, -0x2

    .line 120
    invoke-static {p1, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 121
    :goto_2
    invoke-static {v2}, Lkotlin/collections/ArraysKt;->getLastIndex([J)I

    move-result p2

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    aget-wide p1, v2, p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public final updateVodHlsSegmentStartTimes(Ljava/util/List;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;",
            ">;Z)V"
        }
    .end annotation

    const-string/jumbo v0, "segments"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 91
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [J

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 93
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    iget-wide v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    const-wide/16 v5, 0x3e7

    add-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 96
    sput-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->previewHlsSegmentStartTimesMs:[J

    return-void

    .line 98
    :cond_2
    sput-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->vodHlsSegmentStartTimesMs:[J

    return-void
.end method

.method public final yieldIfPreviewFetchingFromNetwork()V
    .locals 4

    .line 182
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->userSeeking:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->activePreviewNetworkFetches:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v0, 0x0

    .line 184
    :goto_0
    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->userSeeking:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->activePreviewNetworkFetches:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-lez v2, :cond_1

    const-wide/16 v2, 0x12c

    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    const-wide/16 v2, 0x19

    .line 186
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    add-long/2addr v0, v2

    goto :goto_0

    :catch_0
    :cond_1
    :goto_1
    return-void
.end method
