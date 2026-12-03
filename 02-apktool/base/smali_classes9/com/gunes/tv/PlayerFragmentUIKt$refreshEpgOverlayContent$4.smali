.class final Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentUI.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentUIKt;->refreshEpgOverlayContent(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Channel;Z)V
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
    c = "com.gunes.tv.PlayerFragmentUIKt$refreshEpgOverlayContent$4"
    f = "PlayerFragmentUI.kt"
    i = {
        0x0,
        0x1,
        0x2,
        0x2
    }
    l = {
        0xe21,
        0xe32,
        0xe35
    }
    m = "invokeSuspend"
    n = {
        "loadedAny",
        "loadedAny",
        "xmltvUrl",
        "loadedAny"
    }
    s = {
        "I$0",
        "I$0",
        "L$0",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $displaySlots:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/EpgParser$ProgramSlot;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $expectedChannelId:Ljava/lang/String;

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

.field final synthetic $provider:Lcom/gunes/tv/Provider;

.field final synthetic $shouldExpandXmltv:Z

.field final synthetic $shouldExpandXtream:Z

.field final synthetic $this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $xtreamTarget:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZLcom/gunes/tv/EpgDataStore$XtreamEpgTarget;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Provider;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Lcom/gunes/tv/PlayerFragment;",
            "Lcom/gunes/tv/Provider;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/EpgParser$ProgramSlot;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$shouldExpandXtream:Z

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$xtreamTarget:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$channel:Lcom/gunes/tv/Channel;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$headers:Ljava/util/Map;

    iput-boolean p5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$shouldExpandXmltv:Z

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$provider:Lcom/gunes/tv/Provider;

    iput-object p8, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$expectedChannelId:Ljava/lang/String;

    iput-object p9, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$displaySlots:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;

    iget-boolean v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$shouldExpandXtream:Z

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$xtreamTarget:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$channel:Lcom/gunes/tv/Channel;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$headers:Ljava/util/Map;

    iget-boolean v5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$shouldExpandXmltv:Z

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$provider:Lcom/gunes/tv/Provider;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$expectedChannelId:Ljava/lang/String;

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$displaySlots:Ljava/util/List;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;-><init>(ZLcom/gunes/tv/EpgDataStore$XtreamEpgTarget;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Provider;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 3614
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v6, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->I$0:I

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->I$0:I

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3616
    iget-boolean p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$shouldExpandXtream:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$xtreamTarget:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    if-eqz p1, :cond_7

    .line 3617
    sget-object p1, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    .line 3618
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$channel:Lcom/gunes/tv/Channel;

    .line 3619
    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$xtreamTarget:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    .line 3620
    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$headers:Ljava/util/Map;

    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    .line 3617
    iput v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->I$0:I

    iput v6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->label:I

    invoke-virtual {p1, v1, v7, v8, v9}, Lcom/gunes/tv/EpgDataStore;->fetchXtreamChannelSchedule(Lcom/gunes/tv/Channel;Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    goto/16 :goto_4

    :cond_4
    move v1, v2

    .line 3614
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 3622
    move-object v7, p1

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    .line 3624
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 3625
    sget-object v1, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {v1, p1, v7, v8}, Lcom/gunes/tv/EpgDataStore;->formatNowNextFromSlots(Ljava/util/List;J)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$channel:Lcom/gunes/tv/Channel;

    .line 3626
    invoke-virtual {v9, v1}, Lcom/gunes/tv/Channel;->setCurrentEpg(Ljava/lang/String;)V

    .line 3628
    :cond_5
    sget-object v1, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {v1, p1, v7, v8}, Lcom/gunes/tv/EpgDataStore;->formatFullScheduleFromSlots(Ljava/util/List;J)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$channel:Lcom/gunes/tv/Channel;

    .line 3629
    invoke-virtual {v1, p1}, Lcom/gunes/tv/Channel;->setCurrentEpgFull(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    move v6, v1

    goto :goto_1

    :cond_7
    move v6, v2

    :cond_8
    :goto_1
    if-nez v6, :cond_10

    .line 3633
    iget-boolean p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$shouldExpandXmltv:Z

    if-eqz p1, :cond_10

    .line 3634
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$provider:Lcom/gunes/tv/Provider;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput v6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->I$0:I

    iput v4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->label:I

    invoke-static {p1, v1, v7}, Lcom/gunes/tv/PlayerFragmentUIKt;->access$resolveXmltvUrlForPlayer(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Provider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    goto :goto_4

    :cond_9
    move v1, v6

    .line 3614
    :goto_2
    check-cast p1, Ljava/lang/String;

    .line 3635
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_f

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_6

    .line 3636
    :cond_a
    sget-object v4, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v6}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v7}, Lcom/gunes/tv/PlayerFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v7

    if-eqz v7, :cond_b

    invoke-virtual {v7}, Lcom/gunes/tv/PlayerViewModel;->getProviderId()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_d

    :cond_b
    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$provider:Lcom/gunes/tv/Provider;

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    :cond_c
    move-object v7, v5

    :cond_d
    :goto_3
    invoke-virtual {v4, v6, v7, p1}, Lcom/gunes/tv/EpgDataStore;->rememberProviderEpgUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3637
    sget-object v4, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v6}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$headers:Ljava/util/Map;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->L$0:Ljava/lang/Object;

    iput v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->I$0:I

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->label:I

    invoke-virtual {v4, v6, p1, v7, v8}, Lcom/gunes/tv/EpgDataStore;->ensureXmltvLoaded(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_e

    :goto_4
    return-object v0

    :cond_e
    :goto_5
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_7

    :cond_f
    :goto_6
    move v6, v1

    .line 3641
    :cond_10
    :goto_7
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_11

    goto/16 :goto_a

    .line 3642
    :cond_11
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getEpgLoadingProgress$app_release()Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 v0, 0x8

    if-eqz p1, :cond_12

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 3643
    :cond_12
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getEpgScheduleHeaderRow$app_release()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_13

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 3644
    :cond_13
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_14
    move-object p1, v5

    :goto_8
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$expectedChannelId:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 3645
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$channel:Lcom/gunes/tv/Channel;

    invoke-static {p1, v1}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateOsdProgramInfoForChannel(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Channel;)V

    .line 3647
    :cond_15
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isEpgOverlayOpen$app_release()Z

    move-result p1

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    :cond_16
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$expectedChannelId:Ljava/lang/String;

    invoke-static {v5, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    if-eqz v6, :cond_17

    .line 3649
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$channel:Lcom/gunes/tv/Channel;

    invoke-static {p1, v0, v2}, Lcom/gunes/tv/PlayerFragmentUIKt;->refreshEpgOverlayContent(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Channel;Z)V

    goto :goto_9

    .line 3650
    :cond_17
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$displaySlots:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 3651
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$refreshEpgOverlayContent$4;->$this_refreshEpgOverlayContent:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getEpgHeaderMeta$app_release()Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_18

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3654
    :cond_18
    :goto_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 3641
    :cond_19
    :goto_a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
