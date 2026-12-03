.class final Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QualityAndMasterStreamResolver.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/QualityAndMasterStreamResolver;->resolveBestMasterOrQualities(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nQualityAndMasterStreamResolver.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QualityAndMasterStreamResolver.kt\ncom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,322:1\n630#2,3:323\n*S KotlinDebug\n*F\n+ 1 QualityAndMasterStreamResolver.kt\ncom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2\n*L\n290#1:323,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;",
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
    c = "com.gunes.tv.QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2"
    f = "QualityAndMasterStreamResolver.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xfe,
        0x10d,
        0x11b
    }
    m = "invokeSuspend"
    n = {
        "lower",
        "lower",
        "verifiedQualities",
        "masterCandidates",
        "mUrl",
        "lower",
        "verifiedQualities",
        "masterCandidates",
        "resCandidates",
        "label",
        "cUrl"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "L$4",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$5",
        "L$6"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $knownCandidateQualities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $primaryUrl:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$headers:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$knownCandidateQualities:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$context:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;

    iget-object v1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$headers:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$knownCandidateQualities:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$context:Landroid/content/Context;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 243
    iget v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->label:I

    const/4 v3, 0x3

    const/16 v4, 0x96

    const-string v5, "QualityResolver"

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-eq v2, v9, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$5:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$4:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    iget-object v12, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$3:Ljava/lang/Object;

    check-cast v12, Ljava/util/Map;

    iget-object v13, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$2:Ljava/lang/Object;

    check-cast v13, Ljava/util/List;

    iget-object v14, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$1:Ljava/lang/Object;

    check-cast v14, Ljava/util/LinkedHashMap;

    iget-object v15, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$0:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v6, p1

    goto/16 :goto_6

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/util/LinkedHashMap;

    iget-object v13, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$0:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto/16 :goto_3

    :cond_2
    iget-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v10, p1

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 244
    iget-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v10, "toLowerCase(...)"

    invoke-static {v2, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 247
    move-object v10, v2

    check-cast v10, Ljava/lang/CharSequence;

    const-string v11, "master.m3u8"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v8, v9, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_19

    const-string v11, "/master."

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v8, v9, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_19

    const-string v11, "master.txt"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v8, v9, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_19

    .line 248
    const-string/jumbo v11, "virtual_master"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v8, v9, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_19

    const-string/jumbo v11, "rapidvid_resolved"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v8, v9, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_19

    const-string v11, "/nm.php"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v8, v9, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    goto/16 :goto_b

    .line 254
    :cond_4
    sget-object v10, Lcom/gunes/tv/QualityAndMasterStreamResolver;->INSTANCE:Lcom/gunes/tv/QualityAndMasterStreamResolver;

    iget-object v11, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    iget-object v12, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$headers:Ljava/util/Map;

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$0:Ljava/lang/Object;

    iput v6, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->label:I

    invoke-virtual {v10, v11, v12, v13}, Lcom/gunes/tv/QualityAndMasterStreamResolver;->isMasterPlaylistContent(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_5

    goto/16 :goto_5

    :cond_5
    :goto_0
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 255
    iget-object v1, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83c\udfaf \u0130\u00e7erik kontrol\u00fcyle Master Playlist do\u011fruland\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    new-instance v1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    iget-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v2, v6, v3}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;-><init>(Ljava/lang/String;ZLjava/util/List;)V

    return-object v1

    .line 259
    :cond_6
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    .line 262
    iget-object v11, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$knownCandidateQualities:Ljava/util/Map;

    invoke-interface {v11}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_7
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 263
    move-object v14, v12

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_7

    move-object v14, v10

    check-cast v14, Ljava/util/Map;

    invoke-interface {v14, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 267
    :cond_8
    sget-object v11, Lcom/gunes/tv/QualityAndMasterStreamResolver;->INSTANCE:Lcom/gunes/tv/QualityAndMasterStreamResolver;

    iget-object v12, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-virtual {v11, v12}, Lcom/gunes/tv/QualityAndMasterStreamResolver;->deriveMasterCandidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    .line 268
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move-object v13, v12

    move-object v12, v10

    move-object v10, v13

    move-object v13, v2

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 269
    sget-object v14, Lcom/gunes/tv/QualityAndMasterStreamResolver;->INSTANCE:Lcom/gunes/tv/QualityAndMasterStreamResolver;

    iget-object v15, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$headers:Ljava/util/Map;

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v13, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$0:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$1:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$2:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$3:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$4:Ljava/lang/Object;

    iput v9, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->label:I

    invoke-virtual {v14, v2, v15, v7}, Lcom/gunes/tv/QualityAndMasterStreamResolver;->probeUrl(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_9

    goto/16 :goto_5

    :cond_9
    :goto_3
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_a

    .line 270
    invoke-static {v2, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u2705 Sunucuda me\u015fru Master Playlist bulundu: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    new-instance v1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v2, v6, v3}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;-><init>(Ljava/lang/String;ZLjava/util/List;)V

    return-object v1

    :cond_a
    const/4 v7, 0x0

    const/4 v8, 0x0

    goto :goto_2

    .line 276
    :cond_b
    sget-object v2, Lcom/gunes/tv/QualityAndMasterStreamResolver;->INSTANCE:Lcom/gunes/tv/QualityAndMasterStreamResolver;

    iget-object v7, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-virtual {v2, v7}, Lcom/gunes/tv/QualityAndMasterStreamResolver;->deriveResolutionCandidates(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 277
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v14, v12

    move-object v15, v13

    move-object v12, v2

    move-object v13, v11

    move-object v11, v7

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 278
    invoke-virtual {v14, v10}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    .line 279
    iget-object v7, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-static {v2, v7, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 280
    move-object v7, v14

    check-cast v7, Ljava/util/Map;

    invoke-interface {v7, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 283
    :cond_c
    sget-object v7, Lcom/gunes/tv/QualityAndMasterStreamResolver;->INSTANCE:Lcom/gunes/tv/QualityAndMasterStreamResolver;

    iget-object v8, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$headers:Ljava/util/Map;

    move-object v9, v0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v15, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$0:Ljava/lang/Object;

    iput-object v14, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$1:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$2:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$3:Ljava/lang/Object;

    iput-object v11, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$4:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$5:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->L$6:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->label:I

    invoke-virtual {v7, v2, v8, v9}, Lcom/gunes/tv/QualityAndMasterStreamResolver;->probeUrl(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_d

    :goto_5
    return-object v1

    :cond_d
    :goto_6
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_e

    .line 284
    invoke-static {v2, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "\u2705 Sunucuda "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " kalitesi do\u011fruland\u0131: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    move-object v6, v14

    check-cast v6, Ljava/util/Map;

    invoke-interface {v6, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    :goto_7
    const/4 v6, 0x1

    const/4 v9, 0x2

    goto/16 :goto_4

    .line 290
    :cond_f
    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v1

    const-string v2, "Varsay\u0131lan"

    const-string v3, "1080p"

    if-nez v1, :cond_12

    move-object v1, v14

    check-cast v1, Ljava/util/Map;

    iget-object v6, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    .line 323
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_10

    goto :goto_8

    .line 324
    :cond_10
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 290
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/4 v8, 0x1

    invoke-static {v7, v6, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_11

    goto :goto_a

    .line 292
    :cond_12
    :goto_8
    check-cast v15, Ljava/lang/CharSequence;

    const-string v1, "1080"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x2

    invoke-static {v15, v1, v7, v8, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    move-object v1, v3

    goto :goto_9

    .line 293
    :cond_13
    const-string v1, "720"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v15, v1, v7, v8, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "720p"

    goto :goto_9

    .line 294
    :cond_14
    const-string v1, "480"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v15, v1, v7, v8, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v1, "480p"

    goto :goto_9

    .line 295
    :cond_15
    const-string v1, "360"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v15, v1, v7, v8, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "360p"

    goto :goto_9

    :cond_16
    move-object v1, v2

    .line 298
    :goto_9
    move-object v6, v14

    check-cast v6, Ljava/util/Map;

    iget-object v7, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-interface {v6, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    :goto_a
    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/4 v8, 0x1

    if-le v1, v8, :cond_17

    .line 303
    sget-object v1, Lcom/gunes/tv/QualityAndMasterStreamResolver;->INSTANCE:Lcom/gunes/tv/QualityAndMasterStreamResolver;

    iget-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$context:Landroid/content/Context;

    move-object v3, v14

    check-cast v3, Ljava/util/Map;

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/QualityAndMasterStreamResolver;->buildSyntheticMasterPlaylist(Landroid/content/Context;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 304
    new-instance v2, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    .line 307
    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    const-string v4, "<get-keys>(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 304
    invoke-direct {v2, v1, v8, v3}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;-><init>(Ljava/lang/String;ZLjava/util/List;)V

    return-object v2

    .line 312
    :cond_17
    invoke-virtual {v14, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_18

    .line 314
    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\ud83d\ude80 Tekil 1080p ak\u0131\u015f\u0131 se\u00e7ildi: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    new-instance v2, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/4 v7, 0x0

    invoke-direct {v2, v1, v7, v3}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;-><init>(Ljava/lang/String;ZLjava/util/List;)V

    return-object v2

    :cond_18
    const/4 v7, 0x0

    .line 319
    new-instance v1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    iget-object v3, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v3, v7, v2}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;-><init>(Ljava/lang/String;ZLjava/util/List;)V

    return-object v1

    .line 249
    :cond_19
    :goto_b
    iget-object v1, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83c\udfaf Zaten Master Playlist (URL): "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    new-instance v1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    iget-object v2, v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2;->$primaryUrl:Ljava/lang/String;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    const/4 v8, 0x1

    invoke-direct {v1, v2, v8, v3}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;-><init>(Ljava/lang/String;ZLjava/util/List;)V

    return-object v1
.end method
