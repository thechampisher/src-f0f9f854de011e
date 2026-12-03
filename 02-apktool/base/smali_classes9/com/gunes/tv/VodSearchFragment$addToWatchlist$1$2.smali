.class final Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodSearchFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.VodSearchFragment$addToWatchlist$1$2"
    f = "VodSearchFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $item:Lcom/gunes/tv/VodListSummary;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSearchFragment;",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->$item:Lcom/gunes/tv/VodListSummary;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;

    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;-><init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1118
    iget v0, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1119
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->this$0:Lcom/gunes/tv/VodSearchFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_watchlist_added_format:I

    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->$item:Lcom/gunes/tv/VodListSummary;

    invoke-virtual {v2}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/VodSearchFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1120
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getMainActivity(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0, v1}, Lcom/gunes/tv/MainActivityDrawerKt;->refreshDrawerContent$default(Lcom/gunes/tv/MainActivity;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 1121
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1$2;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getMainActivity(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/gunes/tv/MainActivityTvHomeKt;->refreshWatchlistChannel(Lcom/gunes/tv/MainActivity;)V

    .line 1122
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1118
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
