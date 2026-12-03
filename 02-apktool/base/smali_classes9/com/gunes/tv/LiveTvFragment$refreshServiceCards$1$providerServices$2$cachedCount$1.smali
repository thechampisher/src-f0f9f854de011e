.class final Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LiveTvFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1"
    f = "LiveTvFragment.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0xc2
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1$1"
    }
    s = {
        "L$0",
        "L$1",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $mainActivity:Lcom/gunes/tv/MainActivity;

.field final synthetic $serviceId:Ljava/lang/String;

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->$serviceId:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;

    iget-object v1, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->$serviceId:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 190
    iget v2, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 191
    iget-object p1, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->$serviceId:Ljava/lang/String;

    :try_start_1
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 192
    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getLiveChannelCacheDatabase$app_release()Lcom/gunes/tv/LiveChannelCacheDatabase;

    move-result-object p1

    .line 193
    invoke-virtual {p1}, Lcom/gunes/tv/LiveChannelCacheDatabase;->liveChannelCacheDao()Lcom/gunes/tv/LiveChannelCacheDao;

    move-result-object p1

    .line 194
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->I$0:I

    iput v4, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;->label:I

    invoke-interface {p1, v2, p0}, Lcom/gunes/tv/LiveChannelCacheDao;->getItems(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    .line 190
    :cond_2
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 195
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    .line 191
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 196
    :goto_1
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object p1, v0

    :cond_3
    return-object p1
.end method
