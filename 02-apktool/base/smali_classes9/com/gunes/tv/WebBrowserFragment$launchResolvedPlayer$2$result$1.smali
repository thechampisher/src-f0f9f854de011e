.class final Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;",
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
    c = "com.gunes.tv.WebBrowserFragment$launchResolvedPlayer$2$result$1"
    f = "WebBrowserFragment.kt"
    i = {}
    l = {
        0x14ac
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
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

.field final synthetic $knownQualities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rawUrl:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$rawUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$headers:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$knownQualities:Ljava/util/Map;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$rawUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$headers:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$knownQualities:Ljava/util/Map;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 5291
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 5292
    sget-object v1, Lcom/gunes/tv/QualityAndMasterStreamResolver;->INSTANCE:Lcom/gunes/tv/QualityAndMasterStreamResolver;

    move p1, v2

    .line 5293
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$rawUrl:Ljava/lang/String;

    .line 5294
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$headers:Ljava/util/Map;

    .line 5295
    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/WebBrowserFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    const-string/jumbo v5, "requireContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5296
    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->$knownQualities:Ljava/util/Map;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 5292
    iput p1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;->label:I

    invoke-virtual/range {v1 .. v6}, Lcom/gunes/tv/QualityAndMasterStreamResolver;->resolveBestMasterOrQualities(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    return-object p1
.end method
