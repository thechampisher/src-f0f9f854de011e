.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/VodItem;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/VodItem;",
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1"
    f = "MainActivityMediaHubVod.kt"
    i = {}
    l = {
        0x80
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $baseTimestamp:J

.field final synthetic $catalogEndpoint:Ljava/lang/String;

.field final synthetic $sig:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/lang/String;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$catalogEndpoint:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$sig:Ljava/lang/String;

    iput-wide p4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$baseTimestamp:J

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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$catalogEndpoint:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$sig:Ljava/lang/String;

    iget-wide v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$baseTimestamp:J

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItem;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 127
    iget v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->label:I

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

    .line 129
    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$catalogEndpoint:Ljava/lang/String;

    .line 133
    iget-object v5, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$source:Lcom/gunes/tv/VodSource;

    .line 134
    iget-object v6, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$sig:Ljava/lang/String;

    .line 135
    iget-wide v7, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->$baseTimestamp:J

    .line 137
    move-object v11, p0

    check-cast v11, Lkotlin/coroutines/Continuation;

    .line 128
    iput v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$trendingSeriesJob$1;->label:I

    const-string/jumbo v2, "tmdb.series"

    const-string/jumbo v3, "series/trendingDay"

    const-string/jumbo v4, "series"

    const/4 v9, 0x0

    const/4 v10, 0x5

    invoke-static/range {v1 .. v11}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$fetchCatalogItems(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;JIILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    return-object p1
.end method
