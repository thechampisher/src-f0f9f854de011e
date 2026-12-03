.class final Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMacVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMacVodKt;->fetchMacVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.MainActivityMacVodKt$fetchMacVod$4"
    f = "MainActivityMacVod.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x35,
        0x36
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "dVod",
        "dSeries",
        "$this$coroutineScope",
        "dVod",
        "dSeries"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $authedHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $portal:Ljava/lang/String;

.field final synthetic $seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $this_fetchMacVod:Lcom/gunes/tv/MainActivity;

.field final synthetic $vodGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$vodGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$portal:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$authedHeaders:Ljava/util/Map;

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

    new-instance v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$vodGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$portal:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$authedHeaders:Ljava/util/Map;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$0:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 50
    iget v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->label:I

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v8, :cond_1

    if-ne v2, v7, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$3:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$2:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/Deferred;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$1:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/Deferred;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$3:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$2:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/Deferred;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$1:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/Deferred;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 51
    new-instance p1, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4$dVod$1;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$portal:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$authedHeaders:Ljava/util/Map;

    const/4 v9, 0x0

    invoke-direct {p1, v2, v3, v4, v9}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4$dVod$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    move-object v4, p1

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object p1

    .line 52
    new-instance v2, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4$dSeries$1;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$portal:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$authedHeaders:Ljava/util/Map;

    invoke-direct {v2, v3, v4, v5, v9}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4$dSeries$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 53
    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$vodGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$1:Ljava/lang/Object;

    iput-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$2:Ljava/lang/Object;

    iput-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$3:Ljava/lang/Object;

    iput v8, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->label:I

    invoke-interface {p1, v4}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    goto :goto_1

    :cond_3
    move-object v10, v4

    move-object v4, p1

    move-object p1, v10

    .line 50
    :goto_0
    iput-object p1, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 54
    iget-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$1:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$2:Ljava/lang/Object;

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->L$3:Ljava/lang/Object;

    iput v7, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$4;->label:I

    invoke-interface {v3, v2}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    :goto_1
    return-object v0

    :cond_4
    move-object v0, p1

    move-object p1, v1

    .line 50
    :goto_2
    iput-object p1, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 55
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
