.class final Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->tryResolveNativeForCurrentTab(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/ResolvedStreamCandidate;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6060:1\n1#2:6061\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/ResolvedStreamCandidate;",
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
    c = "com.gunes.tv.WebBrowserFragment$tryResolveNativeForCurrentTab$2"
    f = "WebBrowserFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $browserHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentUrl:Ljava/lang/String;

.field final synthetic $detectedIframeHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ifUrl:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$ifUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$browserHeaders:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$detectedIframeHeaders:Ljava/util/Map;

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$currentUrl:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$ifUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$browserHeaders:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$detectedIframeHeaders:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$currentUrl:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;-><init>(Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/ResolvedStreamCandidate;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 4462
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4463
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$ifUrl:Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_1

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 4464
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$browserHeaders:Ljava/util/Map;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$detectedIframeHeaders:Ljava/util/Map;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$currentUrl:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$mergeIframeResolveHeaders(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 4465
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$ifUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object p1

    .line 4466
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$isUsableNativeCandidate(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/ResolvedStreamCandidate;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    .line 4470
    :cond_1
    :goto_0
    sget-object p1, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$currentUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->$browserHeaders:Ljava/util/Map;

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 4471
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveNativeForCurrentTab$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$isUsableNativeCandidate(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/ResolvedStreamCandidate;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object p1

    :cond_2
    return-object v0

    .line 4462
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
