.class final Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;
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
    c = "com.gunes.tv.MainActivityMacVodKt$fetchMacVod$5"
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
        0x61,
        0x62
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "vodJob",
        "seriesJob",
        "$this$coroutineScope",
        "vodJob",
        "seriesJob"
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

.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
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

.field final synthetic $seriesOk:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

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

.field final synthetic $vodOk:Lkotlin/jvm/internal/Ref$BooleanRef;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/VodDao;",
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$vodOk:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$seriesOk:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$portal:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$vodGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$source:Lcom/gunes/tv/VodSource;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$authedHeaders:Ljava/util/Map;

    iput-object p8, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$dao:Lcom/gunes/tv/VodDao;

    iput-object p9, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    iput-object p10, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12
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

    new-instance v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$vodOk:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$seriesOk:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$portal:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$vodGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$source:Lcom/gunes/tv/VodSource;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$authedHeaders:Ljava/util/Map;

    iget-object v8, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v9, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    iget-object v10, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 62
    iget v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->label:I

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$3:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$2:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/Deferred;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$1:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$3:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v4, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$2:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/Deferred;

    iget-object v5, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$1:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v5

    move-object/from16 v5, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 63
    new-instance v10, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$vodJob$1;

    iget-object v11, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iget-object v12, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$portal:Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$vodGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v14, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$source:Lcom/gunes/tv/VodSource;

    iget-object v15, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$authedHeaders:Ljava/util/Map;

    iget-object v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v4, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const/16 v18, 0x0

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    invoke-direct/range {v10 .. v18}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$vodJob$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/coroutines/Continuation;)V

    move-object v5, v10

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v10

    .line 80
    new-instance v11, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;

    iget-object v12, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iget-object v13, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$portal:Ljava/lang/String;

    iget-object v14, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v15, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$authedHeaders:Ljava/util/Map;

    iget-object v4, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v5, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const/16 v19, 0x0

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    invoke-direct/range {v11 .. v19}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/coroutines/Continuation;)V

    move-object v5, v11

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v4

    .line 97
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$vodOk:Lkotlin/jvm/internal/Ref$BooleanRef;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$0:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$2:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$3:Ljava/lang/Object;

    iput v9, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->label:I

    invoke-interface {v10, v5}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 98
    iget-object v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->$seriesOk:Lkotlin/jvm/internal/Ref$BooleanRef;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$0:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$2:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->L$3:Ljava/lang/Object;

    iput v8, v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->label:I

    invoke-interface {v4, v5}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    :goto_1
    return-object v1

    :cond_4
    move-object v1, v3

    :goto_2
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iput-boolean v2, v1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 99
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
