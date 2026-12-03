.class final Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HlsVideoDownloader.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHlsVideoDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1798:1\n295#2,2:1799\n295#2,2:1801\n*S KotlinDebug\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1\n*L\n376#1:1799,2\n377#1:1801,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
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
    c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1"
    f = "HlsVideoDownloader.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x164,
        0x17f
    }
    m = "invokeSuspend"
    n = {
        "bufferedVideoOut",
        "$i$a$-let-HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$1",
        "bufferedVideoOut",
        "streamEx",
        "freshAnalysis",
        "retryUrl",
        "$i$a$-let-HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$1"
    }
    s = {
        "L$10",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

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

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field Z$0:Z

.field label:I


# direct methods
.method public static synthetic $r8$lambda$1OBy4NPfIY3i13-pmgK9O0_-fKY(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->invokeSuspend$lambda$0$0(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iZEim04RH4AiLIEQ0C1WAvh9Xlg(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->invokeSuspend$lambda$0$3(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/Map;Ljava/lang/String;ZLjava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$effectiveVideoUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$target:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$headers:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$title:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$hasAudioRenditions:Z

    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$m3u8Url:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$totalVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p10, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iput-object p11, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$selectedQualityLabel:Ljava/lang/String;

    iput-object p12, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0$0(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;
    .locals 0

    .line 364
    invoke-virtual {p0, p4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 365
    invoke-virtual {p1, p3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 366
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 367
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$0$3(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;
    .locals 0

    .line 391
    invoke-virtual {p0, p4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 392
    invoke-virtual {p1, p3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 393
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 394
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 14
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

    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$effectiveVideoUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$target:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$headers:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$title:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$hasAudioRenditions:Z

    iget-object v6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$m3u8Url:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$totalVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v10, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iget-object v11, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$selectedQualityLabel:Ljava/lang/String;

    iget-object v12, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    move-object/from16 v13, p2

    invoke-direct/range {v0 .. v13}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;-><init>(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/Map;Ljava/lang/String;ZLjava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v8, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    .line 352
    iget v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->label:I

    const-string v13, "HlsVideoDownloader"

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v15, :cond_1

    if-ne v0, v14, :cond_0

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/io/BufferedOutputStream;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v0

    move-object/from16 v0, p1

    goto/16 :goto_c

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->I$0:I

    iget-boolean v2, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->Z$0:Z

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$10:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/io/BufferedOutputStream;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$9:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$8:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$7:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function0;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$6:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$5:Ljava/lang/Object;

    move-object/from16 v16, v0

    check-cast v16, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$4:Ljava/lang/Object;

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/String;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$3:Ljava/lang/Object;

    move-object/from16 v18, v0

    check-cast v18, Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$2:Ljava/lang/Object;

    move-object/from16 v19, v0

    check-cast v19, Ljava/lang/String;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$1:Ljava/lang/Object;

    move-object/from16 v20, v0

    check-cast v20, Ljava/util/Map;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$0:Ljava/lang/Object;

    move-object/from16 v21, v0

    check-cast v21, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p1

    move-object/from16 v10, v16

    move-object/from16 v22, v17

    move-object/from16 v11, v18

    move-object/from16 v12, v19

    move-object/from16 v14, v20

    goto/16 :goto_1

    :catch_0
    move-exception v0

    move-object/from16 p1, v0

    move-object v10, v3

    move-object/from16 v3, v16

    move-object/from16 v11, v17

    move-object/from16 v12, v18

    move-object/from16 v14, v19

    move-object/from16 v15, v20

    move-object/from16 v0, v21

    goto/16 :goto_4

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 353
    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$effectiveVideoUrl:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83c\udfac Video ak\u0131\u015f\u0131 do\u011frudan hedefe indiriliyor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    new-instance v1, Ljava/io/BufferedOutputStream;

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$target:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->getStream()Ljava/io/OutputStream;

    move-result-object v0

    const/high16 v2, 0x80000

    invoke-direct {v1, v0, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iget-object v2, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$effectiveVideoUrl:Ljava/lang/String;

    iget-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$headers:Ljava/util/Map;

    iget-object v4, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$title:Ljava/lang/String;

    iget-boolean v5, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$hasAudioRenditions:Z

    iget-object v6, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v7, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$m3u8Url:Ljava/lang/String;

    iget-object v10, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$totalVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v11, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$completedVideoSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v14, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iget-object v15, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$selectedQualityLabel:Ljava/lang/String;

    iget-object v12, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$defaultQuality:Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 356
    :try_start_1
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 359
    move-object/from16 v21, v1

    check-cast v21, Ljava/io/OutputStream;

    if-eqz v5, :cond_3

    const/16 v22, 0xc

    goto :goto_0

    :cond_3
    const/16 v22, 0x10

    :goto_0
    move-object/from16 p1, v0

    .line 356
    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, v10, v11, v14}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;)V

    iput-object v2, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$0:Ljava/lang/Object;

    iput-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$1:Ljava/lang/Object;

    iput-object v4, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$2:Ljava/lang/Object;

    iput-object v6, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$3:Ljava/lang/Object;

    iput-object v7, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$4:Ljava/lang/Object;

    iput-object v10, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$5:Ljava/lang/Object;

    iput-object v11, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$6:Ljava/lang/Object;

    iput-object v14, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$7:Ljava/lang/Object;

    iput-object v15, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$8:Ljava/lang/Object;

    iput-object v12, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$9:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$10:Ljava/lang/Object;

    iput-boolean v5, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->Z$0:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    move-object/from16 v23, v1

    const/4 v1, 0x0

    :try_start_2
    iput v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->I$0:I

    const/4 v1, 0x1

    iput v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->label:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    move-object v1, v2

    move-object v2, v3

    move-object/from16 v3, v21

    move/from16 v21, v5

    move/from16 v5, v22

    move-object/from16 v22, v7

    move-object v7, v0

    move-object/from16 v0, p1

    :try_start_3
    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/HlsVideoDownloader;->access$downloadPlaylistToStream(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    if-ne v0, v9, :cond_4

    move-object v1, v9

    goto/16 :goto_b

    :cond_4
    move-object v3, v12

    move-object v12, v4

    move-object v4, v3

    move-object v7, v11

    move-object v5, v15

    move-object/from16 v3, v23

    move-object v11, v6

    move-object v6, v14

    move-object v14, v2

    move/from16 v2, v21

    move-object/from16 v21, v1

    const/4 v1, 0x0

    :goto_1
    :try_start_4
    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto/16 :goto_d

    :catch_1
    move-exception v0

    move-object/from16 p1, v10

    move-object v10, v3

    move-object/from16 v3, p1

    move-object/from16 p1, v0

    move-object v15, v14

    move-object/from16 v0, v21

    move-object v14, v12

    move-object v12, v11

    move-object/from16 v11, v22

    goto :goto_4

    :catch_2
    move-exception v0

    goto :goto_3

    :catch_3
    move-exception v0

    goto :goto_2

    :catch_4
    move-exception v0

    move-object/from16 v23, v1

    :goto_2
    move-object v1, v2

    move-object v2, v3

    move/from16 v21, v5

    move-object/from16 v22, v7

    :goto_3
    move-object/from16 p1, v14

    move-object v14, v4

    move-object v4, v12

    move-object v12, v6

    move-object/from16 v6, p1

    move-object/from16 p1, v0

    move-object v0, v1

    move-object v3, v10

    move-object v7, v11

    move-object v5, v15

    move-object/from16 v11, v22

    move-object/from16 v10, v23

    const/4 v1, 0x0

    move-object v15, v2

    move/from16 v2, v21

    .line 370
    :goto_4
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v21

    move/from16 v22, v2

    if-eqz v21, :cond_5

    move-object/from16 v2, v21

    check-cast v2, Ljava/lang/CharSequence;

    const-string v21, "404"

    move-object/from16 v24, v4

    move-object/from16 v4, v21

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v25, v9

    move-object/from16 v21, v12

    move-object/from16 v20, v14

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x2

    invoke-static {v2, v4, v12, v14, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_6

    move/from16 v19, v1

    goto :goto_5

    :cond_5
    move-object/from16 v24, v4

    move-object/from16 v25, v9

    move-object/from16 v21, v12

    move-object/from16 v20, v14

    const/4 v4, 0x1

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x2

    :cond_6
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_13

    check-cast v2, Ljava/lang/CharSequence;

    const-string v18, "403"

    move/from16 v19, v1

    move-object/from16 v1, v18

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v2, v1, v12, v14, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-ne v1, v4, :cond_13

    .line 371
    :goto_5
    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 373
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u26a0\ufe0f Video ak\u0131\u015f URL\'si 404/403 verdi ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "). Master manifesto yeniden \u00e7\u00f6z\u00fcmleniyor..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getManifestAnalysisCache$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    sget-object v1, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-virtual {v1, v11, v15}, Lcom/gunes/tv/HlsVideoDownloader;->analyzeMasterManifest(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    move-result-object v1

    .line 376
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getQualities()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1799
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v4, v9

    check-cast v4, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 376
    invoke-virtual {v4}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_6

    :cond_8
    const/4 v9, 0x0

    :goto_6
    check-cast v9, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    if-eqz v9, :cond_9

    invoke-virtual {v9}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getPlaylistUrl()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f

    .line 377
    :cond_9
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getQualities()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1801
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v4, v9

    check-cast v4, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    if-eqz v24, :cond_a

    .line 377
    invoke-virtual {v4}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getHeight()I

    move-result v4

    invoke-virtual/range {v24 .. v24}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getHeight()I

    move-result v5

    if-ne v4, v5, :cond_a

    goto :goto_7

    :cond_b
    const/4 v9, 0x0

    :goto_7
    check-cast v9, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    if-eqz v9, :cond_c

    invoke-virtual {v9}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getPlaylistUrl()Ljava/lang/String;

    move-result-object v2

    goto :goto_9

    .line 378
    :cond_c
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getQualities()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getPlaylistUrl()Ljava/lang/String;

    move-result-object v9

    goto :goto_8

    :cond_d
    const/4 v9, 0x0

    :goto_8
    if-nez v9, :cond_e

    .line 379
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getMasterUrl()Ljava/lang/String;

    move-result-object v2

    goto :goto_9

    :cond_e
    move-object v2, v9

    .line 381
    :cond_f
    :goto_9
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_12

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 382
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83d\udd04 Yenilenen taze video ak\u0131\u015f\u0131yla indirme tekrar deneniyor: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 386
    move-object v4, v10

    check-cast v4, Ljava/io/OutputStream;

    if-eqz v22, :cond_10

    const/16 v5, 0xc

    goto :goto_a

    :cond_10
    const/16 v5, 0x10

    .line 383
    :goto_a
    new-instance v9, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;

    invoke-direct {v9, v3, v7, v6}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;)V

    iput-object v10, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$1:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$2:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$3:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$4:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$5:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$6:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$7:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$8:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$9:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->L$10:Ljava/lang/Object;

    move/from16 v1, v19

    iput v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->I$0:I

    const/4 v14, 0x2

    iput v14, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->label:I

    move-object v1, v2

    move-object v3, v4

    move-object v7, v9

    move-object v2, v15

    move-object/from16 v4, v20

    move-object/from16 v6, v21

    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/HlsVideoDownloader;->access$downloadPlaylistToStream(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v25

    if-ne v0, v1, :cond_11

    :goto_b
    return-object v1

    :cond_11
    :goto_c
    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    move-object v3, v10

    .line 403
    :goto_d
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->flush()V

    return-object v0

    .line 397
    :cond_12
    throw p1

    .line 400
    :cond_13
    throw p1
.end method
