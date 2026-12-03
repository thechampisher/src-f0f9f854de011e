.class final Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentUI.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentUIKt;->resolveXmltvUrlForPlayer(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Provider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentUI.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentUI.kt\ncom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6392:1\n1#2:6393\n295#3,2:6394\n*S KotlinDebug\n*F\n+ 1 PlayerFragmentUI.kt\ncom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2\n*L\n3452#1:6394,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2"
    f = "PlayerFragmentUI.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0xd84
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "ctx",
        "pid",
        "act",
        "effectiveProvider",
        "$this$invokeSuspend_u24lambda_u246",
        "headers",
        "$i$a$-runCatching-PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2$6"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $provider:Lcom/gunes/tv/Provider;

.field final synthetic $this_resolveXmltvUrlForPlayer:Lcom/gunes/tv/PlayerFragment;

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Provider;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Lcom/gunes/tv/Provider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$this_resolveXmltvUrlForPlayer:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$provider:Lcom/gunes/tv/Provider;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$this_resolveXmltvUrlForPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$provider:Lcom/gunes/tv/Provider;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;-><init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Provider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 3445
    iget v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$5:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$4:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/Provider;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$1:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_5

    :catchall_0
    move-exception p1

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3446
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$this_resolveXmltvUrlForPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 3447
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$this_resolveXmltvUrlForPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerViewModel;->getProviderId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4

    :cond_2
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$provider:Lcom/gunes/tv/Provider;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    move-object v2, v4

    .line 3448
    :cond_4
    :goto_0
    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$provider:Lcom/gunes/tv/Provider;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lcom/gunes/tv/Provider;->getEpgSource()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_6

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_6

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_5

    goto :goto_1

    :cond_5
    move-object v5, v4

    :goto_1
    if-eqz v5, :cond_6

    return-object v5

    .line 3449
    :cond_6
    sget-object v5, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {v5, p1, v2}, Lcom/gunes/tv/EpgDataStore;->getRememberedProviderEpgUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    return-object v5

    .line 3451
    :cond_7
    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$this_resolveXmltvUrlForPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v5}, Lcom/gunes/tv/PlayerFragment;->getMainActivity$app_release()Lcom/gunes/tv/MainActivity;

    move-result-object v5

    if-nez v5, :cond_8

    return-object v4

    .line 3452
    :cond_8
    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->$provider:Lcom/gunes/tv/Provider;

    if-nez v6, :cond_c

    invoke-virtual {v5}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_b

    check-cast v6, Ljava/lang/Iterable;

    .line 6394
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/gunes/tv/Provider;

    .line 3452
    invoke-virtual {v8}, Lcom/gunes/tv/Provider;->getSource()Ljava/lang/String;

    move-result-object v8

    const-string v9, "TV"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    goto :goto_2

    :cond_a
    move-object v7, v4

    :goto_2
    check-cast v7, Lcom/gunes/tv/Provider;

    move-object v6, v7

    goto :goto_3

    :cond_b
    move-object v6, v4

    :goto_3
    if-nez v6, :cond_c

    return-object v4

    .line 3453
    :cond_c
    invoke-virtual {v6}, Lcom/gunes/tv/Provider;->getEpgSource()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_e

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_e

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_d

    goto :goto_4

    :cond_d
    move-object v7, v4

    :goto_4
    if-eqz v7, :cond_e

    return-object v7

    .line 3455
    :cond_e
    instance-of v7, v6, Lcom/gunes/tv/Provider$Service;

    const/4 v8, 0x0

    if-eqz v7, :cond_14

    :try_start_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 3456
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v7, Ljava/util/Map;

    .line 3457
    move-object v9, v6

    check-cast v9, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v9

    invoke-virtual {v9}, Lcom/gunes/tv/ServiceProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_f

    const-string v10, "User-Agent"

    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3458
    :cond_f
    move-object v9, v6

    check-cast v9, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v9

    invoke-virtual {v9}, Lcom/gunes/tv/ServiceProvider;->getReferer()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_10

    const-string v10, "Referer"

    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3459
    :cond_10
    move-object v9, v6

    check-cast v9, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v9

    invoke-virtual {v9}, Lcom/gunes/tv/ServiceProvider;->getOrigin()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_11

    const-string v10, "Origin"

    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3460
    :cond_11
    move-object v9, v6

    check-cast v9, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v9}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v9

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$2:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$3:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$4:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$5:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->L$6:Ljava/lang/Object;

    iput v8, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->I$0:I

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2;->label:I

    invoke-static {v5, v9, v7, p0}, Lcom/gunes/tv/MainActivityChannelFetchKt;->readServiceProviderJson(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ServiceProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_12

    return-object v1

    .line 3445
    :cond_12
    :goto_5
    check-cast p1, Ljava/lang/String;

    .line 3461
    invoke-static {p1}, Lcom/gunes/tv/MainActivityChannelParsersKt;->extractEpgUrlFromJsonPayload(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3455
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_7

    :goto_6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 3462
    :goto_7
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_8

    :cond_13
    move-object v4, p1

    :goto_8
    check-cast v4, Ljava/lang/String;

    return-object v4

    .line 3463
    :cond_14
    instance-of p1, v6, Lcom/gunes/tv/Provider$Xtream;

    if-eqz p1, :cond_15

    .line 3464
    check-cast v6, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/XtreamProvider;->getServerUrl()Ljava/lang/String;

    move-result-object p1

    new-array v0, v3, [C

    const/16 v1, 0x2f

    aput-char v1, v0, v8

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 3465
    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/XtreamProvider;->getUsername()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getPassword()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/xmltv.php?username="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&password="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15
    return-object v4
.end method
