.class final Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->handlePlayInPlayerClick()V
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
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6060:1\n1#2:6061\n774#3:6062\n865#3,2:6063\n774#3:6065\n865#3,2:6066\n*S KotlinDebug\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1\n*L\n4621#1:6062\n4621#1:6063,2\n4623#1:6065\n4623#1:6066,2\n*E\n"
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
    c = "com.gunes.tv.WebBrowserFragment$handlePlayInPlayerClick$1"
    f = "WebBrowserFragment.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x11f8,
        0x1217
    }
    m = "invokeSuspend"
    n = {
        "targetUrl",
        "targetUrl",
        "nativeResult",
        "initialIframeUrl",
        "bestPostScan",
        "postScanVideos",
        "initialSubCount",
        "scanStartedAtMs",
        "maxScanWaitMs"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "J$0",
        "J$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $currentUrl:Ljava/lang/String;

.field final synthetic $pageTitle:Ljava/lang/String;

.field I$0:I

.field J$0:J

.field J$1:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$pageTitle:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance p1, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$pageTitle:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 4594
    iget v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->label:I

    const/16 v3, 0x96

    const/4 v4, 0x2

    const/4 v5, 0x1

    const-string v6, "layoutExtractingOverlay"

    const/16 v7, 0x8

    const/4 v8, 0x0

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget-wide v10, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->J$1:J

    iget-wide v12, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->J$0:J

    iget v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->I$0:I

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$3:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    iget-object v14, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$2:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    iget-object v15, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$1:Ljava/lang/Object;

    check-cast v15, Lcom/gunes/tv/ResolvedStreamCandidate;

    iget-object v9, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$0:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v18, v6

    goto/16 :goto_9

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v5, p1

    goto :goto_2

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4595
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getDetectedPlayerIframeUrl(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 4596
    iget-object v9, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v10, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    invoke-static {v9, v2, v10}, Lcom/gunes/tv/WebBrowserFragment;->access$isValidPlayerIframeCandidate(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_4

    goto :goto_1

    .line 4597
    :cond_4
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    .line 4600
    :goto_1
    iget-object v9, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v10, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$0:Ljava/lang/Object;

    iput v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->label:I

    invoke-static {v9, v10, v11}, Lcom/gunes/tv/WebBrowserFragment;->access$tryResolveNativeForCurrentTab(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_5

    goto/16 :goto_8

    .line 4594
    :cond_5
    :goto_2
    check-cast v5, Lcom/gunes/tv/ResolvedStreamCandidate;

    if-eqz v5, :cond_7

    .line 4602
    invoke-virtual {v5}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 4603
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-nez v1, :cond_6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_3

    :cond_6
    move-object v9, v1

    :goto_3
    invoke-virtual {v9, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4604
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, v8}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4605
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u26a1 [Native Pipeline] Video ba\u015far\u0131yla \u00e7\u00f6z\u00fcld\u00fc ("

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4606
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v5}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$pageTitle:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v5}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object v5

    invoke-static {v1, v2, v3, v4, v5}, Lcom/gunes/tv/WebBrowserFragment;->access$launchResolvedPlayer(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    .line 4607
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 4611
    :cond_7
    iget-object v9, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v9}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedSubtitles(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v9

    .line 4612
    iget-object v10, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v10}, Lcom/gunes/tv/WebBrowserFragment;->access$getDetectedPlayerIframeUrl(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v10

    .line 4613
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    const-wide/16 v13, 0x960

    move v15, v9

    move-object v9, v2

    move v2, v15

    move-object v15, v5

    const/4 v5, 0x0

    move-wide/from16 v21, v13

    move-object v14, v10

    move-wide v12, v11

    move-wide/from16 v10, v21

    .line 4617
    :goto_4
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/WebBrowserFragment;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$isPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 4618
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedSubtitles(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    if-gt v3, v2, :cond_8

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getDetectedPlayerIframeUrl(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    :cond_8
    const-wide/16 v10, 0x1068

    .line 4621
    :cond_9
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedVideoUrls(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 6062
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v7, v16

    check-cast v7, Ljava/util/Collection;

    .line 6063
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    .line 4621
    invoke-virtual {v8}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v17

    if-nez v17, :cond_a

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v5, v8}, Lcom/gunes/tv/WebBrowserFragment;->access$isPassiveUnverifiedGuess(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;)Z

    move-result v8

    if-nez v8, :cond_a

    .line 6063
    invoke-interface {v7, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_a
    const/4 v4, 0x2

    goto :goto_5

    .line 6064
    :cond_b
    check-cast v7, Ljava/util/List;

    .line 4622
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3, v7}, Lcom/gunes/tv/WebBrowserFragment;->access$selectBestMedia(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/List;)Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-result-object v3

    if-nez v3, :cond_e

    .line 4623
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedVideoUrls(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 6065
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 6066
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_d

    move-object/from16 v17, v4

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v18, v6

    move-object v6, v4

    check-cast v6, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-object/from16 v19, v7

    .line 4623
    invoke-virtual {v6}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v20, v15

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v15, "toLowerCase(...)"

    invoke-static {v7, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v7}, Lcom/gunes/tv/WebBrowserFragment;->access$isAdOrPreviewMediaUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v5, v6}, Lcom/gunes/tv/WebBrowserFragment;->access$isPassiveUnverifiedGuess(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;)Z

    move-result v6

    if-nez v6, :cond_c

    .line 6066
    invoke-interface {v8, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_c
    move-object/from16 v4, v17

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move-object/from16 v15, v20

    goto :goto_6

    :cond_d
    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v15

    .line 6067
    check-cast v8, Ljava/util/List;

    .line 4623
    invoke-static {v3, v8}, Lcom/gunes/tv/WebBrowserFragment;->access$selectBestMedia(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/List;)Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-result-object v3

    goto :goto_7

    :cond_e
    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v15

    :goto_7
    move-object v5, v3

    if-eqz v5, :cond_f

    .line 4625
    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result v3

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_13

    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v3

    if-nez v3, :cond_f

    goto :goto_a

    .line 4628
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v12

    cmp-long v3, v3, v10

    if-ltz v3, :cond_10

    goto :goto_a

    .line 4631
    :cond_10
    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput-object v9, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$0:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$1:Ljava/lang/Object;

    iput-object v14, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$2:Ljava/lang/Object;

    iput-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->L$4:Ljava/lang/Object;

    iput v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->I$0:I

    iput-wide v12, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->J$0:J

    iput-wide v10, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->J$1:J

    const/4 v4, 0x2

    iput v4, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->label:I

    const-wide/16 v6, 0x96

    invoke-static {v6, v7, v3}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_11

    :goto_8
    return-object v1

    :cond_11
    move-object/from16 v15, v20

    :goto_9
    move-object/from16 v6, v18

    const/16 v7, 0x8

    const/4 v8, 0x0

    goto/16 :goto_4

    :cond_12
    move-object/from16 v18, v6

    .line 4634
    :cond_13
    :goto_a
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_21

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$isPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_11

    :cond_14
    if-eqz v5, :cond_17

    .line 4639
    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result v1

    const/16 v4, 0x12c

    if-ge v1, v4, :cond_15

    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v1

    if-nez v1, :cond_17

    .line 4640
    :cond_15
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-nez v1, :cond_16

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_b

    :cond_16
    move-object v9, v1

    :goto_b
    const/16 v1, 0x8

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4641
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4642
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x96

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83d\ude80 Tarama sonras\u0131 bulunan en iyi master video \u00e7\u00f6z\u00fcmlenip ba\u015flat\u0131l\u0131yor: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4643
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$pageTitle:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v4

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v5}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedSubtitles(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/gunes/tv/WebBrowserFragment;->access$launchResolvedPlayer(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    .line 4644
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 4647
    :cond_17
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 4648
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-nez v1, :cond_18

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_c

    :cond_18
    move-object v9, v1

    :goto_c
    const/16 v1, 0x8

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4649
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4650
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$isAutoplayDispatched$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 4651
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 4655
    :cond_19
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getDetectedPlayerIframeUrl(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 4656
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    invoke-static {v2, v1, v3}, Lcom/gunes/tv/WebBrowserFragment;->access$isValidPlayerIframeCandidate(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    goto :goto_d

    :cond_1a
    const/4 v1, 0x0

    :goto_d
    if-eqz v1, :cond_1b

    move-object v9, v1

    .line 4658
    :cond_1b
    move-object v1, v9

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string v1, "about:blank"

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    sget-object v1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {v1, v9}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 4659
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-nez v1, :cond_1c

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_1c
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4660
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4661
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83c\udfac Evrensel Hayalet Motor (GeckoView) oynat\u0131c\u0131 moduna ge\u00e7iliyor: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4662
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$buildBrowserPlayerHeaders(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$currentUrl:Ljava/lang/String;

    .line 4663
    const-string v3, "Referer"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4665
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$pageTitle:Ljava/lang/String;

    invoke-static {v2, v9, v3, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$launchIframePlayer(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_10

    :cond_1d
    if-eqz v5, :cond_1f

    .line 4668
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-nez v1, :cond_1e

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_e

    :cond_1e
    move-object v9, v1

    :goto_e
    const/16 v1, 0x8

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4669
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4670
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->$pageTitle:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v4

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v5}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedSubtitles(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/gunes/tv/WebBrowserFragment;->access$launchResolvedPlayer(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    goto :goto_10

    .line 4672
    :cond_1f
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-nez v1, :cond_20

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_f

    :cond_20
    move-object v9, v1

    :goto_f
    const/16 v1, 0x8

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4673
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4674
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    sget v4, Lcom/gunes/tv/R$string;->ui_browser_no_video:I

    invoke-virtual {v3, v4}, Lcom/gunes/tv/WebBrowserFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 4677
    :goto_10
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :cond_21
    :goto_11
    const/4 v2, 0x0

    .line 4635
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$handlePlayInPlayerClick$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4636
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
