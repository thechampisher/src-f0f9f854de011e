.class final Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1"
    f = "WebBrowserFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

.field final synthetic $tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Lcom/gunes/tv/MHubEngine$MHubAddonManifest;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;",
            "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->$manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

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

    new-instance p1, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->$manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Lcom/gunes/tv/MHubEngine$MHubAddonManifest;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2379
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2380
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2381
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1;->$manifest:Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    invoke-static {p1, v0}, Lcom/gunes/tv/WebBrowserFragment;->access$showMHubAddDialog(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/MHubEngine$MHubAddonManifest;)V

    .line 2383
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 2379
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
