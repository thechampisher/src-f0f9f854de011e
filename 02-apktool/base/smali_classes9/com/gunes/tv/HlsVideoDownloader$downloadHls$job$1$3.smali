.class final Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HlsVideoDownloader.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHlsVideoDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1798:1\n1#2:1799\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3"
    f = "HlsVideoDownloader.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x1bd,
        0x1be
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "videoDeferred",
        "audioDeferred",
        "$this$coroutineScope",
        "videoDeferred",
        "audioDeferred"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $audioTracksToDownload:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $completedAudioTracks:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

.field final synthetic $downloadedAudios:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $effectiveVideoUrl:Ljava/lang/String;

.field final synthetic $hasAudioRenditions:Z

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

.field final synthetic $offlineDir:Ljava/io/File;

.field final synthetic $reportCombinedProgress:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $selectedQualityLabel:Ljava/lang/String;

.field final synthetic $target:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $title:Ljava/lang/String;

.field final synthetic $totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

.field final synthetic $totalVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $videoResult:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/Map;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;Ljava/util/List;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;",
            "Ljava/io/File;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$hasAudioRenditions:Z

    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$videoResult:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$effectiveVideoUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$target:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$headers:Ljava/util/Map;

    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$title:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$m3u8Url:Ljava/lang/String;

    iput-object p9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$totalVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p10, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p11, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iput-object p12, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$selectedQualityLabel:Ljava/lang/String;

    iput-object p13, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    iput-object p14, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$audioTracksToDownload:Ljava/util/List;

    iput-object p15, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$offlineDir:Ljava/io/File;

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 p1, p17

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 p1, p18

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$completedAudioTracks:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 p1, p19

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$downloadedAudios:Ljava/util/List;

    const/4 p1, 0x2

    move-object/from16 p2, p20

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 22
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

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;

    iget-boolean v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$hasAudioRenditions:Z

    iget-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$videoResult:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$effectiveVideoUrl:Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$target:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$headers:Ljava/util/Map;

    iget-object v7, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$title:Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v9, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$m3u8Url:Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$totalVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v11, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v12, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iget-object v13, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$selectedQualityLabel:Ljava/lang/String;

    iget-object v14, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    iget-object v15, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$audioTracksToDownload:Ljava/util/List;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$offlineDir:Ljava/io/File;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$completedAudioTracks:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v20, v1

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$downloadedAudios:Ljava/util/List;

    move-object/from16 v21, v20

    move-object/from16 v20, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v21

    move-object/from16 v21, p2

    invoke-direct/range {v1 .. v21}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;-><init>(ZLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/Map;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;Ljava/util/List;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    move-object v2, v1

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$0:Ljava/lang/Object;

    move-object v1, v2

    check-cast v1, Lkotlin/coroutines/Continuation;

    return-object v1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 351
    iget v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->label:I

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$2:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/Deferred;

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$1:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$3:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$2:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/Deferred;

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$1:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v5

    move-object/from16 v5, p1

    goto/16 :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 352
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;

    iget-object v12, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$effectiveVideoUrl:Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$target:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v14, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$headers:Ljava/util/Map;

    iget-object v15, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$title:Ljava/lang/String;

    iget-boolean v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$hasAudioRenditions:Z

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$m3u8Url:Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$totalVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v8, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v10, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iget-object v9, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$selectedQualityLabel:Ljava/lang/String;

    move-object/from16 v26, v2

    iget-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    const/16 v24, 0x0

    move-object/from16 v23, v2

    move/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-object/from16 v22, v9

    move-object/from16 v21, v10

    invoke-direct/range {v11 .. v24}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;-><init>(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/Map;Ljava/lang/String;ZLjava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;Lkotlin/coroutines/Continuation;)V

    move-object v5, v11

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object/from16 v2, v26

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v8

    .line 408
    iget-boolean v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$hasAudioRenditions:Z

    if-eqz v3, :cond_3

    .line 409
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v9, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;

    iget-object v10, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$audioTracksToDownload:Ljava/util/List;

    iget-object v11, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$title:Ljava/lang/String;

    iget-object v12, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$offlineDir:Ljava/io/File;

    iget-object v13, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v14, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v15, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$completedAudioTracks:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$headers:Ljava/util/Map;

    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    const/16 v19, 0x0

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    invoke-direct/range {v9 .. v19}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V

    move-object v5, v9

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    move-object v4, v3

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    .line 445
    :goto_0
    iget-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$videoResult:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$2:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$3:Ljava/lang/Object;

    const/4 v6, 0x1

    iput v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->label:I

    invoke-interface {v8, v5}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_4

    goto :goto_2

    .line 351
    :cond_4
    :goto_1
    iput-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v4, :cond_6

    .line 446
    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$2:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->L$3:Ljava/lang/Object;

    const/4 v2, 0x2

    iput v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->label:I

    invoke-interface {v4, v3}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    :goto_2
    return-object v1

    :cond_5
    :goto_3
    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_6

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->$downloadedAudios:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :cond_6
    const/16 v25, 0x0

    return-object v25
.end method
