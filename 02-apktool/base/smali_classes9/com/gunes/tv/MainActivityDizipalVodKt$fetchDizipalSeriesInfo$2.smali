.class final Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityDizipalVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/ParsedSeriesData;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityDizipalVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityDizipalVod.kt\ncom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 5 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,813:1\n1#2:814\n1#2:825\n1617#3,9:815\n1869#3:824\n1870#3:826\n1626#3:827\n1491#3:828\n1516#3,3:829\n1519#3,3:839\n1056#3:845\n1563#3:846\n1634#3,3:847\n1056#3:851\n382#4,7:832\n126#5:842\n153#5,2:843\n155#5:850\n*S KotlinDebug\n*F\n+ 1 MainActivityDizipalVod.kt\ncom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2\n*L\n728#1:825\n728#1:815,9\n728#1:824\n728#1:826\n728#1:827\n762#1:828\n762#1:829,3\n762#1:839,3\n767#1:845\n767#1:846\n767#1:847,3\n771#1:851\n762#1:832,7\n763#1:842\n763#1:843,2\n763#1:850\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/ParsedSeriesData;",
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
    c = "com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2"
    f = "MainActivityDizipalVod.kt"
    i = {
        0x0
    }
    l = {
        0x2b4
    }
    m = "invokeSuspend"
    n = {
        "series"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $itemStreamId:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$itemStreamId:Ljava/lang/String;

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

    new-instance p1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$itemStreamId:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/ParsedSeriesData;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 684
    iget v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->label:I

    const-string v3, "getApplicationContext(...)"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v6, p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 687
    :try_start_1
    new-instance v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iget-object v6, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v6}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v7

    iget-object v8, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$itemStreamId:Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$loadDizipalSeriesCache(Landroid/content/Context;ILjava/lang/String;)Lcom/gunes/tv/DizipalSeries;

    move-result-object v6

    iput-object v6, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 690
    iget-object v6, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez v6, :cond_5

    .line 691
    iget-object v6, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-static {v6, v7}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$getDizipalCachedInputStream(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;)Ljava/io/InputStream;

    move-result-object v6

    if-nez v6, :cond_4

    .line 692
    iget-object v6, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->L$0:Ljava/lang/Object;

    iput v4, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->label:I

    invoke-static {v6, v7, v8}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$getDizipalInputStream(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, v2

    .line 684
    :goto_0
    check-cast v6, Ljava/io/InputStream;

    if-nez v6, :cond_3

    return-object v5

    :cond_3
    move-object v2, v0

    .line 694
    :cond_4
    check-cast v6, Ljava/io/Closeable;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$itemStreamId:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    move-object v7, v6

    check-cast v7, Ljava/io/InputStream;

    invoke-static {v7, v0}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$findSeriesById(Ljava/io/InputStream;Ljava/lang/String;)Lcom/gunes/tv/DizipalSeries;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iput-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 695
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v0, :cond_5

    .line 696
    iget-object v0, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v3

    iget-object v6, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$itemStreamId:Ljava/lang/String;

    iget-object v7, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/DizipalSeries;

    invoke-static {v0, v3, v6, v7}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$saveDizipalSeriesCache(Landroid/content/Context;ILjava/lang/String;Lcom/gunes/tv/DizipalSeries;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 694
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 700
    :cond_5
    :goto_1
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez v0, :cond_6

    return-object v5

    .line 702
    :cond_6
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getTmdb_id()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    const-string v3, "null"

    const-string v6, "0"

    if-eqz v0, :cond_7

    :try_start_6
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    move-object v14, v0

    goto :goto_2

    :cond_7
    move-object v14, v5

    .line 703
    :goto_2
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImdb()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    const-string/jumbo v7, "tt"

    if-eqz v0, :cond_8

    :try_start_7
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-static {v0, v7, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-ne v0, v4, :cond_8

    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImdb()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_8
    move-object v0, v5

    .line 704
    :goto_3
    iget-object v8, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v8}, Lcom/gunes/tv/DizipalSeries;->getImdb_id()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_b

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_b

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_9

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9

    goto :goto_4

    :cond_9
    move-object v8, v5

    :goto_4
    if-nez v8, :cond_a

    goto :goto_5

    :cond_a
    move-object v15, v8

    goto :goto_6

    :cond_b
    :goto_5
    move-object v15, v0

    .line 705
    :goto_6
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImdb()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 706
    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    invoke-static {v0, v7, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_c

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "0.0"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    move-object v11, v0

    goto :goto_7

    :cond_c
    move-object v11, v5

    .line 708
    :goto_7
    new-instance v6, Lcom/gunes/tv/SeriesInfo;

    .line 709
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getDescription()Ljava/lang/String;

    move-result-object v7

    .line 710
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getPoster()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImage()Ljava/lang/String;

    move-result-object v0

    :cond_d
    move-object v8, v0

    .line 711
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getCast()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_e

    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/Iterable;

    const-string v0, ", "

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/CharSequence;

    const/16 v23, 0x3e

    const/16 v24, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v24}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    goto :goto_8

    :cond_e
    move-object v9, v5

    .line 714
    :goto_8
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getTrailer()Ljava/lang/String;

    move-result-object v12

    .line 715
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getCover_image()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getPoster()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImage()Ljava/lang/String;

    move-result-object v0

    :cond_f
    move-object v13, v0

    const/4 v10, 0x0

    .line 708
    invoke-direct/range {v6 .. v15}, Lcom/gunes/tv/SeriesInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    iget-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getEpisodes()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_10

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 721
    :cond_10
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_11

    new-instance v0, Lcom/gunes/tv/ParsedSeriesData;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v6, v2}, Lcom/gunes/tv/ParsedSeriesData;-><init>(Lcom/gunes/tv/SeriesInfo;Ljava/util/List;)V

    return-object v0

    .line 723
    :cond_11
    new-instance v3, Lkotlin/text/Regex;

    const-string v7, "(\\d+)\\.\\s*Sezon"

    sget-object v8, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v3, v7, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 724
    new-instance v7, Lkotlin/text/Regex;

    const-string v8, "(\\d+)\\.\\s*B\u00f6l\u00fcm"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v7, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 728
    check-cast v0, Ljava/lang/Iterable;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2;->$this_fetchDizipalSeriesInfo:Lcom/gunes/tv/MainActivity;

    .line 815
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .line 824
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 823
    check-cast v10, Lcom/gunes/tv/DizipalEpisode;

    .line 729
    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getVideo_source()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_12

    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getVideoUrl()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_12

    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getUrl()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_12

    move v12, v4

    goto/16 :goto_12

    .line 730
    :cond_12
    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getTitle()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_13

    const-string v12, ""

    .line 732
    :cond_13
    move-object v13, v12

    check-cast v13, Ljava/lang/CharSequence;

    const/4 v14, 0x2

    const/4 v15, 0x0

    invoke-static {v3, v13, v15, v14, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v13

    if-eqz v13, :cond_14

    invoke-interface {v13}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v13

    if-eqz v13, :cond_14

    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-eqz v13, :cond_14

    invoke-static {v13}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v13

    if-eqz v13, :cond_14

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_b

    .line 733
    :cond_14
    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getUrl()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_15

    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "(\\d+)-sezon"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v13, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    invoke-static {v4, v13, v15, v14, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_15

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_15

    const/4 v5, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_15

    invoke-static {v4}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_a

    :cond_15
    const/4 v4, 0x0

    :goto_a
    if-eqz v4, :cond_16

    .line 732
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v13

    :goto_b
    move/from16 v27, v13

    goto :goto_c

    :cond_16
    const/16 v27, 0x1

    .line 736
    :goto_c
    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getEpisode_number()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_18

    new-instance v5, Lkotlin/text/Regex;

    const-string v13, "(\\d+)"

    invoke-direct {v5, v13}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v13, 0x0

    invoke-static {v5, v4, v15, v14, v13}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_17

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_17

    const/4 v5, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_17

    invoke-static {v4}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_d

    :cond_17
    const/4 v4, 0x0

    :goto_d
    move-object v5, v4

    goto :goto_e

    :cond_18
    const/4 v5, 0x0

    .line 737
    :goto_e
    check-cast v12, Ljava/lang/CharSequence;

    const/4 v13, 0x0

    invoke-static {v7, v12, v15, v14, v13}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_19

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_19

    const/4 v12, 0x1

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_19

    invoke-static {v4}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_f

    :cond_19
    const/4 v4, 0x0

    .line 738
    :goto_f
    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getUrl()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_1a

    new-instance v13, Lkotlin/text/Regex;

    const-string v14, "(\\d+)-bolum"

    invoke-direct {v13, v14}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v12, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v14, 0x2

    invoke-static {v13, v12, v15, v14, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v12

    if-eqz v12, :cond_1a

    invoke-interface {v12}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1a

    const/4 v12, 0x1

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1b

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_10

    :cond_1a
    const/4 v12, 0x1

    :cond_1b
    const/4 v1, 0x0

    :goto_10
    if-eqz v5, :cond_1c

    .line 739
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_11

    :cond_1c
    if-eqz v4, :cond_1d

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_11

    :cond_1d
    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_11

    :cond_1e
    move v5, v12

    .line 741
    :goto_11
    sget-object v1, Lcom/gunes/tv/DomainSequenceManager;->INSTANCE:Lcom/gunes/tv/DomainSequenceManager;

    invoke-virtual {v8}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v4, v11}, Lcom/gunes/tv/DomainSequenceManager;->migrateUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 742
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v21

    .line 743
    invoke-virtual {v8}, Lcom/gunes/tv/MainActivity;->getDizipalEpisodeUrlCache$app_release()Ljava/util/Map;

    move-result-object v4

    invoke-static/range {v21 .. v21}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 745
    new-instance v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode;

    .line 748
    new-instance v18, Lcom/gunes/tv/Episode;

    .line 749
    invoke-static/range {v21 .. v21}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    .line 750
    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getEpisode_number()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ". B\u00f6l\u00fcm"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_1f
    move-object/from16 v20, v4

    .line 754
    invoke-virtual {v10}, Lcom/gunes/tv/DizipalEpisode;->getThumbnail()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move/from16 v26, v5

    .line 748
    invoke-direct/range {v18 .. v27}, Lcom/gunes/tv/Episode;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    move-object/from16 v4, v18

    move/from16 v13, v27

    .line 745
    invoke-direct {v1, v13, v5, v4}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode;-><init>(IILcom/gunes/tv/Episode;)V

    move-object v5, v1

    :goto_12
    if-eqz v5, :cond_20

    .line 823
    invoke-interface {v9, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_20
    move-object/from16 v1, p0

    move v4, v12

    const/4 v5, 0x0

    goto/16 :goto_9

    .line 827
    :cond_21
    check-cast v9, Ljava/util/List;

    .line 762
    check-cast v9, Ljava/lang/Iterable;

    .line 828
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 829
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 830
    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode;

    .line 762
    invoke-virtual {v4}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode;->getSeasonNumber()I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    .line 832
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_22

    .line 831
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 835
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 831
    :cond_22
    check-cast v5, Ljava/util/List;

    .line 839
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 842
    :cond_23
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 843
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 844
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 766
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ". Sezon"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 767
    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .line 845
    new-instance v5, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$lambda$6$$inlined$sortedBy$1;

    invoke-direct {v5}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$lambda$6$$inlined$sortedBy$1;-><init>()V

    check-cast v5, Ljava/util/Comparator;

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 846
    new-instance v5, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 847
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_15
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_24

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 848
    check-cast v7, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode;

    .line 767
    invoke-virtual {v7}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode;->getEpisode()Lcom/gunes/tv/Episode;

    move-result-object v7

    .line 848
    invoke-interface {v5, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 849
    :cond_24
    move-object v10, v5

    check-cast v10, Ljava/util/List;

    .line 768
    iget-object v4, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/DizipalSeries;

    invoke-virtual {v4}, Lcom/gunes/tv/DizipalSeries;->getCover_image()Ljava/lang/String;

    move-result-object v11

    .line 769
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    .line 764
    new-instance v7, Lcom/gunes/tv/Season;

    invoke-direct/range {v7 .. v12}, Lcom/gunes/tv/Season;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 844
    invoke-interface {v1, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 850
    :cond_25
    check-cast v1, Ljava/util/List;

    .line 842
    check-cast v1, Ljava/lang/Iterable;

    .line 851
    new-instance v0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$$inlined$sortedBy$1;

    invoke-direct {v0}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$$inlined$sortedBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 773
    new-instance v1, Lcom/gunes/tv/ParsedSeriesData;

    invoke-direct {v1, v6, v0}, Lcom/gunes/tv/ParsedSeriesData;-><init>(Lcom/gunes/tv/SeriesInfo;Ljava/util/List;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 775
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fetchDizipalSeriesInfo hatas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "DizipalVod"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v17, 0x0

    return-object v17
.end method
