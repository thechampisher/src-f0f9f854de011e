.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;
.super Ljava/lang/Object;
.source "ProgressiveDownloader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader$ProgressForwarder;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE_BYTES:I = 0x20000


# instance fields
.field private final cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

.field private final cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

.field private final dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

.field private final dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private final isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;)V
    .locals 8

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    const-wide/16 v4, -0x1

    const/4 v7, 0x4

    const-wide/16 v2, 0x0

    move-object v1, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 65
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->getCache()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 66
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->createCacheDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    .line 67
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->getCacheKeyFactory()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 68
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->getPriorityTaskManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    .line 69
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 95
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public download(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    const/16 v1, -0x3e8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->add(I)V

    .line 77
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    const/high16 v0, 0x20000

    new-array v6, v0, [B

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    move-object v9, p1

    goto :goto_0

    .line 85
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader$ProgressForwarder;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader$ProgressForwarder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;)V

    move-object v9, v0

    :goto_0
    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v11, 0x1

    const/16 v8, -0x3e8

    .line 77
    invoke-static/range {v2 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->cache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;Ljava/util/concurrent/atomic/AtomicBoolean;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->remove(I)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->remove(I)V

    .line 90
    throw p1
.end method

.method public remove()V
    .locals 3

    .line 100
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->remove(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    return-void
.end method
