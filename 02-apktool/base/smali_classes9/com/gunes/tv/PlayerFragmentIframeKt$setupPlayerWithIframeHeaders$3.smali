.class final Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentIframe.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentIframeKt;->setupPlayerWithIframeHeaders(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V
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
    c = "com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3"
    f = "PlayerFragmentIframe.kt"
    i = {
        0x1,
        0x2
    }
    l = {
        0x5a,
        0x5f,
        0x65
    }
    m = "invokeSuspend"
    n = {
        "resolvedFormat",
        "e"
    }
    s = {
        "L$0",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $detectedFormat:Lcom/gunes/tv/MediaSourceType;

.field final synthetic $effectiveUrl:Ljava/lang/String;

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

.field final synthetic $requestId:J

.field final synthetic $subtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $videoUrl:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MediaSourceType;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MediaSourceType;",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;J",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$videoUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$headers:Ljava/util/Map;

    iput-wide p5, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$requestId:J

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$effectiveUrl:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$subtitles:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$videoUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$headers:Ljava/util/Map;

    iget-wide v5, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$requestId:J

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$effectiveUrl:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$subtitles:Ljava/util/List;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;-><init>(Lcom/gunes/tv/MediaSourceType;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v1, p0

    const-string v0, "Iframe resolved format: "

    const-string/jumbo v2, "\u2705 Iframe video format\u0131: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 86
    iget v4, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->label:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v7, :cond_2

    if-eq v4, v6, :cond_1

    if-ne v4, v5, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MediaSourceType;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v4, p1

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_1

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 88
    :try_start_1
    iget-object v4, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    const/4 v8, 0x0

    if-eqz v4, :cond_6

    .line 89
    sget-object v9, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq v4, v9, :cond_4

    sget-object v9, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    if-ne v4, v9, :cond_5

    :cond_4
    move-object v4, v8

    :cond_5
    if-nez v4, :cond_8

    .line 90
    :cond_6
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v9, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$resolvedFormat$2;

    iget-object v10, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$videoUrl:Ljava/lang/String;

    iget-object v11, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$headers:Ljava/util/Map;

    invoke-direct {v9, v10, v11, v8}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$resolvedFormat$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput v7, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->label:I

    invoke-static {v4, v9, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_7

    goto/16 :goto_2

    .line 86
    :cond_7
    :goto_0
    check-cast v4, Lcom/gunes/tv/MediaSourceType;

    :cond_8
    move-object v12, v4

    .line 93
    iget-object v4, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;

    iget-object v8, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iget-wide v9, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$requestId:J

    iget-object v11, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$effectiveUrl:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$headers:Ljava/util/Map;

    iget-object v14, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$subtitles:Ljava/util/List;

    const/4 v15, 0x0

    invoke-direct/range {v7 .. v15}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v2, v1

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->L$0:Ljava/lang/Object;

    iput v6, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->label:I

    invoke-static {v0, v7, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne v0, v3, :cond_9

    goto :goto_2

    .line 100
    :goto_1
    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Iframe format tespiti hatas\u0131: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$2;

    iget-object v7, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iget-wide v8, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$requestId:J

    iget-object v10, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$effectiveUrl:Ljava/lang/String;

    iget-object v11, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$headers:Ljava/util/Map;

    iget-object v12, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->$subtitles:Ljava/util/List;

    const/4 v13, 0x0

    invoke-direct/range {v6 .. v13}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$2;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->L$0:Ljava/lang/Object;

    iput v5, v1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->label:I

    invoke-static {v2, v6, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_9

    :goto_2
    return-object v3

    .line 106
    :cond_9
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
