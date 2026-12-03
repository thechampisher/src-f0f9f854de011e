.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityChannelFetch.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Integer;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$3"
    f = "MainActivityChannelFetch.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $cachedChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $fresh:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $headersToPassToFragment:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $listFragment:Lcom/gunes/tv/IListFragment;

.field final synthetic $this_fetchChannels:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Lcom/gunes/tv/IListFragment;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$fresh:Ljava/util/List;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$cachedChannels:Ljava/util/List;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$headersToPassToFragment:Ljava/util/HashMap;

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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$fresh:Ljava/util/List;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$cachedChannels:Ljava/util/List;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$headersToPassToFragment:Ljava/util/HashMap;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;-><init>(Lcom/gunes/tv/MainActivity;Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 618
    iget v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 619
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$fresh:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/MainActivity;->setAllChannels(Ljava/util/List;)V

    .line 620
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$cachedChannels:Ljava/util/List;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$fresh:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$areChannelListsEquivalent(Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    .line 621
    const-string v0, "MAC_STB"

    if-nez p1, :cond_0

    .line 622
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$fresh:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$headersToPassToFragment:Ljava/util/HashMap;

    invoke-interface {p1, v1, v2}, Lcom/gunes/tv/IListFragment;->updateChannels(Ljava/util/List;Ljava/util/HashMap;)V

    goto :goto_0

    .line 624
    :cond_0
    const-string p1, "Fresh veri cache ile ayn\u0131, UI yeniden \u00e7izilmedi."

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    .line 626
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$listFragment:Lcom/gunes/tv/IListFragment;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Lcom/gunes/tv/IListFragment;->showRefreshIndicator(Z)V

    .line 627
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$3;->$fresh:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Arka plan g\u00fcncelleme tamamland\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " kanal"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 618
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
