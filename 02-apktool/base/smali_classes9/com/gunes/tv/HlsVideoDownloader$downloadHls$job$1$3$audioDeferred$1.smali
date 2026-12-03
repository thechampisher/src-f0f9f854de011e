.class final Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;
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
        "Ljava/util/List<",
        "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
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
    c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1"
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
        0x0
    }
    l = {
        0x1a4
    }
    m = "invokeSuspend"
    n = {
        "$this$async",
        "results",
        "audioTrack",
        "audioFile",
        "fos",
        "bufferedAudioOut",
        "idx",
        "$i$a$-use-HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1$1",
        "$i$a$-use-HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1$1$1"
    }
    s = {
        "L$0",
        "L$1",
        "L$3",
        "L$4",
        "L$6",
        "L$8",
        "I$1",
        "I$2",
        "I$3"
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

.field final synthetic $currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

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

.field final synthetic $title:Ljava/lang/String;

.field final synthetic $totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

.field I$0:I

.field I$1:I

.field I$2:I

.field I$3:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$Ka_YxJe8TSAtvKJyS0qp-XhIguw(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->invokeSuspend$lambda$0$0$0(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Ljava/util/List;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$audioTracksToDownload:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$offlineDir:Ljava/io/File;

    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$completedAudioTracks:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iput-object p8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$headers:Ljava/util/Map;

    iput-object p9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0$0$0(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;
    .locals 0

    .line 428
    invoke-virtual {p0, p4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 429
    invoke-virtual {p1, p3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 430
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 431
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$audioTracksToDownload:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$title:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$offlineDir:Ljava/io/File;

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$completedAudioTracks:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    iget-object v8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$headers:Ljava/util/Map;

    iget-object v9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v8, p0

    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$0:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v10

    .line 409
    iget v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->label:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v12, :cond_0

    iget v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->I$0:I

    iget-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$8:Ljava/lang/Object;

    check-cast v1, Ljava/io/BufferedOutputStream;

    iget-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$7:Ljava/lang/Object;

    check-cast v1, Ljava/io/Closeable;

    iget-object v2, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/io/FileOutputStream;

    iget-object v2, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$5:Ljava/lang/Object;

    check-cast v2, Ljava/io/Closeable;

    iget-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$4:Ljava/lang/Object;

    check-cast v3, Ljava/io/File;

    iget-object v4, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$3:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    iget-object v5, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/Iterator;

    iget-object v6, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v15, v0

    move-object v13, v5

    move-object v14, v6

    move-object/from16 v0, p1

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    move-object/from16 v16, v2

    move-object v2, v1

    move-object v1, v0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 410
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 411
    iget-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$audioTracksToDownload:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v14, v0

    move-object v13, v1

    move v0, v11

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    add-int/lit8 v15, v0, 0x1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    .line 412
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-static {v9}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v2

    if-nez v2, :cond_2

    goto/16 :goto_5

    .line 413
    :cond_2
    new-instance v2, Ljava/io/File;

    iget-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$offlineDir:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "audio_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ".ts"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 414
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v3

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 415
    :cond_3
    iget-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v11}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 416
    iget-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v12}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 417
    iget-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$audioTracksToDownload:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\ud83c\udfb5 Ses ak\u0131\u015f\u0131 indiriliyor ["

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] ("

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "): "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "HlsVideoDownloader"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    check-cast v3, Ljava/io/Closeable;

    iget-object v4, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$headers:Ljava/util/Map;

    move-object v5, v4

    iget-object v4, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$title:Ljava/lang/String;

    iget-object v6, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$totalDownloadedBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v7, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioTotalSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v12, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$currentAudioSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v11, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    :try_start_1
    move-object/from16 v18, v3

    check-cast v18, Ljava/io/FileOutputStream;

    move-object/from16 p1, v4

    .line 419
    new-instance v4, Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v5

    move-object/from16 v5, v18

    check-cast v5, Ljava/io/OutputStream;

    move-object/from16 v20, v6

    const/high16 v6, 0x40000

    invoke-direct {v4, v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    check-cast v4, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    :try_start_2
    move-object v5, v4

    check-cast v5, Ljava/io/BufferedOutputStream;

    .line 420
    sget-object v6, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 421
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getUrl()Ljava/lang/String;

    move-result-object v21

    .line 423
    move-object/from16 v22, v5

    check-cast v22, Ljava/io/OutputStream;

    move-object/from16 v23, v5

    .line 420
    new-instance v5, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v7, v12, v11}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;)V

    iput-object v9, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$0:Ljava/lang/Object;

    iput-object v14, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$1:Ljava/lang/Object;

    iput-object v13, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$2:Ljava/lang/Object;

    iput-object v1, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$3:Ljava/lang/Object;

    iput-object v2, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$4:Ljava/lang/Object;

    iput-object v3, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$6:Ljava/lang/Object;

    iput-object v4, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->L$8:Ljava/lang/Object;

    iput v15, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->I$0:I

    iput v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->I$1:I

    const/4 v11, 0x0

    iput v11, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->I$2:I

    iput v11, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->I$3:I

    const/4 v12, 0x1

    iput v12, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->label:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object v7, v5

    const/4 v5, 0x4

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move-object/from16 v16, v3

    move-object v0, v6

    move-object/from16 v2, v19

    move-object/from16 v6, v20

    move-object/from16 v1, v21

    move-object/from16 v3, v22

    move-object/from16 v19, v4

    move-object/from16 v4, p1

    :try_start_3
    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/HlsVideoDownloader;->access$downloadPlaylistToStream(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-ne v0, v10, :cond_4

    return-object v10

    :cond_4
    move-object/from16 v2, v16

    move-object/from16 v4, v17

    move-object/from16 v3, v18

    move-object/from16 v1, v19

    .line 409
    :goto_1
    :try_start_4
    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    .line 433
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v16, 0x0

    cmp-long v5, v5, v16

    if-lez v5, :cond_5

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getSegments()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    .line 434
    new-instance v5, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    invoke-direct {v5, v4, v3, v0}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;-><init>(Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)V

    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 436
    :cond_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/4 v0, 0x0

    .line 419
    :try_start_5
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 437
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 418
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 438
    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$completedAudioTracks:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 439
    iget-object v0, v8, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;->$reportCombinedProgress:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move v0, v15

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    move-object v1, v0

    move-object v3, v2

    goto :goto_4

    :catchall_2
    move-exception v0

    goto :goto_2

    :catchall_3
    move-exception v0

    move-object/from16 v16, v3

    move-object/from16 v19, v4

    :goto_2
    move-object v1, v0

    move-object/from16 v2, v19

    .line 419
    :goto_3
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    move-exception v0

    :try_start_7
    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :catchall_5
    move-exception v0

    move-object v1, v0

    move-object/from16 v3, v16

    goto :goto_4

    :catchall_6
    move-exception v0

    move-object/from16 v16, v3

    move-object v1, v0

    .line 418
    :goto_4
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    :catchall_7
    move-exception v0

    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_6
    :goto_5
    return-object v14
.end method
