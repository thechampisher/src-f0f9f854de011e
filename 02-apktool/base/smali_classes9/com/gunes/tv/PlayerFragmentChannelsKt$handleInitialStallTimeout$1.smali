.class final Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentChannels.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentChannelsKt;->handleInitialStallTimeout(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V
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
    c = "com.gunes.tv.PlayerFragmentChannelsKt$handleInitialStallTimeout$1"
    f = "PlayerFragmentChannels.kt"
    i = {}
    l = {
        0x243
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activeUrl:Ljava/lang/String;

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $providerId:Ljava/lang/String;

.field final synthetic $scheduledUrl:Ljava/lang/String;

.field final synthetic $targetChannelId:Ljava/lang/String;

.field final synthetic $targetIndex:I

.field final synthetic $this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    iput p2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$targetIndex:I

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$targetChannelId:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$scheduledUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$activeUrl:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$providerId:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    iget v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$targetIndex:I

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$targetChannelId:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$scheduledUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$activeUrl:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$providerId:Ljava/lang/String;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;-><init>(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 578
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 579
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1$healthySource$1;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$activeUrl:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$providerId:Ljava/lang/String;

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1$healthySource$1;-><init>(Lcom/gunes/tv/Channel;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->label:I

    invoke-static {p1, v3, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 578
    :cond_2
    :goto_0
    check-cast p1, Lcom/gunes/tv/ChannelStreamSource;

    .line 590
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_4

    .line 591
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelIndex$app_release()I

    move-result v0

    iget v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$targetIndex:I

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    move-object v0, v1

    :goto_1
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$targetChannelId:Ljava/lang/String;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_3

    .line 592
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    move-object v0, v1

    :goto_2
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$scheduledUrl:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_7
    if-eqz p1, :cond_8

    .line 594
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getLiveStreamQualityMonitor$app_release()Lcom/gunes/tv/LiveStreamQualityMonitor;

    move-result-object v0

    const-wide/16 v3, 0x0

    invoke-static {v0, v3, v4, v2, v1}, Lcom/gunes/tv/LiveStreamQualityMonitor;->markSuggestionShown$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)V

    .line 595
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleInitialStallTimeout$1;->$this_handleInitialStallTimeout:Lcom/gunes/tv/PlayerFragment;

    .line 597
    sget-object v1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v1

    .line 598
    const-string v2, "Kanal yava\u015f a\u00e7\u0131l\u0131yor"

    .line 595
    invoke-static {v0, p1, v1, v2}, Lcom/gunes/tv/PlayerFragmentUIKt;->showStreamSourceSuggestionBanner(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/StreamHealthRecord;Ljava/lang/String;)V

    .line 601
    :cond_8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 591
    :cond_9
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 590
    :cond_a
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
