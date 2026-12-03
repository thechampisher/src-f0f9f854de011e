.class public final Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;
.super Ljava/lang/Object;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;->ensureLocalExtractorInitialized()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSeekThumbnailProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SeekThumbnailProvider.kt\ncom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1890:1\n1#2:1891\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0008\u0010\u0008\u001a\u00020\u0003H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u0007H\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3",
        "Landroidx/media3/common/Player$Listener;",
        "onTimelineChanged",
        "",
        "timeline",
        "Landroidx/media3/common/Timeline;",
        "reason",
        "",
        "onRenderedFirstFrame",
        "onPlaybackStateChanged",
        "playbackState",
        "onPlayerError",
        "error",
        "Landroidx/media3/common/PlaybackException;",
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


# instance fields
.field final synthetic $exo:Landroidx/media3/exoplayer/ExoPlayer;

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;Landroidx/media3/exoplayer/ExoPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->$exo:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackStateChanged(I)V
    .locals 3

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 1254
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isExtractorTimelineReady$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1255
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setExtractorTimelineReady$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 1256
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1258
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$quantizeExtractorBucketMs(Lcom/gunes/tv/SeekThumbnailProvider;J)J

    move-result-wide v0

    .line 1259
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/Long;)V

    .line 1260
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isActiveSeekPrefetch$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result v2

    invoke-static {p1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$scheduleExtractorTimeout(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 1261
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->$exo:Landroidx/media3/exoplayer/ExoPlayer;

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;

    invoke-interface {p1, v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1263
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getHasCurrentSeekDispatchedFrame$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1264
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getCaptureFrameRunnable$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 3

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1270
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u26a0\ufe0f Yerel \u00f6nizleme oynat\u0131c\u0131s\u0131 hatas\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SeekThumbnail"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1271
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getExtractorSeekTimeoutRunnable$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1272
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/Long;)V

    .line 1273
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setActiveSeekPrefetch$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 1274
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setQueuedSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/Long;)V

    .line 1275
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getPrefetchQueueBuckets$p(Lcom/gunes/tv/SeekThumbnailProvider;)Lkotlin/collections/ArrayDeque;

    move-result-object p1

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 1276
    sget-object p1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setPreviewSeekActive(Z)V

    .line 1277
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setExtractorFailed$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 1278
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$releaseExtractorOnly(Lcom/gunes/tv/SeekThumbnailProvider;)V

    return-void
.end method

.method public onRenderedFirstFrame()V
    .locals 4

    .line 1243
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1244
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setHasCurrentSeekDispatchedFrame$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 1245
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isActiveSeekPrefetch$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1246
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->getOnLiveTextureFrameRendered()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 1248
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getCaptureFrameRunnable$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public onTimelineChanged(Landroidx/media3/common/Timeline;I)V
    .locals 2

    const-string/jumbo p2, "timeline"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1230
    invoke-virtual {p1}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isExtractorTimelineReady$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1231
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setExtractorTimelineReady$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 1232
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1234
    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {p2, v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$quantizeExtractorBucketMs(Lcom/gunes/tv/SeekThumbnailProvider;J)J

    move-result-wide p1

    .line 1235
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/Long;)V

    .line 1236
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isActiveSeekPrefetch$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$scheduleExtractorTimeout(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 1237
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;->$exo:Landroidx/media3/exoplayer/ExoPlayer;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;

    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
