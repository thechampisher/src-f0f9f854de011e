.class final Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelListFragmentEpg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentEpgKt;->ensureEpgUrlResolved(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nChannelListFragmentEpg.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelListFragmentEpg.kt\ncom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,488:1\n1#2:489\n*E\n"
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
    c = "com.gunes.tv.ChannelListFragmentEpgKt$ensureEpgUrlResolved$2"
    f = "ChannelListFragmentEpg.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x98,
        0xa2
    }
    m = "invokeSuspend"
    n = {
        "mainActivity",
        "provider",
        "manualEpg",
        "mainActivity",
        "provider",
        "manualEpg",
        "headers"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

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

    new-instance p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;-><init>(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 135
    iget v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const-string v4, "EPG"

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/Provider;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_7

    :catch_0
    move-exception p1

    goto/16 :goto_8

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/Provider;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 136
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getEpgUrl$app_release()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_4

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getEpgUrl$app_release()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 138
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    instance-of v1, p1, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_5

    check-cast p1, Lcom/gunes/tv/MainActivity;

    goto :goto_1

    :cond_5
    move-object p1, v5

    :goto_1
    if-nez p1, :cond_6

    return-object v5

    .line 139
    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_14

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_9

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/gunes/tv/Provider;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    goto :goto_2

    :cond_8
    move-object v7, v5

    :goto_2
    check-cast v7, Lcom/gunes/tv/Provider;

    goto :goto_3

    :cond_9
    move-object v7, v5

    :goto_3
    if-nez v7, :cond_a

    goto/16 :goto_a

    .line 142
    :cond_a
    invoke-virtual {v7}, Lcom/gunes/tv/Provider;->getEpgSource()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b

    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_b

    goto :goto_4

    :cond_b
    move-object v1, v5

    :goto_4
    if-eqz v1, :cond_c

    .line 144
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/ChannelListFragment;->setEpgUrl$app_release(Ljava/lang/String;)V

    .line 145
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ensureEpgUrlResolved: Using manual epgSource="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 151
    :cond_c
    instance-of v6, v7, Lcom/gunes/tv/Provider$M3u8;

    if-eqz v6, :cond_e

    .line 152
    iget-object v2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    move-object v4, v7

    check-cast v4, Lcom/gunes/tv/Provider$M3u8;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$1:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$2:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->label:I

    invoke-static {v2, v4, v5}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->resolveEpgUrlFromM3u(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_d

    goto :goto_6

    .line 135
    :cond_d
    :goto_5
    check-cast p1, Ljava/lang/String;

    .line 153
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/ChannelListFragment;->setEpgUrl$app_release(Ljava/lang/String;)V

    return-object p1

    .line 156
    :cond_e
    instance-of v6, v7, Lcom/gunes/tv/Provider$Service;

    if-eqz v6, :cond_13

    .line 158
    :try_start_1
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v3, Ljava/util/Map;

    .line 159
    move-object v6, v7

    check-cast v6, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/ServiceProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_f

    const-string v8, "User-Agent"

    invoke-interface {v3, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    :cond_f
    move-object v6, v7

    check-cast v6, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/ServiceProvider;->getReferer()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_10

    const-string v8, "Referer"

    invoke-interface {v3, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    :cond_10
    move-object v6, v7

    check-cast v6, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/ServiceProvider;->getOrigin()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_11

    const-string v8, "Origin"

    invoke-interface {v3, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    :cond_11
    move-object v6, v7

    check-cast v6, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v6}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v6

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$1:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$2:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->L$3:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->label:I

    invoke-static {p1, v6, v3, v8}, Lcom/gunes/tv/MainActivityChannelFetchKt;->readServiceProviderJson(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ServiceProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_12

    :goto_6
    return-object v0

    .line 135
    :cond_12
    :goto_7
    check-cast p1, Ljava/lang/String;

    .line 163
    invoke-static {p1}, Lcom/gunes/tv/MainActivityChannelParsersKt;->extractEpgUrlFromJsonPayload(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 164
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/ChannelListFragment;->setEpgUrl$app_release(Ljava/lang/String;)V

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ensureEpgUrlResolved(Service): extracted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v5, p1

    goto :goto_9

    .line 168
    :goto_8
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Service JSON\'dan EPG URL \u00e7\u00f6z\u00fclemedi: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v4, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_9
    return-object v5

    .line 172
    :cond_13
    instance-of p1, v7, Lcom/gunes/tv/Provider$Xtream;

    if-eqz p1, :cond_14

    .line 173
    check-cast v7, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {v7}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/XtreamProvider;->getServerUrl()Ljava/lang/String;

    move-result-object p1

    new-array v0, v3, [C

    const/16 v1, 0x2f

    const/4 v2, 0x0

    aput-char v1, v0, v2

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 174
    invoke-virtual {v7}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/XtreamProvider;->getUsername()Ljava/lang/String;

    move-result-object v0

    .line 175
    invoke-virtual {v7}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getPassword()Ljava/lang/String;

    move-result-object v1

    .line 176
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

    .line 177
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;->$this_ensureEpgUrlResolved:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/ChannelListFragment;->setEpgUrl$app_release(Ljava/lang/String;)V

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ensureEpgUrlResolved(Xtream): auto="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    :cond_14
    :goto_a
    return-object v5
.end method
