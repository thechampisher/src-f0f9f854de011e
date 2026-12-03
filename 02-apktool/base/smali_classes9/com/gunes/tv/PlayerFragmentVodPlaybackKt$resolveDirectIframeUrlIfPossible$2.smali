.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentVodPlayback.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->resolveDirectIframeUrlIfPossible(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/DirectIframeResolution;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentVodPlayback.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentVodPlayback.kt\ncom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1038:1\n1#2:1039\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/DirectIframeResolution;",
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2"
    f = "PlayerFragmentVodPlayback.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x16c
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "lowerPageUrl"
    }
    s = {
        "L$0",
        "L$1"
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

.field final synthetic $this_resolveDirectIframeUrlIfPossible:Lcom/gunes/tv/PlayerFragment;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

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
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$pageUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$requestHeaders:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$this_resolveDirectIframeUrlIfPossible:Lcom/gunes/tv/PlayerFragment;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$pageUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$requestHeaders:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$this_resolveDirectIframeUrlIfPossible:Lcom/gunes/tv/PlayerFragment;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/PlayerFragment;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/DirectIframeResolution;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "Origin"

    const-string v2, "Cookie"

    const-string v3, "Accept-Language"

    const-string v4, "User-Agent"

    const-string/jumbo v5, "\u26a1 Direkt iframe bulundu: "

    const-string v6, "H\u0131zl\u0131 iframe \u00e7\u00f6z\u00fcm\u00fc iframe bulamad\u0131: "

    const-string v7, "H\u0131zl\u0131 iframe \u00e7\u00f6z\u00fcm\u00fc bo\u015f HTML d\u00f6nd\u00fc: "

    const-string v8, "H\u0131zl\u0131 iframe \u00e7\u00f6z\u00fcm\u00fc ba\u015far\u0131s\u0131z: HTTP "

    iget-object v9, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->L$0:Ljava/lang/Object;

    check-cast v9, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v10

    .line 361
    iget v11, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->label:I

    const/4 v12, 0x1

    const-string v13, "Referer"

    const/4 v14, 0x0

    if-eqz v11, :cond_1

    if-ne v11, v12, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 362
    iget-object v11, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$pageUrl:Ljava/lang/String;

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    const-string/jumbo v15, "toLowerCase(...)"

    invoke-static {v11, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    move-object v15, v11

    check-cast v15, Ljava/lang/CharSequence;

    const-string v16, "dizipal"

    move-object/from16 v12, v16

    check-cast v12, Ljava/lang/CharSequence;

    move-object/from16 v16, v9

    const/4 v9, 0x0

    move-object/from16 p1, v11

    const/4 v11, 0x2

    invoke-static {v15, v12, v9, v11, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 364
    sget-object v0, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$pageUrl:Ljava/lang/String;

    iget-object v3, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$requestHeaders:Ljava/util/Map;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->L$1:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->label:I

    invoke-virtual {v0, v2, v3, v4}, Lcom/gunes/tv/DizipalResolver;->extractAndDecryptFromDizipalPage(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_2

    return-object v10

    .line 361
    :cond_2
    :goto_0
    check-cast v0, Ljava/lang/String;

    .line 365
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_4

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 366
    :cond_3
    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$this_resolveDirectIframeUrlIfPossible:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u26a1 Dizipal direkt iframe \u00e7\u00f6z\u00fcld\u00fc: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$requestHeaders:Ljava/util/Map;

    invoke-static {v2}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$pageUrl:Ljava/lang/String;

    .line 370
    invoke-interface {v2, v13, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    new-instance v3, Lcom/gunes/tv/DirectIframeResolution;

    invoke-direct {v3, v0, v2}, Lcom/gunes/tv/DirectIframeResolution;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object v3

    :cond_4
    :goto_1
    return-object v14

    .line 376
    :cond_5
    const-string v10, "iframe.php"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v15, v10, v9, v11, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    return-object v14

    .line 378
    :cond_6
    iget-object v9, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$pageUrl:Ljava/lang/String;

    iget-object v10, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$requestHeaders:Ljava/util/Map;

    iget-object v11, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$this_resolveDirectIframeUrlIfPossible:Lcom/gunes/tv/PlayerFragment;

    :try_start_0
    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 379
    new-instance v12, Lokhttp3/Request$Builder;

    invoke-direct {v12}, Lokhttp3/Request$Builder;-><init>()V

    .line 380
    invoke-virtual {v12, v9}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v12

    .line 381
    invoke-virtual {v12}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v12

    .line 382
    invoke-interface {v10, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    if-nez v15, :cond_7

    const-string v15, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"

    :cond_7
    invoke-virtual {v12, v4, v15}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 383
    const-string v12, "Accept"

    const-string/jumbo v15, "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

    invoke-virtual {v4, v12, v15}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 384
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_8

    const-string/jumbo v12, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    :cond_8
    invoke-virtual {v4, v3, v12}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 385
    const-string v4, "Cache-Control"

    const-string v12, "no-cache"

    invoke-virtual {v3, v4, v12}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 387
    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_a

    move-object v12, v4

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_9

    goto :goto_2

    :cond_9
    move-object v4, v14

    :goto_2
    if-eqz v4, :cond_a

    invoke-virtual {v3, v2, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 388
    :cond_a
    invoke-interface {v10, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_c

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    goto :goto_3

    :cond_b
    move-object v2, v14

    :goto_3
    if-eqz v2, :cond_c

    invoke-virtual {v3, v13, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 389
    :cond_c
    invoke-interface {v10, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_e

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_d

    goto :goto_4

    :cond_d
    move-object v2, v14

    :goto_4
    if-eqz v2, :cond_e

    invoke-virtual {v3, v0, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 391
    :cond_e
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v2

    check-cast v0, Lokhttp3/Response;

    .line 392
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3

    if-nez v3, :cond_f

    .line 393
    invoke-virtual {v11}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 397
    :cond_f
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_10
    move-object v0, v14

    :goto_5
    if-nez v0, :cond_11

    const-string v0, ""

    .line 398
    :cond_11
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 399
    invoke-virtual {v11}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 391
    :goto_6
    :try_start_2
    invoke-static {v2, v14}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object v14

    .line 403
    :cond_12
    :try_start_3
    invoke-static {v9, v0}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->access$findDirectIframeUrlInHtml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 404
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_14

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_7

    .line 409
    :cond_13
    invoke-static {v9, v10}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->access$buildInitialIframeNavigationHeaders(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 410
    invoke-virtual {v11}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0xb4

    invoke-static {v0, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    new-instance v4, Lcom/gunes/tv/DirectIframeResolution;

    invoke-direct {v4, v0, v3}, Lcom/gunes/tv/DirectIframeResolution;-><init>(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 391
    :try_start_4
    invoke-static {v2, v14}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 378
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_8

    .line 405
    :cond_14
    :goto_7
    :try_start_5
    invoke-virtual {v11}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object v3, v0

    .line 391
    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    .line 378
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 416
    :goto_8
    iget-object v2, v1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2;->$this_resolveDirectIframeUrlIfPossible:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-nez v3, :cond_15

    move-object v14, v0

    goto :goto_9

    .line 417
    :cond_15
    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "H\u0131zl\u0131 iframe \u00e7\u00f6z\u00fcm\u00fc hata verdi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9
    return-object v14
.end method
