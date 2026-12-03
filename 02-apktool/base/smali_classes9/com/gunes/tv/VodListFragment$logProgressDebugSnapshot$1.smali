.class final Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodListFragment;->logProgressDebugSnapshot(Ljava/lang/String;Ljava/util/Map;)V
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
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1566:1\n774#2:1567\n865#2,2:1568\n1563#2:1570\n1634#2,3:1571\n295#2,2:1574\n774#2:1576\n865#2,2:1577\n1869#2,2:1579\n*S KotlinDebug\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1\n*L\n1160#1:1567\n1160#1:1568,2\n1162#1:1570\n1162#1:1571,3\n1174#1:1574,2\n1184#1:1576\n1184#1:1577,2\n1212#1:1579,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.VodListFragment$logProgressDebugSnapshot$1"
    f = "VodListFragment.kt"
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
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x488,
        0x489,
        0x491,
        0x492
    }
    m = "invokeSuspend"
    n = {
        "dao",
        "dao",
        "allItems",
        "dao",
        "allItems",
        "states",
        "itemStreamIds",
        "matches",
        "state",
        "progress",
        "dao",
        "allItems",
        "states",
        "itemStreamIds",
        "matches",
        "state",
        "sourceItem",
        "progress"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$6",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$6",
        "L$7",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $categoryCount:I

.field final synthetic $currentCategory:Ljava/lang/String;

.field final synthetic $currentMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentSourceId:I

.field final synthetic $currentType:Ljava/lang/String;

.field final synthetic $gridCount:I

.field final synthetic $reason:Ljava/lang/String;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodListFragment;


# direct methods
.method public static synthetic $r8$lambda$T8KJ63kCAJH8UZiOQHZhcuAhPx4(Lcom/gunes/tv/VodListSummary;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->invokeSuspend$lambda$4(Lcom/gunes/tv/VodListSummary;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/VodListFragment;ILjava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;IILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodListFragment;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->this$0:Lcom/gunes/tv/VodListFragment;

    iput p2, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentSourceId:I

    iput-object p3, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentType:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentMap:Ljava/util/Map;

    iput-object p5, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$reason:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentCategory:Ljava/lang/String;

    iput p7, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$categoryCount:I

    iput p8, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$gridCount:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$4(Lcom/gunes/tv/VodListSummary;)Ljava/lang/CharSequence;
    .locals 2

    .line 1185
    invoke-virtual {p0}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->this$0:Lcom/gunes/tv/VodListFragment;

    iget v2, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentSourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentType:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentMap:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$reason:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentCategory:Ljava/lang/String;

    iget v7, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$categoryCount:I

    iget v8, p0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$gridCount:I

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;-><init>(Lcom/gunes/tv/VodListFragment;ILjava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;IILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1158
    iget v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->label:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->I$0:I

    iget-object v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$7:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/VodItem;

    iget-object v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$6:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/PlaybackState;

    iget-object v8, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$5:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    iget-object v9, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    check-cast v13, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v10

    move-object v10, v8

    move-object v8, v9

    move-object v9, v15

    move v15, v3

    move-object/from16 v3, p1

    goto/16 :goto_7

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->I$0:I

    iget-object v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$6:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/PlaybackState;

    iget-object v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$5:Ljava/lang/Object;

    check-cast v6, Ljava/util/Iterator;

    iget-object v8, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$3:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$2:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v6

    move-object v6, v5

    goto/16 :goto_5

    :cond_2
    iget-object v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v5

    move-object/from16 v5, p1

    goto/16 :goto_2

    :cond_3
    iget-object v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/VodDao;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v6, p1

    goto :goto_0

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1159
    iget-object v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodListFragment;->access$getVodDao(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    if-nez v2, :cond_5

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1160
    :cond_5
    iget v8, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentSourceId:I

    invoke-interface {v2, v8}, Lcom/gunes/tv/VodDao;->getItemsForSource(I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    move-object v9, v0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    iput v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->label:I

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_6

    goto/16 :goto_6

    .line 1158
    :cond_6
    :goto_0
    check-cast v6, Ljava/lang/Iterable;

    iget-object v8, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentType:Ljava/lang/String;

    .line 1567
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .line 1568
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/gunes/tv/VodListSummary;

    .line 1160
    invoke-virtual {v11}, Lcom/gunes/tv/VodListSummary;->getType()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 1568
    invoke-interface {v9, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1569
    :cond_8
    move-object v6, v9

    check-cast v6, Ljava/util/List;

    .line 1161
    move-object v8, v0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$1:Ljava/lang/Object;

    iput v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->label:I

    const/16 v5, 0x28

    invoke-interface {v2, v5, v8}, Lcom/gunes/tv/VodDao;->getRecentValidPlaybackStates(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_9

    goto/16 :goto_6

    :cond_9
    move-object/from16 v20, v6

    move-object v6, v2

    move-object/from16 v2, v20

    .line 1158
    :goto_2
    check-cast v5, Ljava/util/List;

    .line 1162
    move-object v8, v2

    check-cast v8, Ljava/lang/Iterable;

    .line 1570
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v8, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .line 1571
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1572
    check-cast v10, Lcom/gunes/tv/VodListSummary;

    .line 1162
    invoke-virtual {v10}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v10

    .line 1572
    invoke-interface {v9, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1573
    :cond_a
    check-cast v9, Ljava/util/List;

    .line 1163
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 1165
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_b
    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_16

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gunes/tv/PlaybackState;

    .line 1166
    invoke-virtual {v11}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v12

    invoke-virtual {v11}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v14

    const/16 v18, 0x4

    const/16 v19, 0x0

    const-wide/16 v16, 0x0

    invoke-static/range {v12 .. v19}, Lcom/gunes/tv/VodProgressLookupKt;->computeVisiblePlaybackProgress$default(JJJILjava/lang/Object;)Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_b

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 1169
    iget v13, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentSourceId:I

    invoke-virtual {v11}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v14

    move-object v15, v0

    check-cast v15, Lkotlin/coroutines/Continuation;

    iput-object v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$2:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$3:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$4:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$5:Ljava/lang/Object;

    iput-object v11, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$6:Ljava/lang/Object;

    iput-object v7, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$7:Ljava/lang/Object;

    iput v12, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->I$0:I

    iput v4, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->label:I

    invoke-static {v6, v13, v14, v15}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolveVodItemForSourceStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_c

    goto :goto_6

    :cond_c
    move v13, v12

    move-object v12, v2

    move v2, v13

    move-object v13, v9

    move-object v9, v8

    move-object v8, v10

    move-object v10, v13

    move-object v13, v6

    move-object v6, v11

    move-object v11, v5

    .line 1158
    :goto_5
    move-object v5, v3

    check-cast v5, Lcom/gunes/tv/VodItem;

    .line 1170
    invoke-virtual {v6}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v3

    move-object v14, v0

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v13, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$0:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$1:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$2:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$3:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$4:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$5:Ljava/lang/Object;

    iput-object v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$6:Ljava/lang/Object;

    iput-object v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->L$7:Ljava/lang/Object;

    iput v2, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->I$0:I

    const/4 v15, 0x4

    iput v15, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->label:I

    invoke-static {v13, v3, v14}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolveVodItemForPlaybackStream(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_d

    :goto_6
    return-object v1

    :cond_d
    move-object/from16 v20, v10

    move-object v10, v8

    move-object v8, v9

    move-object/from16 v9, v20

    .line 1158
    :goto_7
    check-cast v3, Lcom/gunes/tv/VodItem;

    .line 1172
    const-string/jumbo v14, "state="

    if-eqz v5, :cond_11

    invoke-virtual {v5}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentType:Ljava/lang/String;

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 1173
    invoke-virtual {v5}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v9, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 1174
    move-object v4, v9

    check-cast v4, Ljava/lang/Iterable;

    .line 1574
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v15, v7

    check-cast v15, Ljava/lang/String;

    move-object/from16 v19, v1

    .line 1174
    invoke-virtual {v5}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1}, Lcom/gunes/tv/VodStreamIdsKt;->isSameVodStreamFamily(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_9

    :cond_e
    move-object/from16 v1, v19

    const/4 v15, 0x4

    goto :goto_8

    :cond_f
    move-object/from16 v19, v1

    const/4 v7, 0x0

    :goto_9
    check-cast v7, Ljava/lang/String;

    .line 1175
    iget-object v1, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentMap:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 1176
    move-object v4, v8

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v6}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v5

    if-nez v7, :cond_10

    const-string v7, "-"

    :cond_10
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " -> source="

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " progress="

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " map="

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " exact="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " family="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_11
    move-object/from16 v19, v1

    .line 1178
    move-object v1, v8

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v6}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v2

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Lcom/gunes/tv/VodItem;->getSourceId()I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_a

    :cond_12
    const/4 v4, 0x0

    :goto_a
    if-eqz v3, :cond_13

    invoke-virtual {v3}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v5

    goto :goto_b

    :cond_13
    const/4 v5, 0x0

    :goto_b
    if-eqz v3, :cond_14

    invoke-virtual {v3}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v3

    goto :goto_c

    :cond_14
    const/4 v3, 0x0

    :goto_c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> sourceMiss fallback="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1181
    :goto_d
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xc

    if-lt v1, v2, :cond_15

    move-object v2, v12

    goto :goto_e

    :cond_15
    move-object v5, v11

    move-object v2, v12

    move-object v6, v13

    move-object/from16 v1, v19

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v7, 0x0

    goto/16 :goto_4

    .line 1184
    :cond_16
    :goto_e
    move-object v1, v2

    check-cast v1, Ljava/lang/Iterable;

    iget-object v3, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentMap:Ljava/util/Map;

    .line 1576
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 1577
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_17
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_18

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/VodListSummary;

    .line 1184
    invoke-virtual {v6}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_17

    .line 1577
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 1578
    :cond_18
    check-cast v4, Ljava/util/List;

    .line 1185
    move-object v1, v4

    check-cast v1, Ljava/lang/Iterable;

    const/16 v3, 0x8

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Ljava/lang/Iterable;

    new-instance v15, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1$$ExternalSyntheticLambda0;

    invoke-direct {v15}, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1$$ExternalSyntheticLambda0;-><init>()V

    const/16 v16, 0x1f

    const/16 v17, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1186
    iget-object v3, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$reason:Ljava/lang/String;

    iget v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentSourceId:I

    iget-object v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentType:Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentCategory:Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentMap:Ljava/util/Map;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 1187
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x7c

    .line 1188
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1189
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1190
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1191
    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1192
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1193
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1194
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1195
    invoke-interface {v9}, Ljava/util/Map;->size()I

    move-result v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1196
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1197
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1198
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1199
    move-object v11, v8

    check-cast v11, Ljava/lang/Iterable;

    const-string v3, "#"

    move-object v12, v3

    check-cast v12, Ljava/lang/CharSequence;

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1186
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1202
    iget-object v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v5}, Lcom/gunes/tv/VodListFragment;->access$getLastProgressDebugSignature$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1203
    :cond_19
    iget-object v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v5, v3}, Lcom/gunes/tv/VodListFragment;->access$setLastProgressDebugSignature$p(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    .line 1207
    iget-object v3, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$reason:Ljava/lang/String;

    iget v5, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentSourceId:I

    iget-object v6, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentType:Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentCategory:Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v8, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$currentMap:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v8

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget v9, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$categoryCount:I

    iget v10, v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;->$gridCount:I

    new-instance v12, Ljava/lang/StringBuilder;

    const-string/jumbo v13, "snapshot reason="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " sourceId="

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " type="

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " category="

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " items="

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mapSize="

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " itemsWithProgress="

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " categoryCount="

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " gridCount="

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1205
    const-string v3, "VodProgressDebug"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1209
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1a

    .line 1210
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "itemsWithProgressSample="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1579
    :cond_1a
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1212
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    .line 1213
    :cond_1b
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
