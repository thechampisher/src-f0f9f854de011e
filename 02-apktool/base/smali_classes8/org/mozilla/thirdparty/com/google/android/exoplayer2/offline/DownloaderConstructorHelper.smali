.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;
.super Ljava/lang/Object;
.source "DownloaderConstructorHelper.java"


# instance fields
.field private final cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

.field private final cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

.field private final offlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

.field private final onlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

.field private final priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 49
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 76
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V
    .locals 8

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p5, :cond_0

    .line 107
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/PriorityDataSourceFactory;

    const/16 v2, -0x3e8

    invoke-direct {v0, p2, p5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/PriorityDataSourceFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;I)V

    move-object v2, v0

    goto :goto_0

    :cond_0
    move-object v2, p2

    :goto_0
    if-eqz p3, :cond_1

    move-object v3, p3

    goto :goto_1

    .line 113
    :cond_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;-><init>()V

    move-object v3, v0

    :goto_1
    if-nez p4, :cond_2

    .line 115
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSinkFactory;

    const-wide/32 v4, 0x500000

    invoke-direct {v0, p1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSinkFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;J)V

    move-object v4, v0

    goto :goto_2

    :cond_2
    move-object v4, p4

    .line 118
    :goto_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, p1

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->onlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    .line 127
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->offlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    .line 136
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 137
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    .line 138
    iput-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    return-void
.end method


# virtual methods
.method public createCacheDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;
    .locals 1

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->onlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;->createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    move-result-object v0

    return-object v0
.end method

.method public createOfflineCacheDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->offlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;->createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    move-result-object v0

    return-object v0
.end method

.method public getCache()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    return-object v0
.end method

.method public getCacheKeyFactory()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;
    .locals 1

    .line 148
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->DEFAULT_CACHE_KEY_FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    return-object v0
.end method

.method public getPriorityTaskManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .locals 1

    .line 155
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;-><init>()V

    return-object v0
.end method
