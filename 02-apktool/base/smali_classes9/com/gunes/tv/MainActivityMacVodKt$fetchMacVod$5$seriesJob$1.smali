.class final Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMacVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.MainActivityMacVodKt$fetchMacVod$5$seriesJob$1"
    f = "MainActivityMacVod.kt"
    i = {}
    l = {
        0x52
    }
    m = "invokeSuspend"
    n = {}
    s = {}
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

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $this_fetchMacVod:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$portal:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$source:Lcom/gunes/tv/VodSource;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$authedHeaders:Ljava/util/Map;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$dao:Lcom/gunes/tv/VodDao;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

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

    new-instance v0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$portal:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$authedHeaders:Ljava/util/Map;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 80
    iget v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 82
    :try_start_1
    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$this_fetchMacVod:Lcom/gunes/tv/MainActivity;

    move p1, v2

    .line 83
    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$portal:Ljava/lang/String;

    .line 84
    const-string/jumbo v3, "series"

    .line 85
    const-string/jumbo v4, "series"

    .line 86
    iget-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$seriesGenreMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    .line 87
    iget-object v6, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$source:Lcom/gunes/tv/VodSource;

    .line 88
    iget-object v7, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$authedHeaders:Ljava/util/Map;

    .line 89
    iget-object v8, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$dao:Lcom/gunes/tv/VodDao;

    .line 90
    iget-object v9, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->$existingIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v9, Ljava/util/Set;

    move-object v10, p0

    check-cast v10, Lkotlin/coroutines/Continuation;

    .line 82
    iput p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$fetchMacVod$5$seriesJob$1;->label:I

    invoke-static/range {v1 .. v10}, Lcom/gunes/tv/MainActivityMacVodKt;->access$streamParseMacVodItems(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 93
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Dizi \u00e7ekme hatas\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "MAC_VOD"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 94
    :goto_2
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
