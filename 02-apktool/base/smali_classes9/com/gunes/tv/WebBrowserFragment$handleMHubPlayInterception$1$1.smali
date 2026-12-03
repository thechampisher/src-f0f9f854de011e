.class final Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6060:1\n1#2:6061\n*E\n"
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
    c = "com.gunes.tv.WebBrowserFragment$handleMHubPlayInterception$1$1"
    f = "WebBrowserFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $pageTitle:Ljava/lang/String;

.field final synthetic $res:Lcom/gunes/tv/MHubEngine$MHubResolveResult;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/MHubEngine$MHubResolveResult;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Lcom/gunes/tv/MHubEngine$MHubResolveResult;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$res:Lcom/gunes/tv/MHubEngine$MHubResolveResult;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$pageTitle:Ljava/lang/String;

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

    new-instance p1, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$res:Lcom/gunes/tv/MHubEngine$MHubResolveResult;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$pageTitle:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/MHubEngine$MHubResolveResult;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 5318
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->label:I

    if-nez v0, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 5319
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 5320
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$res:Lcom/gunes/tv/MHubEngine$MHubResolveResult;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubResolveResult;->getUrl()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 5321
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$res:Lcom/gunes/tv/MHubEngine$MHubResolveResult;

    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubResolveResult;->getName()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$pageTitle:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-nez v0, :cond_2

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getTitle()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_3

    sget p1, Lcom/gunes/tv/R$string;->ui_browser_mhub_live_default:I

    invoke-virtual {v1, p1}, Lcom/gunes/tv/WebBrowserFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "getString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object p1, v0

    :cond_3
    :goto_1
    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    .line 5322
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 5323
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$res:Lcom/gunes/tv/MHubEngine$MHubResolveResult;

    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubResolveResult;->getUrl()Ljava/lang/String;

    move-result-object v1

    .line 5325
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->$res:Lcom/gunes/tv/MHubEngine$MHubResolveResult;

    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubResolveResult;->getHeaders()Ljava/util/Map;

    move-result-object v3

    .line 5326
    sget-object v5, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v4, 0x0

    .line 5322
    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/WebBrowserFragment;->launchNativePlayer$default(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;ILjava/lang/Object;)V

    goto :goto_2

    .line 5329
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleMHubPlayInterception$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->ui_browser_mhub_resolve_failed:I

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 5331
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 5318
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
