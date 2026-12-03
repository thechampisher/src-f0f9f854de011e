.class final Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelListFragmentChannels.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentChannelsKt;->removeChannelFromManagedUserList(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)V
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
    c = "com.gunes.tv.ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1"
    f = "ChannelListFragmentChannels.kt"
    i = {
        0x0
    }
    l = {
        0x48
    }
    m = "invokeSuspend"
    n = {
        "result"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $fragment:Lcom/gunes/tv/ChannelListFragment;

.field final synthetic $mainActivity:Lcom/gunes/tv/MainActivity;

.field final synthetic $provider:Lcom/gunes/tv/Provider$M3u8;

.field final synthetic $this_removeChannelFromManagedUserList:Lcom/gunes/tv/ChannelListFragment;

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/Provider$M3u8;",
            "Lcom/gunes/tv/Channel;",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$provider:Lcom/gunes/tv/Provider$M3u8;

    iput-object p3, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p4, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$this_removeChannelFromManagedUserList:Lcom/gunes/tv/ChannelListFragment;

    iput-object p5, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$fragment:Lcom/gunes/tv/ChannelListFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance v0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$provider:Lcom/gunes/tv/Provider$M3u8;

    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v4, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$this_removeChannelFromManagedUserList:Lcom/gunes/tv/ChannelListFragment;

    iget-object v5, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$fragment:Lcom/gunes/tv/ChannelListFragment;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 56
    iget v1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 58
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    .line 59
    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$M3u8;->getId()Ljava/lang/String;

    move-result-object v1

    .line 60
    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$channel:Lcom/gunes/tv/Channel;

    .line 57
    invoke-static {p1, v1, v3}, Lcom/gunes/tv/UserM3uListManagerKt;->removeChannelFromManagedUserM3uList(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/Channel;)Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 62
    invoke-virtual {p1}, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->getRemoved()Z

    move-result v3

    if-ne v3, v2, :cond_3

    .line 64
    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$this_removeChannelFromManagedUserList:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    .line 65
    iget-object v4, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$this_removeChannelFromManagedUserList:Lcom/gunes/tv/ChannelListFragment;

    .line 66
    sget v5, Lcom/gunes/tv/R$string;->toast_channel_removed_from_user_list:I

    .line 67
    iget-object v6, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v6

    .line 68
    invoke-virtual {p1}, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->getListName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    .line 65
    invoke-virtual {v4, v5, v6}, Lcom/gunes/tv/ChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    .line 63
    invoke-static {v3, v4, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 71
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 72
    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider$M3u8;->getId()Ljava/lang/String;

    move-result-object v3

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->label:I

    invoke-static {v1, v3, v4}, Lcom/gunes/tv/MainActivityChannelFetchKt;->invalidateLiveChannelCache(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 73
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$fragment:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$fragment:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider$M3u8;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 74
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$provider:Lcom/gunes/tv/Provider$M3u8;

    check-cast v0, Lcom/gunes/tv/Provider;

    invoke-static {p1, v0}, Lcom/gunes/tv/MainActivityChannelFetchKt;->fetchChannels(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;)V

    goto :goto_1

    .line 78
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$this_removeChannelFromManagedUserList:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    .line 79
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$this_removeChannelFromManagedUserList:Lcom/gunes/tv/ChannelListFragment;

    sget v2, Lcom/gunes/tv/R$string;->toast_channel_remove_from_user_list_failed:I

    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider$M3u8;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/ChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 77
    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 81
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 83
    :cond_4
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
