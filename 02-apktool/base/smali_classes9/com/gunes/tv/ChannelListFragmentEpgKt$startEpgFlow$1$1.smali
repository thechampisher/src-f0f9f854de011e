.class final Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelListFragmentEpg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$1"
    f = "ChannelListFragmentEpg.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $epgUpdates:Lcom/gunes/tv/EpgUpdateResult;

.field final synthetic $firstEpgPaint:Z

.field final synthetic $this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$MyVAtBw09R26HypShoE51xgAdbo(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->invokeSuspend$lambda$0$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Sy9jVfAgszo7WjKMWCEJ0IYnl5A(ZLcom/gunes/tv/EpgUpdateResult;Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->invokeSuspend$lambda$0(ZLcom/gunes/tv/EpgUpdateResult;Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lcom/gunes/tv/EpgUpdateResult;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$epgUpdates:Lcom/gunes/tv/EpgUpdateResult;

    iput-boolean p3, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$firstEpgPaint:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(ZLcom/gunes/tv/EpgUpdateResult;Lcom/gunes/tv/ChannelListFragment;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 83
    invoke-virtual {p1}, Lcom/gunes/tv/EpgUpdateResult;->getChangedChannelIds()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 84
    invoke-static {p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->forceRefreshAllChannelAdapters(Lcom/gunes/tv/ChannelListFragment;)V

    .line 87
    invoke-virtual {p2}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p0, :cond_0

    new-instance v0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, p1}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V

    const-wide/16 p1, 0xb4

    invoke-virtual {p0, v0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void

    .line 92
    :cond_1
    invoke-virtual {p1}, Lcom/gunes/tv/EpgUpdateResult;->getChangedChannelIds()Ljava/util/Set;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->refreshVisibleChannelAdaptersOptimized(Lcom/gunes/tv/ChannelListFragment;Ljava/util/Set;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/EpgUpdateResult;->getChangedChannelIds()Ljava/util/Set;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->refreshVisibleChannelAdaptersOptimized(Lcom/gunes/tv/ChannelListFragment;Ljava/util/Set;)V

    :cond_1
    :goto_0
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

    new-instance p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$epgUpdates:Lcom/gunes/tv/EpgUpdateResult;

    iget-boolean v2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$firstEpgPaint:Z

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;ZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 80
    iget v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 81
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$epgUpdates:Lcom/gunes/tv/EpgUpdateResult;

    invoke-static {p1, v0}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->applyEpgUpdates(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V

    .line 82
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$firstEpgPaint:Z

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$epgUpdates:Lcom/gunes/tv/EpgUpdateResult;

    iget-object v2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$this_startEpgFlow:Lcom/gunes/tv/ChannelListFragment;

    new-instance v3, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0, v1, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;-><init>(ZLcom/gunes/tv/EpgUpdateResult;Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1

    .line 80
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
