.class final Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MHubEngine.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MHubEngine;->resolveLiveAddonManifest(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nMHubEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MHubEngine.kt\ncom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,846:1\n1761#2,3:847\n295#2,2:850\n*S KotlinDebug\n*F\n+ 1 MHubEngine.kt\ncom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2\n*L\n287#1:847,3\n292#1:850,2\n*E\n"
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
    c = "com.gunes.tv.MHubEngine$resolveLiveAddonManifest$2"
    f = "MHubEngine.kt"
    i = {
        0x1,
        0x1,
        0x1
    }
    l = {
        0x11c,
        0x12c
    }
    m = "invokeSuspend"
    n = {
        "root",
        "liveRef",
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
            "Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->$rootBaseUrl:Ljava/lang/String;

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

    new-instance p1, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;

    iget-object v0, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->$rootBaseUrl:Ljava/lang/String;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 283
    iget v1, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->L$1:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;

    iget-object v1, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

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

    .line 284
    sget-object v5, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    iget-object v6, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->$rootBaseUrl:Ljava/lang/String;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->label:I

    const/4 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lcom/gunes/tv/MHubEngine;->fetchManifest$default(Lcom/gunes/tv/MHubEngine;Ljava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto/16 :goto_3

    :cond_3
    :goto_0
    move-object v1, p1

    check-cast v1, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    if-nez v1, :cond_4

    return-object v3

    .line 287
    :cond_4
    invoke-virtual {v1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getCatalogs()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 847
    instance-of v5, p1, Ljava/util/Collection;

    const-string v6, "live"

    if-eqz v5, :cond_5

    move-object v5, p1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_1

    .line 848
    :cond_5
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/MHubEngine$MHubCatalog;

    .line 287
    invoke-virtual {v5}, Lcom/gunes/tv/MHubEngine$MHubCatalog;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 288
    new-instance p1, Lkotlin/Pair;

    invoke-virtual {v1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getBaseUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 292
    :cond_7
    :goto_1
    invoke-virtual {v1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getSubAddons()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 850
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;

    .line 293
    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getEnabled()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getUrl()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v8, v9, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_a

    .line 294
    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getName()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v8, v9, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_a

    .line 295
    invoke-virtual {v7}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getName()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    const-string/jumbo v8, "tv"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v7, v8, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_2

    :cond_9
    move-object v5, v3

    .line 292
    :cond_a
    :goto_2
    check-cast v5, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;

    if-eqz v5, :cond_c

    .line 299
    sget-object p1, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getBaseUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5}, Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;->getUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v4, v6}, Lcom/gunes/tv/MHubEngine;->resolveRelativeUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 300
    sget-object v7, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    move-object v10, p0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v1, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->L$0:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->L$1:Ljava/lang/Object;

    iput-object v8, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->L$2:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/MHubEngine$resolveLiveAddonManifest$2;->label:I

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lcom/gunes/tv/MHubEngine;->fetchManifest$default(Lcom/gunes/tv/MHubEngine;Ljava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_b

    :goto_3
    return-object v0

    :cond_b
    move-object v0, v8

    .line 283
    :goto_4
    check-cast p1, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;

    if-eqz p1, :cond_c

    .line 302
    new-instance v1, Lkotlin/Pair;

    invoke-direct {v1, p1, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    .line 307
    :cond_c
    invoke-virtual {v1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getCatalogs()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-virtual {v1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getResources()Ljava/util/List;

    move-result-object p1

    const-string v0, "channel"

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_5

    :cond_d
    return-object v3

    .line 308
    :cond_e
    :goto_5
    new-instance p1, Lkotlin/Pair;

    invoke-virtual {v1}, Lcom/gunes/tv/MHubEngine$MHubAddonManifest;->getBaseUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method
