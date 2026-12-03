.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentVodPlayback.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->switchVodStreamSource(Lcom/gunes/tv/PlayerFragment;I)V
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1"
    f = "PlayerFragmentVodPlayback.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5
    }
    l = {
        0x3e0,
        0x3ea,
        0x3f0,
        0x3f2,
        0x3ff,
        0x407
    }
    m = "invokeSuspend"
    n = {
        "resolvedUrl",
        "migratedUrl",
        "lower",
        "isHtml",
        "hasVideoExtension",
        "resolvedUrl",
        "migratedUrl",
        "isHtml",
        "resolvedUrl",
        "migratedUrl",
        "directResolution",
        "isHtml",
        "resolvedUrl",
        "migratedUrl",
        "directResolution",
        "isHtml",
        "resolvedUrl",
        "migratedUrl",
        "isHtml"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "Z$0",
        "I$0",
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "I$0",
        "L$0",
        "L$1",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $requestId:J

.field final synthetic $targetSource:Lcom/gunes/tv/MHubEngine$MHubSourceItem;

.field final synthetic $this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $vodSource:Lcom/gunes/tv/VodSource;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field Z$0:Z

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/MHubEngine$MHubSourceItem;Landroid/content/Context;Lcom/gunes/tv/PlayerFragment;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/MHubEngine$MHubSourceItem;",
            "Landroid/content/Context;",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$vodSource:Lcom/gunes/tv/VodSource;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$targetSource:Lcom/gunes/tv/MHubEngine$MHubSourceItem;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$ctx:Landroid/content/Context;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    iput-wide p5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$requestId:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$vodSource:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$targetSource:Lcom/gunes/tv/MHubEngine$MHubSourceItem;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    iget-wide v5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$requestId:J

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;-><init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/MHubEngine$MHubSourceItem;Landroid/content/Context;Lcom/gunes/tv/PlayerFragment;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 991
    iget v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_1
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/DirectStreamResolution;

    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_2
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/DirectStreamResolution;

    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_3
    iget v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->I$0:I

    iget-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v3

    move-object v3, v4

    move-object/from16 v4, p1

    goto/16 :goto_3

    :pswitch_4
    iget-boolean v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->Z$0:Z

    iget-object v5, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v5

    move-object/from16 v5, p1

    goto/16 :goto_1

    :pswitch_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :pswitch_6
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 992
    iget-object v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$vodSource:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$targetSource:Lcom/gunes/tv/MHubEngine$MHubSourceItem;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->label:I

    invoke-static {v2, v5, v6}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->resolveSingleMHubSource(Ljava/lang/String;Lcom/gunes/tv/MHubEngine$MHubSourceItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_0

    goto/16 :goto_6

    .line 991
    :cond_0
    :goto_0
    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    .line 993
    sget-object v2, Lcom/gunes/tv/DomainSequenceManager;->INSTANCE:Lcom/gunes/tv/DomainSequenceManager;

    iget-object v5, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$ctx:Landroid/content/Context;

    invoke-virtual {v2, v5, v6}, Lcom/gunes/tv/DomainSequenceManager;->migrateUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 995
    iget-object v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v2, v8}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->isIframeUrl(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 997
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v7, "toLowerCase(...)"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 998
    const-string v7, ".m3u8"

    const/4 v9, 0x0

    const/4 v10, 0x2

    invoke-static {v5, v7, v9, v10, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, ".mp4"

    invoke-static {v5, v7, v9, v10, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 999
    const-string v7, ".mkv"

    invoke-static {v5, v7, v9, v10, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, ".ts"

    invoke-static {v5, v7, v9, v10, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1000
    new-instance v7, Lkotlin/text/Regex;

    const-string v11, "\\.(m3u8|mp4|mkv|ts|avi|flv)[?&]"

    invoke-direct {v7, v11}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v7, v11}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    :cond_1
    move v9, v3

    :cond_2
    if-nez v9, :cond_4

    .line 1002
    iget-object v7, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/Continuation;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    iput-boolean v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->Z$0:Z

    iput v9, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->I$0:I

    iput v10, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->label:I

    const/4 v9, 0x0

    move-object v10, v11

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->detectContentType$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_3

    goto/16 :goto_6

    .line 991
    :cond_3
    :goto_1
    check-cast v5, Ljava/lang/String;

    .line 1003
    const-string v7, "html"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    move v3, v2

    :goto_2
    move-object v2, v6

    move-object v9, v8

    if-eqz v3, :cond_9

    .line 1008
    iget-object v5, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    iget-object v6, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$vodSource:Lcom/gunes/tv/VodSource;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->I$0:I

    const/4 v4, 0x3

    iput v4, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->label:I

    invoke-static {v5, v9, v6, v7, v8}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->access$resolveDirectStreamIfPossible(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_5

    goto/16 :goto_6

    :cond_5
    move/from16 v16, v3

    move-object v3, v2

    move/from16 v2, v16

    .line 991
    :goto_3
    move-object v14, v4

    check-cast v14, Lcom/gunes/tv/DirectStreamResolution;

    if-eqz v14, :cond_7

    .line 1009
    invoke-virtual {v14}, Lcom/gunes/tv/DirectStreamResolution;->getStreamUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 1010
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v10, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$1;

    iget-object v11, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    iget-wide v12, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$requestId:J

    const/4 v15, 0x0

    invoke-direct/range {v10 .. v15}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$1;-><init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/DirectStreamResolution;Lkotlin/coroutines/Continuation;)V

    check-cast v10, Lkotlin/jvm/functions/Function2;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    iput v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->I$0:I

    const/4 v2, 0x4

    iput v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->label:I

    invoke-static {v4, v10, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_6

    goto :goto_6

    .line 1019
    :cond_6
    :goto_4
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1023
    :cond_7
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$2;

    iget-object v6, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    iget-wide v7, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$requestId:J

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$2;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    iput v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->I$0:I

    const/4 v2, 0x5

    iput v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    goto :goto_6

    .line 1028
    :cond_8
    :goto_5
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1031
    :cond_9
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$3;

    iget-object v6, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$this_switchVodStreamSource:Lcom/gunes/tv/PlayerFragment;

    iget-wide v7, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->$requestId:J

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$3;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->L$2:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->I$0:I

    const/4 v2, 0x6

    iput v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$switchVodStreamSource$1;->label:I

    invoke-static {v11, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a

    :goto_6
    return-object v1

    .line 1036
    :cond_a
    :goto_7
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
