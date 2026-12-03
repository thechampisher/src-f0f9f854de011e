.class final Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HlsVideoDownloader.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader;->downloadHls(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHlsVideoDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$downloadHls$job$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1798:1\n1#2:1799\n295#3,2:1800\n1563#3:1802\n1634#3,3:1803\n*S KotlinDebug\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$downloadHls$job$1\n*L\n240#1:1800,2\n259#1:1802\n259#1:1803,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1"
    f = "HlsVideoDownloader.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x15f
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "target",
        "offlineDir",
        "analysis",
        "defaultQuality",
        "effectiveVideoUrl",
        "effectiveVideoCodec",
        "audioTracksToDownload",
        "totalDownloadedBytes",
        "lastSpeedCalcTime",
        "lastSpeedCalcBytes",
        "currentSpeedText",
        "lastUiUpdateTime",
        "uiLock",
        "progressCallback",
        "completedVideoSegs",
        "totalVideoSegs",
        "completedAudioTracks",
        "currentAudioSegs",
        "currentAudioTotalSegs",
        "reportCombinedProgress",
        "videoResult",
        "downloadedAudios",
        "effectiveBandwidth",
        "hasAudioRenditions",
        "audioTrackCount"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "L$13",
        "L$14",
        "L$15",
        "L$16",
        "L$17",
        "L$18",
        "L$19",
        "L$20",
        "L$21",
        "L$22",
        "J$0",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $builder:Landroidx/core/app/NotificationCompat$Builder;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $fileName:Ljava/lang/String;

.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $m3u8Url:Ljava/lang/String;

.field final synthetic $notificationId:I

.field final synthetic $notificationManager:Landroidx/core/app/NotificationManagerCompat;

.field final synthetic $onComplete:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $posterUrl:Ljava/lang/String;

.field final synthetic $selectedBandwidth:Ljava/lang/Long;

.field final synthetic $selectedQualityLabel:Ljava/lang/String;

.field final synthetic $selectedVideoCodec:Ljava/lang/String;

.field final synthetic $selectedVideoPlaylistUrl:Ljava/lang/String;

.field final synthetic $subtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $title:Ljava/lang/String;

.field I$0:I

.field I$1:I

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$12:Ljava/lang/Object;

.field L$13:Ljava/lang/Object;

.field L$14:Ljava/lang/Object;

.field L$15:Ljava/lang/Object;

.field L$16:Ljava/lang/Object;

.field L$17:Ljava/lang/Object;

.field L$18:Ljava/lang/Object;

.field L$19:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$20:Ljava/lang/Object;

.field L$21:Ljava/lang/Object;

.field L$22:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$AF4ImUvWm2jxPqfX89xw7fsYh3s(Lkotlin/jvm/functions/Function3;III)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->invokeSuspend$lambda$10$0(Lkotlin/jvm/functions/Function3;III)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pEGgGctGgpvdpvshKq1g66Eb5-o(Ljava/lang/Object;Lkotlin/jvm/internal/Ref$LongRef;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;Landroidx/core/app/NotificationManagerCompat;IIII)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p12}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->invokeSuspend$lambda$8(Ljava/lang/Object;Lkotlin/jvm/internal/Ref$LongRef;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;Landroidx/core/app/NotificationManagerCompat;IIII)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sv07nHWOugry_tv3-ooHUOjOfPg(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;ZILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function3;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->invokeSuspend$lambda$9(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;ZILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function3;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Landroidx/core/app/NotificationManagerCompat;ILkotlin/jvm/functions/Function0;Landroidx/core/app/NotificationCompat$Builder;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/core/app/NotificationManagerCompat;",
            "I",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/core/app/NotificationCompat$Builder;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoPlaylistUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$m3u8Url:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoCodec:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedBandwidth:Ljava/lang/Long;

    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$subtitles:Ljava/util/List;

    iput-object p8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$fileName:Ljava/lang/String;

    iput-object p9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$headers:Ljava/util/Map;

    iput-object p10, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationManager:Landroidx/core/app/NotificationManagerCompat;

    iput p11, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationId:I

    iput-object p12, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    iput-object p13, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$builder:Landroidx/core/app/NotificationCompat$Builder;

    iput-object p14, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedQualityLabel:Ljava/lang/String;

    iput-object p15, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$posterUrl:Ljava/lang/String;

    const/4 p1, 0x2

    move-object/from16 p2, p16

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$10$0(Lkotlin/jvm/functions/Function3;III)Lkotlin/Unit;
    .locals 1

    .line 345
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p3, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p0, p1, p2, p3}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$8(Ljava/lang/Object;Lkotlin/jvm/internal/Ref$LongRef;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;Landroidx/core/app/NotificationManagerCompat;IIII)Lkotlin/Unit;
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move/from16 v5, p10

    move/from16 v9, p12

    const-string v10, "%"

    .line 270
    monitor-enter p0

    .line 271
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 272
    iget-wide v11, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v11, v6, v11

    const-wide/16 v13, 0x320

    cmp-long v4, v11, v13

    if-ltz v4, :cond_0

    .line 273
    iget-wide v11, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v11, v6, v11

    long-to-double v11, v11

    const-wide v13, 0x408f400000000000L    # 1000.0

    div-double/2addr v11, v13

    .line 274
    invoke-virtual/range {p2 .. p2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v13

    move-wide v15, v11

    iget-wide v11, v1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long/2addr v13, v11

    long-to-double v11, v13

    div-double/2addr v11, v15

    double-to-long v11, v11

    const-wide/16 v13, 0x0

    .line 275
    invoke-static {v11, v12, v13, v14}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v11

    .line 276
    sget-object v4, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-static {v4, v11, v12}, Lcom/gunes/tv/HlsVideoDownloader;->access$formatSpeed(Lcom/gunes/tv/HlsVideoDownloader;J)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 278
    iput-wide v6, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 279
    invoke-virtual/range {p2 .. p2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v11

    iput-wide v11, v1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 282
    :cond_0
    iget-wide v0, v3, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v0, v6, v0

    const-wide/16 v11, 0x15e

    cmp-long v0, v0, v11

    const/16 v1, 0x64

    if-gez v0, :cond_1

    if-lt v5, v1, :cond_2

    .line 283
    :cond_1
    iput-wide v6, v3, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 284
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    .line 286
    new-instance v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    .line 289
    iget-object v4, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    const/4 v4, 0x1

    .line 291
    invoke-static {v9, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    move-object/from16 v4, p6

    move/from16 v7, p11

    .line 286
    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    check-cast v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    move-object/from16 v4, p6

    .line 284
    invoke-virtual {v0, v4, v3}, Lcom/gunes/tv/VideoDownloadManager;->updateStatus(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    const/4 v0, 0x0

    move-object/from16 v3, p7

    .line 295
    invoke-virtual {v3, v1, v5, v0}, Landroidx/core/app/NotificationCompat$Builder;->setProgress(IIZ)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 296
    iget-object v1, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ") ["

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, p11

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    :try_start_1
    invoke-virtual {v3}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    move-object/from16 v1, p8

    move/from16 v2, p9

    invoke-virtual {v1, v2, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 301
    :catch_0
    :cond_2
    :try_start_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 270
    monitor-exit p0

    .line 302
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catchall_0
    move-exception v0

    .line 270
    monitor-exit p0

    throw v0
.end method

.method private static final invokeSuspend$lambda$9(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;ZILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function3;)Lkotlin/Unit;
    .locals 14

    move/from16 v0, p3

    .line 315
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    .line 316
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    int-to-double v4, v1

    int-to-double v6, v2

    div-double/2addr v4, v6

    const/4 v6, 0x0

    const/16 v7, 0x63

    if-eqz p2, :cond_0

    if-lez v0, :cond_0

    .line 320
    invoke-virtual/range {p4 .. p4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    .line 321
    invoke-virtual/range {p5 .. p5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v9

    .line 322
    invoke-virtual/range {p6 .. p6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v10

    invoke-static {v10, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    int-to-double v10, v8

    int-to-double v8, v9

    int-to-double v12, v3

    div-double/2addr v8, v12

    add-double/2addr v10, v8

    int-to-double v8, v0

    div-double/2addr v10, v8

    const-wide/16 v8, 0x0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    move-wide/from16 p2, v8

    move-wide p0, v10

    move-wide/from16 p4, v12

    .line 323
    invoke-static/range {p0 .. p5}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v8

    const-wide v10, 0x3feb333333333333L    # 0.85

    mul-double/2addr v4, v10

    const-wide v10, 0x3fc1eb851eb851ecL    # 0.14

    mul-double/2addr v8, v10

    add-double/2addr v4, v8

    const/16 v0, 0x64

    int-to-double v8, v0

    mul-double/2addr v4, v8

    double-to-int v0, v4

    .line 324
    invoke-static {v0, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    goto :goto_0

    :cond_0
    int-to-double v8, v7

    mul-double/2addr v4, v8

    double-to-int v0, v4

    .line 326
    invoke-static {v0, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 328
    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, p7

    invoke-interface {v3, v0, v1, v2}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;

    iget-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    iget-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoPlaylistUrl:Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$m3u8Url:Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoCodec:Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedBandwidth:Ljava/lang/Long;

    iget-object v8, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$subtitles:Ljava/util/List;

    iget-object v9, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$fileName:Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$headers:Ljava/util/Map;

    iget-object v11, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationManager:Landroidx/core/app/NotificationManagerCompat;

    iget v12, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationId:I

    iget-object v13, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    iget-object v14, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$builder:Landroidx/core/app/NotificationCompat$Builder;

    iget-object v15, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedQualityLabel:Ljava/lang/String;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$posterUrl:Ljava/lang/String;

    move-object/from16 v17, v16

    move-object/from16 v16, v1

    move-object/from16 v1, v17

    move-object/from16 v17, p2

    invoke-direct/range {v1 .. v17}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Landroidx/core/app/NotificationManagerCompat;ILkotlin/jvm/functions/Function0;Landroidx/core/app/NotificationCompat$Builder;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v2, v1

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$0:Ljava/lang/Object;

    move-object v1, v2

    check-cast v1, Lkotlin/coroutines/Continuation;

    return-object v1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 49

    move-object/from16 v1, p0

    const-string v2, "Master manifesto analizi ba\u015far\u0131s\u0131z oldu ("

    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$0:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 209
    iget v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->label:I

    const-string v5, "build(...)"

    const-string v6, "gunes_tv_video_downloads"

    const-string v11, "HlsVideoDownloader"

    const/4 v12, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v12, :cond_0

    iget-wide v13, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$22:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$21:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$20:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/functions/Function0;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$19:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$18:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$17:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$16:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$15:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$14:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/functions/Function3;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$12:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$11:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$10:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$9:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$8:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$7:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$5:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$4:Ljava/lang/Object;

    check-cast v15, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    iget-object v15, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$3:Ljava/lang/Object;

    check-cast v15, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$2:Ljava/lang/Object;

    check-cast v10, Ljava/io/File;

    iget-object v7, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v20, v3

    move-object/from16 v26, v4

    move-object/from16 v40, v5

    move-object/from16 v17, v6

    :goto_0
    move-object/from16 v25, v0

    move-wide/from16 v27, v13

    goto/16 :goto_10

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 210
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 211
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    invoke-static {v0, v10}, Lcom/gunes/tv/HlsVideoDownloader;->access$cleanOrphanTempFiles(Lcom/gunes/tv/HlsVideoDownloader;Landroid/content/Context;)V

    .line 212
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    iget-object v13, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v10, v13}, Lcom/gunes/tv/VideoDownloadManager;->cleanOfflineHlsDir(Landroid/content/Context;Ljava/lang/String;)V

    .line 213
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    iget-object v13, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v10, v13}, Lcom/gunes/tv/VideoDownloadManager;->getOfflineHlsDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v31

    invoke-virtual/range {v31 .. v31}, Ljava/io/File;->mkdirs()Z

    .line 217
    :try_start_1
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$m3u8Url:Ljava/lang/String;

    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$headers:Ljava/util/Map;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_9
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    sget-object v13, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 218
    sget-object v13, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-virtual {v13, v0, v10}, Lcom/gunes/tv/HlsVideoDownloader;->analyzeMasterManifest(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    move-result-object v0

    .line 217
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 219
    :goto_1
    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$m3u8Url:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedBandwidth:Ljava/lang/Long;

    iget-object v14, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoCodec:Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoPlaylistUrl:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v16
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_9
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-string v26, "avc1.64001f,mp4a.40.2"

    const-wide/32 v27, 0x2625a0

    if-nez v16, :cond_2

    const-wide/16 v37, 0x0

    goto :goto_5

    .line 220
    :cond_2
    :try_start_4
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v37, 0x0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), do\u011frudan tekil ak\u0131\u015f olarak indirilecek."

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    new-instance v16, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    .line 224
    new-instance v39, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 225
    const-string v40, "Otomatik"

    if-eqz v13, :cond_3

    .line 227
    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    move-wide/from16 v42, v8

    goto :goto_2

    :cond_3
    move-wide/from16 v42, v27

    :goto_2
    if-nez v14, :cond_4

    move-object/from16 v44, v26

    goto :goto_3

    :cond_4
    move-object/from16 v44, v14

    :goto_3
    if-nez v15, :cond_5

    move-object/from16 v45, v10

    goto :goto_4

    :cond_5
    move-object/from16 v45, v15

    :goto_4
    const/16 v47, 0x0

    const/16 v48, 0x1f4

    const/16 v41, 0x2d0

    const/16 v46, 0x0

    .line 224
    invoke-direct/range {v39 .. v48}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;-><init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 223
    invoke-static/range {v39 .. v39}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v18

    .line 235
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v19

    .line 236
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v20

    const/16 v24, 0x20

    const/16 v25, 0x0

    const-wide v21, 0x40b5180000000000L    # 5400.0

    const/16 v23, 0x0

    move-object/from16 v17, v10

    .line 221
    invoke-direct/range {v16 .. v25}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v16

    .line 219
    :goto_5
    move-object v15, v0

    check-cast v15, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    .line 240
    invoke-virtual {v15}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getQualities()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1800
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 241
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getCodecs()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    const-string v10, "avc"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-nez v9, :cond_8

    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getCodecs()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    const-string v9, "h264"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v8, v9, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_6

    goto :goto_6

    :cond_7
    const/4 v2, 0x0

    .line 240
    :cond_8
    :goto_6
    check-cast v2, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    if-nez v2, :cond_9

    .line 242
    invoke-virtual {v15}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getQualities()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    :cond_9
    move-object/from16 v29, v2

    .line 244
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoPlaylistUrl:Ljava/lang/String;

    if-eqz v0, :cond_b

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_7

    :cond_a
    const/4 v0, 0x0

    :goto_7
    if-nez v0, :cond_d

    :cond_b
    if-eqz v29, :cond_c

    .line 245
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getPlaylistUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    .line 246
    :cond_c
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$m3u8Url:Ljava/lang/String;

    .line 247
    :cond_d
    :goto_8
    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedVideoCodec:Ljava/lang/String;

    if-eqz v2, :cond_f

    move-object v8, v2

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_e

    goto :goto_9

    :cond_e
    const/4 v2, 0x0

    :goto_9
    if-nez v2, :cond_11

    :cond_f
    if-eqz v29, :cond_10

    .line 248
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getCodecs()Ljava/lang/String;

    move-result-object v2

    goto :goto_a

    :cond_10
    move-object/from16 v2, v26

    .line 250
    :cond_11
    :goto_a
    iget-object v8, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedBandwidth:Ljava/lang/Long;

    if-eqz v8, :cond_13

    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    cmp-long v9, v9, v37

    if-lez v9, :cond_12

    goto :goto_b

    :cond_12
    const/4 v8, 0x0

    :goto_b
    if-eqz v8, :cond_13

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_c

    :cond_13
    if-eqz v29, :cond_14

    .line 251
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getBandwidth()J

    move-result-wide v8

    :goto_c
    move-wide v13, v8

    goto :goto_d

    :cond_14
    move-wide/from16 v13, v27

    .line 254
    :goto_d
    invoke-virtual {v15}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getAudioTracks()Ljava/util/List;

    move-result-object v30

    .line 255
    move-object/from16 v8, v30

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    xor-int/lit8 v17, v8, 0x1

    .line 259
    invoke-interface/range {v30 .. v30}, Ljava/util/List;->size()I

    move-result v8

    move-object/from16 v9, v30

    check-cast v9, Ljava/lang/Iterable;

    .line 1802
    new-instance v10, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .line 1803
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_15

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1804
    check-cast v12, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    .line 259
    invoke-virtual {v12}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getName()Ljava/lang/String;

    move-result-object v12

    .line 1804
    invoke-interface {v10, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 1805
    :cond_15
    check-cast v10, Ljava/util/List;

    .line 259
    iget-object v9, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$subtitles:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v15}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getSubtitleTracks()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    add-int/2addr v9, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_9
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object/from16 v40, v5

    :try_start_5
    const-string/jumbo v5, "\ud83c\udfac \u0130ndirme Plan\u0131 -> Video: "

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " | Ses Dilleri ("

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "): "

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " | Altyaz\u0131lar: "

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 257
    invoke-static {v11, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    new-instance v5, Ljava/util/concurrent/atomic/AtomicLong;

    move-wide/from16 v8, v37

    invoke-direct {v5, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 263
    new-instance v8, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iput-wide v9, v8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 264
    new-instance v22, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct/range {v22 .. v22}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 265
    new-instance v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v9}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const-string v10, "Hesaplan\u0131yor..."

    iput-object v10, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 266
    new-instance v24, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct/range {v24 .. v24}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 267
    new-instance v19, Ljava/lang/Object;

    invoke-direct/range {v19 .. v19}, Ljava/lang/Object;-><init>()V

    .line 269
    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$builder:Landroidx/core/app/NotificationCompat$Builder;

    move-object/from16 v21, v5

    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationManager:Landroidx/core/app/NotificationManagerCompat;

    move-object/from16 v27, v5

    iget v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationId:I

    new-instance v18, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;

    move/from16 v28, v5

    move-object/from16 v20, v8

    move-object/from16 v23, v9

    move-object/from16 v25, v10

    move-object/from16 v26, v12

    invoke-direct/range {v18 .. v28}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;Lkotlin/jvm/internal/Ref$LongRef;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;Landroidx/core/app/NotificationManagerCompat;I)V

    move-object/from16 v41, v19

    move-object/from16 v8, v20

    move-object/from16 v9, v22

    move-object/from16 v10, v23

    move-object/from16 v12, v24

    move-object/from16 p1, v21

    .line 305
    sget-object v5, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    move-object/from16 v42, v8

    iget-object v8, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    move-object/from16 v43, v9

    iget-object v9, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$fileName:Ljava/lang/String;

    invoke-static {v5, v8, v9}, Lcom/gunes/tv/HlsVideoDownloader;->access$openOutputTarget(Lcom/gunes/tv/HlsVideoDownloader;Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    move-result-object v5

    iput-object v5, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 307
    new-instance v5, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v8, 0x0

    invoke-direct {v5, v8}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 308
    new-instance v9, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v8, 0x1

    invoke-direct {v9, v8}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 309
    new-instance v8, Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v26, v5

    const/4 v5, 0x0

    invoke-direct {v8, v5}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    move-object/from16 v21, v8

    .line 310
    new-instance v8, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v8, v5}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 311
    new-instance v5, Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v22, v8

    const/4 v8, 0x1

    invoke-direct {v5, v8}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 312
    invoke-interface/range {v30 .. v30}, Ljava/util/List;->size()I

    move-result v20

    .line 314
    new-instance v16, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda1;

    move-object/from16 v23, v5

    move/from16 v19, v17

    move-object/from16 v24, v18

    move-object/from16 v17, v26

    move-object/from16 v18, v9

    invoke-direct/range {v16 .. v24}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;ZILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function3;)V

    move-object/from16 v26, v17

    move/from16 v17, v19

    move/from16 v8, v20

    move-object/from16 v33, v23

    move-object/from16 v5, v24

    .line 332
    new-instance v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v9}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 333
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v35, v19

    check-cast v35, Ljava/util/List;

    .line 335
    invoke-virtual {v15}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive()Z

    move-result v19

    if-eqz v19, :cond_16

    .line 336
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "\ud83d\udce6 Do\u011frudan (Progressive) video dosyas\u0131 indiriliyor: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    new-instance v4, Ljava/io/BufferedOutputStream;

    iget-object v8, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getStream()Ljava/io/OutputStream;

    move-result-object v8

    const/high16 v10, 0x80000

    invoke-direct {v4, v8, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iget-object v8, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$headers:Ljava/util/Map;

    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    .line 338
    sget-object v16, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 341
    move-object/from16 v19, v4

    check-cast v19, Ljava/io/OutputStream;

    .line 338
    new-instance v12, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda2;

    invoke-direct {v12, v5}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function3;)V

    move-object/from16 v21, p1

    move-object/from16 v17, v0

    move-object/from16 v18, v8

    move-object/from16 v20, v10

    move-object/from16 v22, v12

    invoke-static/range {v16 .. v22}, Lcom/gunes/tv/HlsVideoDownloader;->access$downloadProgressiveToStream(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function3;)V

    .line 348
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->flush()V

    .line 337
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move-object/from16 v20, v3

    move-object/from16 v17, v6

    move-object v5, v9

    move-object/from16 v9, v31

    move-object/from16 v0, v35

    goto/16 :goto_f

    :cond_16
    move-object/from16 v23, p1

    move-object/from16 v19, v0

    move-object/from16 v27, v16

    .line 351
    new-instance v16, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;

    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$headers:Ljava/util/Map;

    move-object/from16 v44, v5

    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    move-object/from16 v20, v5

    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$m3u8Url:Ljava/lang/String;

    move-object/from16 v24, v5

    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedQualityLabel:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_8
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/16 v36, 0x0

    move-object/from16 v28, v5

    move-object/from16 v25, v18

    move-object/from16 v34, v21

    move-object/from16 v32, v22

    move-object/from16 v21, v0

    move-object/from16 v18, v9

    move-object/from16 v22, v20

    move-object/from16 v20, v7

    :try_start_6
    invoke-direct/range {v16 .. v36}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;-><init>(ZLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/Map;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;Ljava/util/List;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object/from16 v5, v18

    move-object/from16 v21, v23

    move-object/from16 v18, v25

    move-object/from16 v9, v31

    move-object/from16 v22, v32

    move-object/from16 v0, v35

    move-object/from16 v23, v10

    move/from16 v10, v17

    move-object/from16 v17, v16

    move-object/from16 v16, v27

    move-object/from16 v24, v12

    :try_start_7
    move-object/from16 v12, v17

    check-cast v12, Lkotlin/jvm/functions/Function2;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_8
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v17, v6

    :try_start_8
    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$2:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$3:Ljava/lang/Object;

    move-object/from16 v20, v3

    invoke-static/range {v29 .. v29}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$5:Ljava/lang/Object;

    iput-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v30 .. v30}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v42 .. v42}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$9:Ljava/lang/Object;

    invoke-static/range {v43 .. v43}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$10:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$11:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$12:Ljava/lang/Object;

    invoke-static/range {v41 .. v41}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$13:Ljava/lang/Object;

    invoke-static/range {v44 .. v44}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$14:Ljava/lang/Object;

    invoke-static/range {v26 .. v26}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$15:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$16:Ljava/lang/Object;

    invoke-static/range {v34 .. v34}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$17:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$18:Ljava/lang/Object;

    invoke-static/range {v33 .. v33}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$19:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$20:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$21:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->L$22:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->J$0:J

    iput v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->I$0:I

    iput v8, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->I$1:I

    const/4 v8, 0x1

    iput v8, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->label:I

    invoke-static {v12, v6}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v4, :cond_17

    return-object v4

    :cond_17
    :goto_f
    move-object/from16 v26, v2

    move-object v2, v5

    move-object v10, v9

    goto/16 :goto_0

    .line 450
    :goto_10
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/16 v39, 0x1

    invoke-static/range {v39 .. v39}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    invoke-static/range {v20 .. v20}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 455
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    iget-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    const/4 v8, 0x1

    invoke-virtual {v0, v3, v8}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->finish(Landroid/content/Context;Z)V

    .line 458
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    const-string v3, "GunesTV"

    if-eqz v0, :cond_18

    :try_start_9
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v37, 0x0

    cmp-long v0, v4, v37

    if-lez v0, :cond_18

    .line 459
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    move-object v4, v0

    const-wide/16 v37, 0x0

    goto :goto_12

    .line 461
    :cond_18
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 462
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$fileName:Ljava/lang/String;

    invoke-direct {v4, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 463
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v37, 0x0

    cmp-long v0, v5, v37

    if-lez v0, :cond_1a

    .line 464
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_11

    :cond_19
    const-wide/16 v37, 0x0

    .line 466
    :cond_1a
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getMediaUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1b

    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    :cond_1b
    :goto_11
    move-object v4, v0

    .line 472
    :goto_12
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v24, v0

    check-cast v24, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    .line 473
    invoke-virtual {v15}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive()Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    const-string/jumbo v2, "toString(...)"

    if-eqz v0, :cond_1c

    .line 474
    :try_start_a
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v0, Ljava/io/File;

    const-string v5, "progressive.ok"

    invoke-direct {v0, v10, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "ok"

    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, v5, v6}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_13

    :catchall_1
    move-exception v0

    :try_start_b
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    :cond_1c
    if-eqz v24, :cond_1d

    .line 475
    invoke-virtual/range {v24 .. v24}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getSegments()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 476
    sget-object v21, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 478
    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v23, v0

    move-object/from16 v22, v10

    .line 476
    invoke-static/range {v21 .. v28}, Lcom/gunes/tv/HlsVideoDownloader;->access$writeLocalOfflineHlsPackage(Lcom/gunes/tv/HlsVideoDownloader;Ljava/io/File;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;Ljava/util/List;Ljava/lang/String;J)V

    move-object/from16 v33, v22

    goto :goto_14

    :cond_1d
    :goto_13
    move-object/from16 v33, v10

    .line 487
    :goto_14
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$fileName:Ljava/lang/String;

    const-string v5, "."
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    const/4 v6, 0x2

    const/4 v8, 0x0

    :try_start_c
    invoke-static {v0, v5, v8, v6, v8}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v32
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 489
    :try_start_d
    sget-object v27, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 490
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    .line 491
    invoke-virtual {v15}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getSubtitleTracks()Ljava/util/List;

    move-result-object v29

    .line 492
    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$subtitles:Ljava/util/List;

    .line 493
    iget-object v6, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$headers:Ljava/util/Map;

    move-object/from16 v28, v0

    move-object/from16 v30, v5

    move-object/from16 v31, v6

    .line 489
    invoke-static/range {v27 .. v33}, Lcom/gunes/tv/HlsVideoDownloader;->access$downloadAndSaveAllSubtitles(Lcom/gunes/tv/HlsVideoDownloader;Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/io/File;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    move-object/from16 v9, v33

    goto :goto_15

    :catch_0
    move-exception v0

    move-object/from16 v9, v33

    .line 498
    :try_start_e
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Altyaz\u0131 kaydetme uyar\u0131s\u0131: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_4
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 503
    :goto_15
    :try_start_f
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 504
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$fileName:Ljava/lang/String;

    invoke-direct {v5, v6, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 506
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v5

    goto :goto_16

    .line 507
    :cond_1e
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_16

    .line 508
    :cond_1f
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getFile()Ljava/io/File;

    move-result-object v5

    .line 510
    :goto_16
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    iget-object v6, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$posterUrl:Ljava/lang/String;

    iget-object v10, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$selectedQualityLabel:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$fileName:Ljava/lang/String;

    .line 511
    const-string/jumbo v13, "title"

    invoke-virtual {v0, v13, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 512
    const-string v3, "posterUrl"

    if-nez v6, :cond_20

    const-string v6, ""

    :cond_20
    invoke-virtual {v0, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 513
    const-string/jumbo v3, "quality"

    if-nez v10, :cond_21

    const-string v10, "Otomatik"

    :cond_21
    invoke-virtual {v0, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 514
    const-string v3, "downloadedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-virtual {v0, v3, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 515
    const-string v3, "fileSizeBytes"

    if-eqz v5, :cond_22

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    goto :goto_17

    :cond_22
    move-wide/from16 v5, v37

    :goto_17
    invoke-virtual {v0, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 516
    const-string v3, "fileName"

    invoke-virtual {v0, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 518
    new-instance v3, Ljava/io/File;

    const-string v5, "metadata.json"

    invoke-direct {v3, v9, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v3, v0, v2}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_1
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    goto :goto_18

    :catch_1
    move-exception v0

    .line 520
    :try_start_10
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "metadata.json yazma uyar\u0131s\u0131: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    :goto_18
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    .line 524
    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    .line 525
    new-instance v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v6}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getDisplayPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v5, v4, v6}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    check-cast v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 523
    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/VideoDownloadManager;->updateStatus(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    .line 528
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationManager:Landroidx/core/app/NotificationManagerCompat;

    iget v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationId:I

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V

    .line 530
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_4
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    move-object/from16 v3, v17

    :try_start_11
    invoke-direct {v0, v2, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 531
    const-string/jumbo v2, "\u0130ndirme Tamamland\u0131"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 532
    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (\u0130ndirilenler/GunesTV klas\u00f6r\u00fcne kaydedildi)"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 533
    sget v2, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 534
    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 535
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_3
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    move-object/from16 v2, v40

    :try_start_12
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_5
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    .line 538
    :try_start_13
    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationManager:Landroidx/core/app/NotificationManagerCompat;

    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getNotificationIdGen$p()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v5

    invoke-virtual {v4, v5, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_13} :catch_2
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_5
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    .line 541
    :catch_2
    :try_start_14
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getDisplayPath()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u2705 HLS indirme s\u0131f\u0131r birle\u015ftirme beklemesiyle tamamland\u0131: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_5
    .catchall {:try_start_14 .. :try_end_14} :catchall_2

    .line 571
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getActiveJobs$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_29

    :goto_19
    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_23

    :catch_3
    move-exception v0

    goto :goto_1a

    :catch_4
    move-exception v0

    move-object/from16 v3, v17

    :goto_1a
    move-object/from16 v2, v40

    goto :goto_1d

    :cond_23
    move-object/from16 v3, v17

    move-object/from16 v2, v40

    const/4 v8, 0x0

    .line 451
    :try_start_15
    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v4, "Kullan\u0131c\u0131 taraf\u0131ndan iptal edildi"

    invoke-direct {v0, v4}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_5
    .catchall {:try_start_15 .. :try_end_15} :catchall_2

    :catch_5
    move-exception v0

    goto :goto_1d

    :catch_6
    move-exception v0

    move-object/from16 v3, v17

    :goto_1b
    move-object/from16 v2, v40

    goto :goto_1c

    :catch_7
    move-exception v0

    move-object v3, v6

    move-object/from16 v7, v20

    goto :goto_1b

    :catch_8
    move-exception v0

    move-object v3, v6

    goto :goto_1b

    :catchall_2
    move-exception v0

    goto/16 :goto_24

    :catch_9
    move-exception v0

    move-object v2, v5

    move-object v3, v6

    :goto_1c
    const/4 v8, 0x0

    .line 544
    :goto_1d
    :try_start_16
    instance-of v4, v0, Ljava/util/concurrent/CancellationException;

    if-nez v4, :cond_27

    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v4

    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const/16 v39, 0x1

    invoke-static/range {v39 .. v39}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    goto/16 :goto_1f

    .line 549
    :cond_24
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "HLS indirme hatas\u0131: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v0

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v11, v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 550
    sget-object v4, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    .line 551
    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    .line 552
    new-instance v6, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;

    iget-object v9, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v10
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_2

    const-string v11, "Ba\u011flant\u0131 koptu"

    if-nez v10, :cond_25

    move-object v10, v11

    :cond_25
    :try_start_17
    invoke-direct {v6, v9, v10}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v6, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 550
    invoke-virtual {v4, v5, v6}, Lcom/gunes/tv/VideoDownloadManager;->updateStatus(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    .line 555
    new-instance v4, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v5, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    invoke-direct {v4, v5, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 556
    const-string/jumbo v3, "\u0130ndirme Ba\u015far\u0131s\u0131z"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v4, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 557
    iget-object v4, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_26

    goto :goto_1e

    :cond_26
    move-object v11, v0

    :goto_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 558
    sget v3, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v0, v3}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v3, 0x1

    .line 559
    invoke-virtual {v0, v3}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 560
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_2

    .line 563
    :try_start_18
    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationManager:Landroidx/core/app/NotificationManagerCompat;

    iget v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationId:I

    invoke-virtual {v2, v3, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V
    :try_end_18
    .catch Ljava/lang/SecurityException; {:try_start_18 .. :try_end_18} :catch_a
    .catchall {:try_start_18 .. :try_end_18} :catchall_2

    goto :goto_20

    .line 545
    :cond_27
    :goto_1f
    :try_start_19
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u23f9\ufe0f \u0130ndirme ba\u015far\u0131yla iptal edildi, temizleniyor: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationManager:Landroidx/core/app/NotificationManagerCompat;

    iget v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$notificationId:I

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V

    .line 547
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    sget-object v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;

    check-cast v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/VideoDownloadManager;->updateStatus(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    .line 567
    :catch_a
    :goto_20
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_2

    :try_start_1a
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v2, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    if-eqz v2, :cond_28

    const/4 v5, 0x0

    invoke-virtual {v2, v0, v5}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->finish(Landroid/content/Context;Z)V

    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_21

    :cond_28
    move-object v10, v8

    :goto_21
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_3

    goto :goto_22

    :catchall_3
    move-exception v0

    :try_start_1b
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    :goto_22
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$context:Landroid/content/Context;

    iget-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/VideoDownloadManager;->cleanOfflineHlsDir(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_2

    .line 571
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getActiveJobs$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    iget-object v0, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_29

    goto/16 :goto_19

    .line 575
    :cond_29
    :goto_23
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 571
    :goto_24
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getActiveJobs$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    iget-object v2, v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    if-eqz v2, :cond_2a

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_2a
    throw v0
.end method
