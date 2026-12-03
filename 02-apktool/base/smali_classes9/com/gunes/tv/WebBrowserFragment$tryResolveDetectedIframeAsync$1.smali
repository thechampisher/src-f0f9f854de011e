.class final Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->tryResolveDetectedIframeAsync(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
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
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6060:1\n1#2:6061\n*E\n"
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
    c = "com.gunes.tv.WebBrowserFragment$tryResolveDetectedIframeAsync$1"
    f = "WebBrowserFragment.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x1199
    }
    m = "invokeSuspend"
    n = {
        "headers",
        "candidate"
    }
    s = {
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $capturedSessionId:J

.field final synthetic $cleanIframe:Ljava/lang/String;

.field final synthetic $detectedHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $parentUrl:Ljava/lang/String;

.field final synthetic $targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$parentUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$detectedHeaders:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$cleanIframe:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iput-wide p6, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$capturedSessionId:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$parentUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$detectedHeaders:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$cleanIframe:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-wide v6, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$capturedSessionId:J

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4492
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4494
    :try_start_1
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 4495
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$parentUrl:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$buildBrowserPlayerHeaders(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 4496
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$detectedHeaders:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getDetectedPlayerIframeHeaders()Ljava/util/Map;

    move-result-object v3

    .line 4497
    :cond_2
    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$parentUrl:Ljava/lang/String;

    .line 4494
    invoke-static {p1, v1, v3, v4}, Lcom/gunes/tv/WebBrowserFragment;->access$mergeIframeResolveHeaders(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 4499
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    sget-object v1, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$cleanIframe:Ljava/lang/String;

    invoke-virtual {v1, v3, p1}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v1

    iput-object v1, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 4500
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v3, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-static {v1, v3}, Lcom/gunes/tv/WebBrowserFragment;->access$isUsableNativeCandidate(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/ResolvedStreamCandidate;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$parentUrl:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$parentUrl:Ljava/lang/String;

    const-string v3, "about:blank"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 4501
    sget-object v1, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$parentUrl:Ljava/lang/String;

    invoke-virtual {v1, v3, p1}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v1

    iput-object v1, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 4504
    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v3, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-static {v1, v3}, Lcom/gunes/tv/WebBrowserFragment;->access$isUsableNativeCandidate(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/ResolvedStreamCandidate;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v1, :cond_4

    .line 4505
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-wide v6, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$capturedSessionId:J

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->label:I

    invoke-static {v1, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v0, :cond_4

    return-object v0

    .line 4523
    :cond_4
    :goto_0
    invoke-static {}, Lcom/gunes/tv/WebBrowserFragment;->access$getResolvingIframes$cp()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$cleanIframe:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    .line 4525
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 4523
    invoke-static {}, Lcom/gunes/tv/WebBrowserFragment;->access$getResolvingIframes$cp()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->$cleanIframe:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    throw p1
.end method
