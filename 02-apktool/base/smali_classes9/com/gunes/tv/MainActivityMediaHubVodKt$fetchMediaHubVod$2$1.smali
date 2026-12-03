.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1233:1\n1869#2,2:1234\n*S KotlinDebug\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1\n*L\n63#1:1234,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        ""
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2$1"
    f = "MainActivityMediaHubVod.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x3e,
        0x40
    }
    m = "invokeSuspend"
    n = {
        "$this$forEach$iv",
        "element$iv",
        "batch",
        "$i$f$forEach",
        "$i$a$-forEach-MainActivityMediaHubVodKt$fetchMediaHubVod$2$1$1"
    }
    s = {
        "L$0",
        "L$3",
        "L$4",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $v2Items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItem;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItem;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$dao:Lcom/gunes/tv/VodDao;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$v2Items:Ljava/util/List;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$v2Items:Ljava/util/List;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;-><init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 61
    iget v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->I$0:I

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/util/Iterator;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$1:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/VodDao;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$0:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 62
    iget-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v1

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->label:I

    invoke-interface {p1, v1, v5}, Lcom/gunes/tv/VodDao;->deleteItemsBySourceId(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_2

    .line 63
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$v2Items:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    const/16 v1, 0xfa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->$dao:Lcom/gunes/tv/VodDao;

    .line 1234
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v6, p1

    move-object v5, v1

    move v1, v2

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Ljava/util/List;

    .line 64
    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$0:Ljava/lang/Object;

    iput-object v5, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$1:Ljava/lang/Object;

    iput-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$2:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$3:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->L$4:Ljava/lang/Object;

    iput v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->I$0:I

    iput v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->I$1:I

    iput v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMediaHubVod$2$1;->label:I

    invoke-interface {v5, v7, p0}, Lcom/gunes/tv/VodDao;->insertAllItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_2
    return-object v0

    .line 66
    :cond_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
