.class final Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityDizipalVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityDizipalVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityDizipalVod.kt\ncom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,813:1\n1869#2,2:814\n*S KotlinDebug\n*F\n+ 1 MainActivityDizipalVod.kt\ncom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2\n*L\n657#1:814,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalVod$2"
    f = "MainActivityDizipalVod.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x287,
        0x288,
        0x292
    }
    m = "invokeSuspend"
    n = {
        "cacheCommitted",
        "streamHandle",
        "cacheCommitted",
        "streamHandle",
        "existingIds",
        "seenStreamIds",
        "staleStreamIds",
        "$this$forEach$iv",
        "element$iv",
        "chunk",
        "cacheCommitted",
        "count",
        "$i$f$forEach",
        "$i$a$-forEach-MainActivityDizipalVodKt$fetchDizipalVod$2$1"
    }
    s = {
        "I$0",
        "L$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$8",
        "L$9",
        "I$0",
        "I$1",
        "I$2",
        "I$3"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $this_fetchDizipalVod:Lcom/gunes/tv/MainActivity;

.field I$0:I

.field I$1:I

.field I$2:I

.field I$3:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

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
            "Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$this_fetchDizipalVod:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$dao:Lcom/gunes/tv/VodDao;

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

    new-instance p1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$this_fetchDizipalVod:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$dao:Lcom/gunes/tv/VodDao;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 643
    iget v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->label:I

    const-string v3, "getApplicationContext(...)"

    const/4 v4, 0x3

    const/4 v5, 0x2

    const-string v6, "DizipalVod"

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v8, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$2:I

    iget v5, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$1:I

    iget v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$0:I

    iget-object v10, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$9:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$7:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$6:Ljava/lang/Object;

    check-cast v11, Lcom/gunes/tv/VodSource;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$5:Ljava/lang/Object;

    check-cast v12, Lcom/gunes/tv/VodDao;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$4:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Iterable;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$3:Ljava/lang/Object;

    check-cast v14, Ljava/util/Set;

    iget-object v15, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$2:Ljava/lang/Object;

    check-cast v15, Ljava/util/HashSet;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/util/Set;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/DizipalVodStreamHandle;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v18, v8

    move v8, v7

    const/4 v7, 0x3

    goto/16 :goto_5

    :catch_0
    move-exception v0

    move-object/from16 v17, v8

    move v8, v7

    move-object/from16 v7, v17

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$0:I

    iget-object v4, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/DizipalVodStreamHandle;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v5, p1

    const/4 v10, 0x1

    goto :goto_2

    :catch_1
    move-exception v0

    move v8, v2

    move-object v7, v4

    goto :goto_0

    :cond_2
    iget v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$0:I

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move v4, v2

    const/4 v10, 0x1

    move-object/from16 v2, p1

    goto :goto_1

    :catch_2
    move-exception v0

    move v8, v2

    :goto_0
    move/from16 v17, v9

    goto/16 :goto_c

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 647
    :try_start_3
    iget-object v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$this_fetchDizipalVod:Lcom/gunes/tv/MainActivity;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$source:Lcom/gunes/tv/VodSource;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput v9, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$0:I

    const/4 v10, 0x1

    iput v10, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->label:I

    invoke-static {v2, v4, v8}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$openDizipalVodStream(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_e

    if-ne v2, v0, :cond_4

    goto/16 :goto_4

    :cond_4
    move v4, v9

    :goto_1
    :try_start_4
    check-cast v2, Lcom/gunes/tv/DizipalVodStreamHandle;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_d

    if-nez v2, :cond_5

    :try_start_5
    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    return-object v0

    :catch_3
    move-exception v0

    move v8, v4

    goto :goto_0

    .line 648
    :cond_5
    :try_start_6
    iget-object v8, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v11}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v11

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$0:Ljava/lang/Object;

    iput v4, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$0:I

    iput v5, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->label:I

    invoke-interface {v8, v11, v12}, Lcom/gunes/tv/VodDao;->getAllStreamIdsForSource(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_c

    if-ne v5, v0, :cond_6

    goto/16 :goto_4

    :cond_6
    move/from16 v19, v4

    move-object v4, v2

    move/from16 v2, v19

    :goto_2
    :try_start_7
    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toMutableSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v5

    .line 649
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 651
    invoke-virtual {v4}, Lcom/gunes/tv/DizipalVodStreamHandle;->getStream()Ljava/io/InputStream;

    move-result-object v11

    check-cast v11, Ljava/io/Closeable;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$this_fetchDizipalVod:Lcom/gunes/tv/MainActivity;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$dao:Lcom/gunes/tv/VodDao;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_b

    :try_start_8
    move-object v15, v11

    check-cast v15, Ljava/io/InputStream;

    .line 652
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v8

    check-cast v10, Ljava/util/Set;

    invoke-static {v12, v15, v13, v14, v10}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$parseAndInsertStreaming(Landroid/content/Context;Ljava/io/InputStream;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Ljava/util/Set;)I

    move-result v10
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 651
    :try_start_9
    invoke-static {v11, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 655
    move-object v7, v8

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v5, v7}, Lkotlin/collections/SetsKt;->minus(Ljava/util/Set;Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v7

    .line 656
    move-object v11, v7

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_b

    if-nez v11, :cond_9

    .line 657
    :try_start_a
    move-object v11, v7

    check-cast v11, Ljava/lang/Iterable;

    const/16 v12, 0x1f4

    invoke-static {v11, v12}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$source:Lcom/gunes/tv/VodSource;

    .line 814
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    move-object v15, v7

    move-object v7, v4

    move-object v4, v5

    move v5, v10

    move-object v10, v14

    move-object v14, v15

    move-object v15, v13

    move-object v13, v11

    move-object v11, v15

    move-object v15, v8

    move v8, v2

    move v2, v9

    :goto_3
    :try_start_b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Ljava/util/List;

    move-object/from16 p1, v4

    .line 658
    invoke-virtual {v11}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v4

    iput-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$0:Ljava/lang/Object;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5

    move-object/from16 v18, v7

    :try_start_c
    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$1:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$2:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$4:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$5:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$6:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$7:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$8:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->L$9:Ljava/lang/Object;

    iput v8, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$0:I

    iput v5, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$1:I

    iput v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$2:I

    const/4 v7, 0x0

    iput v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->I$3:I

    const/4 v7, 0x3

    iput v7, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->label:I

    invoke-interface {v12, v4, v9, v1}, Lcom/gunes/tv/VodDao;->deleteItemsByStreamIds(ILjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4

    if-ne v4, v0, :cond_7

    :goto_4
    return-object v0

    :cond_7
    move-object/from16 v4, p1

    :goto_5
    move-object/from16 v7, v18

    const/4 v9, 0x0

    goto :goto_3

    :catch_4
    move-exception v0

    move-object/from16 v7, v18

    goto :goto_7

    :cond_8
    move-object/from16 v18, v7

    move v10, v5

    move v2, v8

    :goto_6
    move/from16 v17, v9

    goto :goto_8

    :catch_5
    move-exception v0

    move-object/from16 v18, v7

    :goto_7
    const/16 v17, 0x0

    goto/16 :goto_c

    :catch_6
    move-exception v0

    move v8, v2

    move-object v7, v4

    goto :goto_7

    :cond_9
    move-object v14, v7

    move-object v7, v4

    goto :goto_6

    .line 662
    :goto_8
    :try_start_d
    invoke-virtual {v7}, Lcom/gunes/tv/DizipalVodStreamHandle;->getOnSuccess()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_9

    .line 665
    :cond_a
    :try_start_e
    iget-object v0, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$this_fetchDizipalVod:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v2

    invoke-static {v0, v2}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$dizipalSeriesCacheDirectory(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_7

    goto :goto_9

    :catch_7
    move-exception v0

    .line 667
    :try_start_f
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Series cache temizlenirken hata: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    :goto_9
    iget-object v0, v1, Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalVod$2;->$this_fetchDizipalVod:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getDizipalEpisodeUrlCache$app_release()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 670
    invoke-interface {v14}, Ljava/util/Set;->size()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Streaming parse tamamlandi: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " oge eklendi, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " eski oge temizlendi, dizi onbellegi sifirlandi"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_8

    const/4 v8, 0x1

    goto :goto_d

    :catch_8
    move-exception v0

    const/4 v8, 0x1

    goto :goto_c

    :catch_9
    move-exception v0

    move v8, v2

    goto :goto_c

    :catchall_0
    move-exception v0

    move/from16 v17, v9

    move-object v3, v0

    .line 651
    :try_start_10
    throw v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_11
    invoke-static {v11, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_a

    :catch_a
    move-exception v0

    goto :goto_a

    :catch_b
    move-exception v0

    move/from16 v17, v9

    :goto_a
    move v8, v2

    move-object v7, v4

    goto :goto_c

    :catch_c
    move-exception v0

    move/from16 v17, v9

    move-object v7, v2

    goto :goto_b

    :catch_d
    move-exception v0

    move/from16 v17, v9

    :goto_b
    move v8, v4

    goto :goto_c

    :catch_e
    move-exception v0

    move/from16 v17, v9

    move/from16 v8, v17

    :goto_c
    if-nez v8, :cond_b

    if-eqz v7, :cond_b

    .line 674
    invoke-virtual {v7}, Lcom/gunes/tv/DizipalVodStreamHandle;->getOnFailure()Lkotlin/jvm/functions/Function0;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 676
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "fetchDizipalVod hatasi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v6, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move/from16 v8, v17

    .line 677
    :goto_d
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
