.class final Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EpgParser.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/EpgDataStore;->ensureXmltvLoaded(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nEpgParser.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EpgParser.kt\ncom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n*L\n1#1,841:1\n116#2,11:842\n*S KotlinDebug\n*F\n+ 1 EpgParser.kt\ncom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2\n*L\n427#1:842,11\n*E\n"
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
    c = "com.gunes.tv.EpgDataStore$ensureXmltvLoaded$2"
    f = "EpgParser.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x34f,
        0x1b2
    }
    m = "invokeSuspend"
    n = {
        "cleanUrl",
        "$this$withLock_u24default$iv",
        "now",
        "lastAt",
        "$i$f$withLock",
        "cleanUrl",
        "$this$withLock_u24default$iv",
        "parser",
        "now",
        "lastAt",
        "$i$f$withLock",
        "$i$a$-withLock$default-EpgDataStore$ensureXmltvLoaded$2$1",
        "recheckNow",
        "recheckLast"
    }
    s = {
        "L$0",
        "L$1",
        "J$0",
        "J$1",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "J$1",
        "I$0",
        "I$1",
        "J$2",
        "J$3"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $epgUrl:Ljava/lang/String;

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

.field I$0:I

.field I$1:I

.field J$0:J

.field J$1:J

.field J$2:J

.field J$3:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$epgUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$headers:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$context:Landroid/content/Context;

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

    new-instance p1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;

    iget-object v0, p0, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$epgUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$headers:Ljava/util/Map;

    iget-object v2, p0, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$context:Landroid/content/Context;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;-><init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 419
    iget v2, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->label:I

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v10, :cond_1

    if-ne v2, v7, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/EpgParser;

    iget-object v2, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$1:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/sync/Mutex;

    iget-object v3, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$0:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v4, p1

    move-object v5, v3

    move v3, v8

    goto/16 :goto_5

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v2, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->I$0:I

    iget-wide v11, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$1:J

    iget-wide v13, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$0:J

    iget-object v15, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$3:Ljava/lang/Object;

    check-cast v15, Landroid/content/Context;

    const-wide/32 v16, 0xdbba0

    iget-object v3, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    iget-object v4, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$1:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/sync/Mutex;

    iget-object v5, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$0:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v22, v3

    move v3, v2

    move-object v2, v4

    move-object/from16 v4, v22

    goto/16 :goto_1

    :cond_2
    const-wide/32 v16, 0xdbba0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 420
    iget-object v2, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$epgUrl:Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 421
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 422
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 423
    invoke-static {}, Lcom/gunes/tv/EpgDataStore;->access$getXmltvFetchedAtByUrl$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    move-wide v11, v3

    goto :goto_0

    :cond_4
    const-wide/16 v11, 0x0

    .line 424
    :goto_0
    invoke-static {}, Lcom/gunes/tv/EpgDataStore;->access$getLastXmltvResult$p()Lcom/gunes/tv/EpgParser$EpgResult;

    move-result-object v3

    if-eqz v3, :cond_5

    sub-long v3, v13, v11

    cmp-long v3, v3, v16

    if-gez v3, :cond_5

    .line 425
    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 427
    :cond_5
    invoke-static {}, Lcom/gunes/tv/EpgDataStore;->access$getXmltvFetchMutex$p()Lkotlinx/coroutines/sync/Mutex;

    move-result-object v3

    iget-object v4, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$headers:Ljava/util/Map;

    iget-object v15, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->$context:Landroid/content/Context;

    .line 847
    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$1:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$2:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$3:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$0:J

    iput-wide v11, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$1:J

    iput v8, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->I$0:I

    iput v10, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->label:I

    invoke-interface {v3, v9, v5}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_6

    goto :goto_4

    :cond_6
    move-object v5, v2

    move-object v2, v3

    move v3, v8

    .line 428
    :goto_1
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 429
    invoke-static {}, Lcom/gunes/tv/EpgDataStore;->access$getXmltvFetchedAtByUrl$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    if-eqz v6, :cond_7

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    move-wide/from16 v20, v11

    move-wide/from16 v10, v18

    goto :goto_2

    :cond_7
    move-wide/from16 v20, v11

    const-wide/16 v10, 0x0

    .line 430
    :goto_2
    invoke-static {}, Lcom/gunes/tv/EpgDataStore;->access$getLastXmltvResult$p()Lcom/gunes/tv/EpgParser$EpgResult;

    move-result-object v12

    if-eqz v12, :cond_8

    sub-long v18, v7, v10

    cmp-long v12, v18, v16

    if-gez v12, :cond_8

    :goto_3
    const/4 v8, 0x1

    goto :goto_7

    .line 433
    :cond_8
    new-instance v12, Lcom/gunes/tv/EpgParser;

    invoke-direct {v12}, Lcom/gunes/tv/EpgParser;-><init>()V

    .line 434
    iput-object v5, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$0:Ljava/lang/Object;

    iput-object v2, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$1:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$2:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->L$3:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$0:J

    move-wide/from16 v13, v20

    iput-wide v13, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$1:J

    iput v3, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->I$0:I

    const/4 v3, 0x0

    iput v3, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->I$1:I

    iput-wide v7, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$2:J

    iput-wide v10, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->J$3:J

    const/4 v7, 0x2

    iput v7, v1, Lcom/gunes/tv/EpgDataStore$ensureXmltvLoaded$2;->label:I

    invoke-virtual {v12, v5, v4, v15, v1}, Lcom/gunes/tv/EpgParser;->fetchXmlText(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_9

    :goto_4
    return-object v0

    :cond_9
    move-object v0, v12

    .line 419
    :goto_5
    check-cast v4, Ljava/lang/String;

    .line 435
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_b

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_6

    .line 436
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v0, v4, v7, v8}, Lcom/gunes/tv/EpgParser;->parseNowNext(Ljava/lang/String;J)Lcom/gunes/tv/EpgParser$EpgResult;

    move-result-object v0

    .line 437
    invoke-static {}, Lcom/gunes/tv/EpgDataStore;->access$getXmltvFetchedAtByUrl$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    sget-object v3, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {v3, v0}, Lcom/gunes/tv/EpgDataStore;->putXmltvResult(Lcom/gunes/tv/EpgParser$EpgResult;)V

    goto :goto_3

    :cond_b
    :goto_6
    move v8, v3

    .line 439
    :goto_7
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 851
    invoke-interface {v2, v9}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v0

    :goto_8
    invoke-interface {v2, v9}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
.end method
