.class final Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodLookAheadSubtitleEngine.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;->startCoordinatorLoop()V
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
    c = "com.gunes.tv.VodLookAheadSubtitleEngine$startCoordinatorLoop$1"
    f = "VodLookAheadSubtitleEngine.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1
    }
    l = {
        0x255,
        0x26a
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "exo",
        "mainPos",
        "duration",
        "head",
        "leadMs",
        "$this$launch",
        "exo"
    }
    s = {
        "L$0",
        "L$1",
        "J$0",
        "J$1",
        "J$2",
        "J$3",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field J$0:J

.field J$1:J

.field J$2:J

.field J$3:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-direct {v0, v1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 581
    iget v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->label:I

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v5, :cond_1

    if-ne v3, v4, :cond_0

    iget-object v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$1:Ljava/lang/Object;

    check-cast v3, Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v3, v4

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$1:Ljava/lang/Object;

    check-cast v3, Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 582
    :goto_0
    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 583
    iget-object v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$refreshMainThreadSnapshots(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    .line 584
    iget-object v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getLookAheadPlayer$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 585
    iget-object v8, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getUsingLiveTapFallback$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Z

    move-result v8

    if-nez v8, :cond_8

    .line 586
    iget-object v8, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getCachedMainPlayerPosMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J

    move-result-wide v8

    .line 587
    iget-object v10, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v10}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getMainPlayer$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v10

    invoke-interface {v10}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v10

    .line 588
    iget-object v12, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v12}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getExtractedHeadMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J

    move-result-wide v12

    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v14

    const-wide/16 v16, 0x3e8

    const-wide/16 v6, 0x0

    invoke-static {v14, v15, v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 589
    iget-object v14, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v14, v12, v13}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$setExtractedHeadMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V

    sub-long v14, v12, v8

    move-wide/from16 v18, v6

    .line 594
    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result v6

    const/4 v7, 0x3

    const-string v4, "VodAiSubtitleEngine"

    if-ne v6, v7, :cond_4

    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v6

    if-eqz v6, :cond_4

    const-wide/16 v6, -0x9c4

    cmp-long v6, v14, v6

    if-gez v6, :cond_4

    .line 595
    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u26a1 \u00d6nden okuyucu ana oynat\u0131c\u0131n\u0131n gerisinde kald\u0131 ("

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, "ms), +9s ileri hizalan\u0131yor"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    iget-object v4, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const-wide/16 v6, 0x2328

    add-long/2addr v6, v8

    invoke-static {v4, v6, v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$realignExtractorToPosition(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V

    .line 597
    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v1, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$1:Ljava/lang/Object;

    iput-wide v8, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->J$0:J

    iput-wide v10, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->J$1:J

    iput-wide v12, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->J$2:J

    iput-wide v14, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->J$3:J

    iput v5, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->label:I

    const-wide/16 v6, 0x5dc

    invoke-static {v6, v7, v4}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_3

    goto/16 :goto_3

    :cond_3
    :goto_1
    const/4 v4, 0x2

    goto/16 :goto_0

    :cond_4
    cmp-long v6, v10, v18

    const/4 v7, 0x0

    if-lez v6, :cond_5

    sub-long v10, v10, v16

    cmp-long v6, v12, v10

    if-ltz v6, :cond_5

    .line 602
    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3, v7}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    goto :goto_2

    :cond_5
    const-wide/32 v8, 0x14c08

    cmp-long v6, v14, v8

    if-ltz v6, :cond_6

    .line 604
    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v6

    if-eqz v6, :cond_9

    .line 605
    invoke-interface {v3, v7}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    const/16 v6, 0x3e8

    int-to-long v6, v6

    .line 606
    div-long/2addr v14, v6

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u23f8\ufe0f \u00d6nden ses tamponu +"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "s doldu, \u00e7\u0131kar\u0131c\u0131 uyutuldu"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_6
    const-wide/32 v6, 0xafc8

    cmp-long v4, v14, v6

    if-gtz v4, :cond_9

    .line 608
    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v4

    if-nez v4, :cond_9

    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result v4

    const/4 v6, 0x4

    if-eq v4, v6, :cond_9

    .line 609
    iget-object v4, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v4, v12, v13}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$findNextUncoveredTimestamp(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)J

    move-result-wide v6

    const-wide/16 v8, 0x7d0

    add-long/2addr v12, v8

    cmp-long v4, v6, v12

    if-lez v4, :cond_7

    .line 611
    iget-object v4, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v4, v6, v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$realignExtractorToPosition(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V

    goto :goto_2

    .line 613
    :cond_7
    invoke-interface {v3, v5}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    goto :goto_2

    :cond_8
    const-wide/16 v16, 0x3e8

    .line 617
    :cond_9
    :goto_2
    iget-object v4, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$notifyStatusListeners(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    .line 618
    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v1, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->L$1:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startCoordinatorLoop$1;->label:I

    move-wide/from16 v6, v16

    invoke-static {v6, v7, v4}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_a

    :goto_3
    return-object v2

    :cond_a
    :goto_4
    move v4, v3

    goto/16 :goto_0

    .line 620
    :cond_b
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
