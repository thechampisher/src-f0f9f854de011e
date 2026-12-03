.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentVodPlayback.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->resolveDirectStreamIfPossible(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/DirectStreamResolution;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentVodPlayback.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentVodPlayback.kt\ncom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1038:1\n1#2:1039\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/DirectStreamResolution;",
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2"
    f = "PlayerFragmentVodPlayback.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x11e,
        0x12c,
        0x14e
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "candidate",
        "lowerPageUrl",
        "$this$withContext",
        "candidate",
        "lowerPageUrl",
        "$this$withContext",
        "candidate",
        "lowerPageUrl",
        "$this$invokeSuspend_u24lambda_u240",
        "requestBuilder",
        "response",
        "iframeUrl",
        "html",
        "$i$a$-runCatching-PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2$1",
        "$i$a$-use-PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2$1$7"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $pageUrl:Ljava/lang/String;

.field final synthetic $requestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_resolveDirectStreamIfPossible:Lcom/gunes/tv/PlayerFragment;

.field I$0:I

.field I$1:I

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
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/PlayerFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/PlayerFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$requestHeaders:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$this_resolveDirectStreamIfPossible:Lcom/gunes/tv/PlayerFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$requestHeaders:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$this_resolveDirectStreamIfPossible:Lcom/gunes/tv/PlayerFragment;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/PlayerFragment;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/DirectStreamResolution;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "Origin"

    const-string v2, "Referer"

    const-string v3, "Cookie"

    const-string v4, "Accept-Language"

    const-string v5, "User-Agent"

    iget-object v6, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 271
    iget v8, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->label:I

    const/4 v9, 0x3

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x0

    if-eqz v8, :cond_3

    if-eq v8, v10, :cond_2

    if-eq v8, v12, :cond_1

    if-ne v8, v9, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$8:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$6:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Response;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$5:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Request$Builder;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$4:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Ljava/io/Closeable;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$3:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v0, p1

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    move-object v3, v2

    move-object v2, v0

    goto/16 :goto_a

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v8, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v10, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    goto/16 :goto_1

    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto/16 :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 273
    sget-object v8, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v14, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$requestHeaders:Ljava/util/Map;

    invoke-virtual {v8, v14, v15}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 274
    invoke-virtual {v8}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_4

    .line 275
    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$this_resolveDirectStreamIfPossible:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u26a1 Merkezi Pipeline do\u011frudan ak\u0131\u015f \u00e7\u00f6zd\u00fc ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    new-instance v0, Lcom/gunes/tv/DirectStreamResolution;

    .line 277
    invoke-virtual {v8}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v2

    .line 278
    invoke-virtual {v8}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v3

    .line 279
    invoke-virtual {v8}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object v4

    .line 280
    invoke-virtual {v8}, Lcom/gunes/tv/ResolvedStreamCandidate;->getDetectedFormat()Lcom/gunes/tv/MediaSourceType;

    move-result-object v5

    .line 276
    invoke-direct {v0, v2, v3, v4, v5}, Lcom/gunes/tv/DirectStreamResolution;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V

    return-object v0

    .line 284
    :cond_4
    iget-object v14, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    const-string/jumbo v15, "toLowerCase(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 285
    move-object v15, v14

    check-cast v15, Ljava/lang/CharSequence;

    const-string v16, "dizipal"

    move-object/from16 v9, v16

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v15, v9, v11, v12, v13}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 286
    sget-object v0, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    iget-object v3, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$requestHeaders:Ljava/util/Map;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$1:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$2:Ljava/lang/Object;

    iput v10, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->label:I

    invoke-virtual {v0, v2, v3, v4}, Lcom/gunes/tv/DizipalResolver;->resolveDirectStream(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_5

    goto/16 :goto_7

    .line 271
    :cond_5
    :goto_0
    check-cast v0, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;

    if-eqz v0, :cond_6

    .line 288
    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$this_resolveDirectStreamIfPossible:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u26a1 Dizipal do\u011frudan ak\u0131\u015f \u00e7\u00f6z\u00fcld\u00fc (ExoPlayer\'a aktar\u0131l\u0131yor): "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    new-instance v2, Lcom/gunes/tv/DirectStreamResolution;

    .line 290
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    .line 291
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getHeaders()Ljava/util/Map;

    move-result-object v4

    .line 292
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getSubtitles()Ljava/util/List;

    move-result-object v0

    .line 293
    sget-object v5, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 289
    invoke-direct {v2, v3, v4, v0, v5}, Lcom/gunes/tv/DirectStreamResolution;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V

    return-object v2

    :cond_6
    return-object v13

    .line 299
    :cond_7
    sget-object v9, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    iget-object v10, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    invoke-virtual {v9, v10}, Lcom/gunes/tv/RapidVidResolver;->isRapidVidUrl(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 300
    sget-object v9, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    iget-object v10, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    iput-object v6, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$1:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$2:Ljava/lang/Object;

    iput v12, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->label:I

    invoke-virtual {v9, v10, v10, v15}, Lcom/gunes/tv/RapidVidResolver;->resolve(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v7, :cond_8

    goto/16 :goto_7

    :cond_8
    move-object v10, v8

    move-object v8, v14

    .line 271
    :goto_1
    check-cast v9, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;

    if-eqz v9, :cond_9

    .line 302
    new-instance v0, Lcom/gunes/tv/DirectStreamResolution;

    .line 303
    invoke-virtual {v9}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v2

    .line 304
    invoke-virtual {v9}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v3

    .line 305
    invoke-virtual {v9}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getSubtitles()Ljava/util/List;

    move-result-object v4

    .line 306
    sget-object v5, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 302
    invoke-direct {v0, v2, v3, v4, v5}, Lcom/gunes/tv/DirectStreamResolution;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V

    return-object v0

    :cond_9
    move-object v14, v8

    move-object v8, v10

    .line 312
    :cond_a
    iget-object v9, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$pageUrl:Ljava/lang/String;

    iget-object v10, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->$requestHeaders:Ljava/util/Map;

    :try_start_1
    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 313
    new-instance v11, Lokhttp3/Request$Builder;

    invoke-direct {v11}, Lokhttp3/Request$Builder;-><init>()V

    .line 314
    invoke-virtual {v11, v9}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v11

    .line 315
    invoke-virtual {v11}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v11

    .line 316
    invoke-interface {v10, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_b

    const-string v12, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"

    :cond_b
    invoke-virtual {v11, v5, v12}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 317
    const-string v11, "Accept"

    const-string/jumbo v12, "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

    invoke-virtual {v5, v11, v12}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 318
    invoke-interface {v10, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-nez v11, :cond_c

    const-string/jumbo v11, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    :cond_c
    invoke-virtual {v5, v4, v11}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 319
    const-string v5, "Cache-Control"

    const-string v11, "no-cache"

    invoke-virtual {v4, v5, v11}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 321
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_e

    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_d

    goto :goto_2

    :cond_d
    move-object v5, v13

    :goto_2
    if-eqz v5, :cond_e

    invoke-virtual {v4, v3, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 322
    :cond_e
    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_10

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_3

    :cond_f
    move-object v3, v13

    :goto_3
    if-eqz v3, :cond_10

    invoke-virtual {v4, v2, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 323
    :cond_10
    invoke-interface {v10, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_12

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_11

    goto :goto_4

    :cond_11
    move-object v2, v13

    :goto_4
    if-eqz v2, :cond_12

    invoke-virtual {v4, v0, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 325
    :cond_12
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v0, v2

    check-cast v0, Lokhttp3/Response;

    .line 326
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v3, :cond_13

    .line 325
    :goto_5
    :try_start_3
    invoke-static {v2, v13}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-object v13

    .line 327
    :cond_13
    :try_start_4
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    if-eqz v3, :cond_14

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_14
    move-object v3, v13

    :goto_6
    if-nez v3, :cond_15

    const-string v3, ""

    .line 328
    :cond_15
    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_16

    goto :goto_5

    .line 331
    :cond_16
    invoke-static {v9, v3}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->access$findDirectIframeUrlInHtml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 332
    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    if-eqz v10, :cond_19

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_17

    goto :goto_9

    .line 333
    :cond_17
    sget-object v10, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v10, v5}, Lcom/gunes/tv/RapidVidResolver;->isRapidVidUrl(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_19

    .line 334
    sget-object v10, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$1:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$3:Ljava/lang/Object;

    iput-object v2, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$4:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$5:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$6:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$7:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->L$8:Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->I$0:I

    iput v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->I$1:I

    const/4 v0, 0x3

    iput v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2;->label:I

    invoke-virtual {v10, v5, v9, v1}, Lcom/gunes/tv/RapidVidResolver;->resolve(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_18

    :goto_7
    return-object v7

    .line 271
    :cond_18
    :goto_8
    check-cast v0, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;

    if-eqz v0, :cond_19

    .line 336
    new-instance v3, Lcom/gunes/tv/DirectStreamResolution;

    .line 337
    invoke-virtual {v0}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v4

    .line 338
    invoke-virtual {v0}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v5

    .line 339
    invoke-virtual {v0}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getSubtitles()Ljava/util/List;

    move-result-object v0

    .line 340
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 336
    invoke-direct {v3, v4, v5, v0, v6}, Lcom/gunes/tv/DirectStreamResolution;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 325
    :try_start_5
    invoke-static {v2, v13}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v3

    :cond_19
    :goto_9
    invoke-static {v2, v13}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 312
    invoke-static {v13}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_b

    .line 325
    :goto_a
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v3, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    .line 312
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 347
    :goto_b
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    goto :goto_c

    :cond_1a
    move-object v13, v0

    :goto_c
    return-object v13
.end method
