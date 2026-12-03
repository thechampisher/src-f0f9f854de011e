.class final Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityXtreamParser.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1$2"
    f = "MainActivityXtreamParser.kt"
    i = {}
    l = {
        0xbe
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $this_fetchVodContent:Lcom/gunes/tv/MainActivity;

.field final synthetic $vodDao:Lcom/gunes/tv/VodDao;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodDao;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$vodDao:Lcom/gunes/tv/VodDao;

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

    new-instance p1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$vodDao:Lcom/gunes/tv/VodDao;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 189
    iget v1, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 190
    :try_start_1
    iget-object p1, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;->label:I

    invoke-static {p1, v1, v3, v4}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMediaHubVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p1, v0, :cond_2

    return-object v0

    .line 191
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Arka plan g\u00fcncelleme hatas\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MEDIAHUB_VOD"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    :cond_2
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
