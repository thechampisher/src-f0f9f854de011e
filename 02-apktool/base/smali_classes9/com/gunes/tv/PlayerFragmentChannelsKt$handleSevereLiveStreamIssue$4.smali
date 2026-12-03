.class final Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentChannels.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentChannelsKt;->handleSevereLiveStreamIssue(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V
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
    value = "SMAP\nPlayerFragmentChannels.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentChannels.kt\ncom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1422:1\n295#2,2:1423\n*S KotlinDebug\n*F\n+ 1 PlayerFragmentChannels.kt\ncom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4\n*L\n847#1:1423,2\n*E\n"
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
    c = "com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4"
    f = "PlayerFragmentChannels.kt"
    i = {
        0x1
    }
    l = {
        0x31f,
        0x333
    }
    m = "invokeSuspend"
    n = {
        "healthySource"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activeUrl:Ljava/lang/String;

.field final synthetic $allSources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $previousSource:Lcom/gunes/tv/ChannelStreamSource;

.field final synthetic $providerId:Ljava/lang/String;

.field final synthetic $reason:Ljava/lang/String;

.field final synthetic $targetChannelId:Ljava/lang/String;

.field final synthetic $targetIndex:I

.field final synthetic $this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Lcom/gunes/tv/ChannelStreamSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;",
            "Lcom/gunes/tv/PlayerFragment;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$allSources:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    iput p3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetIndex:I

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetChannelId:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$activeUrl:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$channel:Lcom/gunes/tv/Channel;

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$reason:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$previousSource:Lcom/gunes/tv/ChannelStreamSource;

    iput-object p9, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$providerId:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$allSources:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    iget v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetIndex:I

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetChannelId:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$activeUrl:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$channel:Lcom/gunes/tv/Channel;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$reason:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$previousSource:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$providerId:Ljava/lang/String;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;-><init>(Ljava/util/List;Lcom/gunes/tv/PlayerFragment;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Lcom/gunes/tv/ChannelStreamSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 797
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ChannelStreamSource;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 798
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$allSources:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v3, :cond_4

    .line 799
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4$healthySource$1;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$channel:Lcom/gunes/tv/Channel;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$activeUrl:Ljava/lang/String;

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$providerId:Ljava/lang/String;

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4$healthySource$1;-><init>(Lcom/gunes/tv/Channel;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->label:I

    invoke-static {p1, v5, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto/16 :goto_3

    :cond_3
    :goto_0
    check-cast p1, Lcom/gunes/tv/ChannelStreamSource;

    move-object v6, p1

    goto :goto_1

    :cond_4
    move-object v6, v4

    .line 814
    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_b

    .line 815
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelIndex$app_release()I

    move-result p1

    iget v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetIndex:I

    if-ne p1, v1, :cond_15

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    move-object p1, v4

    :goto_2
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetChannelId:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_a

    :cond_7
    if-eqz v6, :cond_f

    .line 818
    sget-object p1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$activeUrl:Ljava/lang/String;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v1, v5}, Lcom/gunes/tv/ChannelStreamHealthManager;->sharesSingleSessionIdentity(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 819
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4$1;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$channel:Lcom/gunes/tv/Channel;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$providerId:Ljava/lang/String;

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4$1;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput-object v6, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->label:I

    invoke-static {p1, v5, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    :goto_3
    return-object v0

    :cond_8
    move-object v0, v6

    :goto_4
    move-object v6, v0

    .line 829
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_6

    .line 830
    :cond_a
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelIndex$app_release()I

    move-result p1

    iget v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetIndex:I

    if-ne p1, v0, :cond_d

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    :cond_b
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$targetChannelId:Ljava/lang/String;

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_5

    .line 832
    :cond_c
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$reason:Ljava/lang/String;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\ud83d\ude80 ["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] A\u011f\u0131r donma ("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") sonras\u0131 do\u011frulanan yede\u011fe ge\u00e7iliyor: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    .line 836
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$reason:Ljava/lang/String;

    .line 837
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$previousSource:Lcom/gunes/tv/ChannelStreamSource;

    .line 833
    invoke-static {p1, v6, v3, v0, v1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->switchToChannelStreamSource(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/ChannelStreamSource;ZLjava/lang/String;Lcom/gunes/tv/ChannelStreamSource;)Z

    .line 839
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    .line 841
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v0

    .line 842
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$previousSource:Lcom/gunes/tv/ChannelStreamSource;

    .line 843
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$reason:Ljava/lang/String;

    .line 839
    invoke-static {p1, v6, v0, v1, v2}, Lcom/gunes/tv/PlayerFragmentUIKt;->showStreamSourceAutoSwitchedBanner(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/StreamHealthRecord;Lcom/gunes/tv/ChannelStreamSource;Ljava/lang/String;)V

    goto/16 :goto_9

    .line 830
    :cond_d
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 829
    :cond_e
    :goto_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 846
    :cond_f
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$reason:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->tryAlternateTransportForCurrentSource(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_14

    .line 847
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$allSources:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$activeUrl:Ljava/lang/String;

    .line 1423
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    .line 848
    invoke-virtual {v2}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    .line 849
    sget-object v5, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v2

    goto :goto_7

    :cond_11
    move-object v2, v4

    :goto_7
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->WEB_IFRAME:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v2, v5, :cond_10

    goto :goto_8

    :cond_12
    move-object v1, v4

    .line 847
    :goto_8
    check-cast v1, Lcom/gunes/tv/ChannelStreamSource;

    const-wide/16 v5, 0x0

    if-eqz v1, :cond_13

    .line 852
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLiveStreamQualityMonitor$app_release()Lcom/gunes/tv/LiveStreamQualityMonitor;

    move-result-object v7

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$activeUrl:Ljava/lang/String;

    const/4 v11, 0x2

    const/4 v12, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v7 .. v12}, Lcom/gunes/tv/LiveStreamQualityMonitor;->canShowSuggestionFor$default(Lcom/gunes/tv/LiveStreamQualityMonitor;Ljava/lang/String;JILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 853
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->isStreamSourceBannerVisible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result p1

    if-nez p1, :cond_13

    .line 855
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLiveStreamQualityMonitor$app_release()Lcom/gunes/tv/LiveStreamQualityMonitor;

    move-result-object p1

    invoke-static {p1, v5, v6, v3, v4}, Lcom/gunes/tv/LiveStreamQualityMonitor;->markSuggestionShown$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)V

    .line 856
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    .line 858
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v1}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v0

    .line 859
    const-string v2, "Yay\u0131n donuyor \u2014 Web/Iframe yedek denenebilir"

    .line 856
    invoke-static {p1, v1, v0, v2}, Lcom/gunes/tv/PlayerFragmentUIKt;->showStreamSourceSuggestionBanner(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/StreamHealthRecord;Ljava/lang/String;)V

    .line 862
    :cond_13
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLiveStreamQualityMonitor$app_release()Lcom/gunes/tv/LiveStreamQualityMonitor;

    move-result-object p1

    invoke-static {p1, v5, v6, v3, v4}, Lcom/gunes/tv/LiveStreamQualityMonitor;->recordNoHealthyBackupFound$default(Lcom/gunes/tv/LiveStreamQualityMonitor;JILjava/lang/Object;)V

    .line 865
    :cond_14
    :goto_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 815
    :cond_15
    :goto_a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 814
    :cond_16
    :goto_b
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
