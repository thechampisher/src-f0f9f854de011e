.class final Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentChannels.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentChannelsKt;->schedulePostTuneBackupAudit(Lcom/gunes/tv/PlayerFragment;)V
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
    c = "com.gunes.tv.PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1"
    f = "PlayerFragmentChannels.kt"
    i = {}
    l = {
        0x1f0
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activeUrl:Ljava/lang/String;

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $targetChannelId:Ljava/lang/String;

.field final synthetic $targetIndex:I

.field final synthetic $this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$4CrpEo_LBTz4g3-SZkQZmjrfQMA(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    iput p2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetIndex:I

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetChannelId:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$activeUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$channel:Lcom/gunes/tv/Channel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/List;)Lkotlin/Unit;
    .locals 2

    .line 511
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 512
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v1, "live"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    .line 513
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelIndex$app_release()I

    move-result v0

    if-ne v0, p1, :cond_6

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v0

    :goto_0
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    .line 514
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    invoke-static {v0, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 516
    :cond_5
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateStreamSourceButtonUI(Lcom/gunes/tv/PlayerFragment;)V

    .line 517
    invoke-static {p0, p4, p3, p5}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->access$maybeSuggestBetterBackupFromRecords(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/util/List;)V

    .line 518
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 513
    :cond_6
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 512
    :cond_7
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 511
    :cond_8
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    iget v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetIndex:I

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetChannelId:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$activeUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$channel:Lcom/gunes/tv/Channel;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;-><init>(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 495
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->label:I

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

    .line 496
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->label:I

    const-wide/16 v1, 0xfa0

    invoke-static {v1, v2, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 497
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_5

    .line 498
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v0, "live"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-eqz p1, :cond_4

    goto/16 :goto_4

    .line 499
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelIndex$app_release()I

    move-result p1

    iget v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetIndex:I

    if-ne p1, v0, :cond_b

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_5
    move-object p1, v0

    :goto_1
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetChannelId:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_3

    .line 500
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_7
    move-object p1, v0

    :goto_2
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$activeUrl:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 501
    :cond_8
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isDeviceNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_9

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_9
    move-object p1, v0

    .line 503
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 504
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 505
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerViewModel;->getProviderId()Ljava/lang/String;

    move-result-object p1

    :cond_a
    move-object v2, p1

    .line 506
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$channel:Lcom/gunes/tv/Channel;

    .line 507
    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$activeUrl:Ljava/lang/String;

    .line 508
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getProviderLevelHeaders$app_release()Ljava/util/Map;

    move-result-object v5

    .line 503
    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$this_schedulePostTuneBackupAudit:Lcom/gunes/tv/PlayerFragment;

    iget v8, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetIndex:I

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$targetChannelId:Ljava/lang/String;

    iget-object v10, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$activeUrl:Ljava/lang/String;

    iget-object v11, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1;->$channel:Lcom/gunes/tv/Channel;

    new-instance v6, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1$$ExternalSyntheticLambda0;

    invoke-direct/range {v6 .. v11}, Lcom/gunes/tv/PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;)V

    const/16 v9, 0x40

    const/4 v10, 0x0

    move-object v8, v6

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static/range {v0 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeBackupSourcesPostTune$default(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/util/Map;ZZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 519
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 499
    :cond_b
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 498
    :cond_c
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 497
    :cond_d
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
