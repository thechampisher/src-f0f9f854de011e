.class final Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityDizipalVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/MovieInfo;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityDizipalVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityDizipalVod.kt\ncom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,813:1\n1#2:814\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/MovieInfo;",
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
    c = "com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalMovieInfo$2"
    f = "MainActivityDizipalVod.kt"
    i = {}
    l = {
        0x312
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $itemStreamId:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $this_fetchDizipalMovieInfo:Lcom/gunes/tv/MainActivity;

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
            "Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$this_fetchDizipalMovieInfo:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$itemStreamId:Ljava/lang/String;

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

    new-instance p1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$this_fetchDizipalMovieInfo:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$itemStreamId:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/MovieInfo;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 783
    iget v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v2, p1

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_8

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 785
    :try_start_1
    iget-object v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$this_fetchDizipalMovieInfo:Lcom/gunes/tv/MainActivity;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-static {v2, v5}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$getDizipalCachedInputStream(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;)Ljava/io/InputStream;

    move-result-object v2

    if-nez v2, :cond_3

    .line 786
    iget-object v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$this_fetchDizipalMovieInfo:Lcom/gunes/tv/MainActivity;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$source:Lcom/gunes/tv/VodSource;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v3, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->label:I

    invoke-static {v2, v5, v6}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$getDizipalInputStream(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_2

    return-object v0

    .line 783
    :cond_2
    :goto_0
    check-cast v2, Ljava/io/InputStream;

    if-nez v2, :cond_3

    return-object v4

    .line 788
    :cond_3
    check-cast v2, Ljava/io/Closeable;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalMovieInfo$2;->$itemStreamId:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    move-object v5, v2

    check-cast v5, Ljava/io/InputStream;

    invoke-static {v5, v0}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$findSeriesById(Ljava/io/InputStream;Ljava/lang/String;)Lcom/gunes/tv/DizipalSeries;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {v2, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v0, :cond_4

    return-object v4

    .line 789
    :cond_4
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getTmdb_id()Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    const-string v5, "null"

    const-string v6, "0"

    if-eqz v2, :cond_5

    :try_start_4
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    move-object v7, v2

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    move-object v13, v2

    goto :goto_1

    :cond_5
    move-object v13, v4

    .line 790
    :goto_1
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImdb()Ljava/lang/String;

    move-result-object v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const-string/jumbo v7, "tt"

    if-eqz v2, :cond_6

    :try_start_5
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-static {v2, v7, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-ne v2, v3, :cond_6

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImdb()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_6
    move-object v2, v4

    .line 791
    :goto_2
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImdb_id()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    goto :goto_3

    :cond_7
    move-object v8, v4

    :goto_3
    if-nez v8, :cond_8

    goto :goto_4

    :cond_8
    move-object v14, v8

    goto :goto_5

    :cond_9
    :goto_4
    move-object v14, v2

    .line 792
    :goto_5
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImdb()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 793
    move-object v8, v2

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_a

    invoke-static {v2, v7, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "0.0"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    move-object v10, v2

    goto :goto_6

    :cond_a
    move-object v10, v4

    .line 795
    :goto_6
    new-instance v5, Lcom/gunes/tv/MovieInfo;

    .line 796
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getDescription()Ljava/lang/String;

    move-result-object v6

    .line 797
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getPoster()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_b

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImage()Ljava/lang/String;

    move-result-object v2

    :cond_b
    move-object v7, v2

    .line 798
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getCast()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_c

    move-object v15, v2

    check-cast v15, Ljava/lang/Iterable;

    const-string v2, ", "

    move-object/from16 v16, v2

    check-cast v16, Ljava/lang/CharSequence;

    const/16 v22, 0x3e

    const/16 v23, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v15 .. v23}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v8, v2

    goto :goto_7

    :cond_c
    move-object v8, v4

    .line 801
    :goto_7
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getTrailer()Ljava/lang/String;

    move-result-object v11

    .line 802
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getCover_image()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_d

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getImage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_d

    invoke-virtual {v0}, Lcom/gunes/tv/DizipalSeries;->getPoster()Ljava/lang/String;

    move-result-object v2

    :cond_d
    move-object v12, v2

    const/4 v9, 0x0

    .line 795
    invoke-direct/range {v5 .. v14}, Lcom/gunes/tv/MovieInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    return-object v5

    :catchall_0
    move-exception v0

    move-object v3, v0

    .line 788
    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 807
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "fetchDizipalMovieInfo hatas\u0131: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    const-string v3, "DizipalVod"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v4
.end method
