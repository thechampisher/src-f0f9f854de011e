.class final Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MHubEngine.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MHubEngine;->resolveVodAddonManifest(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/Pair<",
        "+",
        "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;",
        "+",
        "Ljava/lang/String;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMHubEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MHubEngine.kt\ncom/gunes/tv/MHubEngine$resolveVodAddonManifest$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,846:1\n1761#2,3:847\n295#2,2:850\n*S KotlinDebug\n*F\n+ 1 MHubEngine.kt\ncom/gunes/tv/MHubEngine$resolveVodAddonManifest$2\n*L\n322#1:847,3\n329#1:850,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0001*\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;",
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
    c = "com.gunes.tv.MHubEngine$resolveVodAddonManifest$2"
    f = "MHubEngine.kt"
    i = {
        0x1,
        0x1,
        0x1
    }
    l = {
        0x13f,
        0x152
    }
    m = "invokeSuspend"
    n = {
        "root",
        "vodRef",
        "subUrl"
    }
    s = {
        "L$0",
        "L$1",
        "L$2"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $rootBaseUrl:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->$rootBaseUrl:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;

    iget-object v0, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->$rootBaseUrl:Ljava/lang/String;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Pair<",
            "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 318
    iget v1, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->L$1:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;

    iget-object v1, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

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

    .line 319
    sget-object v5, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    iget-object v6, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->$rootBaseUrl:Ljava/lang/String;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->label:I

    const/4 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lcom/gunes/tv/MHubEngine;->fetchManifest$default(Lcom/gunes/tv/MHubEngine;Ljava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto/16 :goto_4

    :cond_3
    :goto_0
    check-cast p1, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    if-nez p1, :cond_4

    return-object v3

    .line 322
    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getCatalogs()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 847
    instance-of v5, v1, Ljava/util/Collection;

    const-string/jumbo v6, "series"

    if-eqz v5, :cond_5

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_1

    .line 848
    :cond_5
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/MHubEngine$MHubCatalog;

    .line 322
    invoke-virtual {v5}, Lcom/gunes/tv/MHubEngine$MHubCatalog;->getType()Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "video"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v5}, Lcom/gunes/tv/MHubEngine$MHubCatalog;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_2

    .line 323
    :cond_7
    :goto_1
    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getResources()Ljava/util/List;

    move-result-object v1

    const-string/jumbo v5, "source"

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 325
    :cond_8
    :goto_2
    new-instance v0, Lkotlin/Pair;

    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getBaseUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 329
    :cond_9
    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getSubAddons()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 850
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;

    .line 330
    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getEnabled()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getUrl()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    const-string/jumbo v9, "vod"

    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_c

    .line 331
    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getName()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    const-string v10, "movie"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_c

    .line 332
    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getName()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_c

    .line 333
    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getName()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v7, v9, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_3

    :cond_b
    move-object v5, v3

    .line 329
    :cond_c
    :goto_3
    check-cast v5, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;

    if-eqz v5, :cond_e

    .line 337
    sget-object v1, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    invoke-virtual {p1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getBaseUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Lcom/gunes/tv/MHubEngine;->resolveRelativeUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 338
    sget-object v7, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    move-object v10, p0

    check-cast v10, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->L$0:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->L$1:Ljava/lang/Object;

    iput-object v8, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->L$2:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/MHubEngine$resolveVodAddonManifest$2;->label:I

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lcom/gunes/tv/MHubEngine;->fetchManifest$default(Lcom/gunes/tv/MHubEngine;Ljava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_d

    :goto_4
    return-object v0

    :cond_d
    move-object v0, v8

    .line 318
    :goto_5
    check-cast p1, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    if-eqz p1, :cond_e

    .line 340
    new-instance v1, Lkotlin/Pair;

    invoke-direct {v1, p1, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_e
    return-object v3
.end method
