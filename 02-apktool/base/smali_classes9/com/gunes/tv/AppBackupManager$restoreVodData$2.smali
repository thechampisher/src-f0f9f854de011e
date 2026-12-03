.class final Lcom/gunes/tv/AppBackupManager$restoreVodData$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppBackupManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AppBackupManager;->restoreVodData(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/RestoreMode;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppBackupManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppBackupManager.kt\ncom/gunes/tv/AppBackupManager$restoreVodData$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1372:1\n1869#2:1373\n295#2,2:1374\n1870#2:1376\n1563#2:1377\n1634#2,3:1378\n*S KotlinDebug\n*F\n+ 1 AppBackupManager.kt\ncom/gunes/tv/AppBackupManager$restoreVodData$2\n*L\n1129#1:1373\n1130#1:1374,2\n1129#1:1376\n1143#1:1377\n1143#1:1378,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        ""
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
    c = "com.gunes.tv.AppBackupManager$restoreVodData$2"
    f = "AppBackupManager.kt"
    i = {
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x9,
        0x9,
        0x9,
        0xa,
        0xa
    }
    l = {
        0x45c,
        0x45d,
        0x45e,
        0x45f,
        0x461,
        0x462,
        0x463,
        0x466,
        0x46f,
        0x47b,
        0x47f
    }
    m = "invokeSuspend"
    n = {
        "existingSources",
        "idMapping",
        "$this$forEach$iv",
        "element$iv",
        "backupSource",
        "existing",
        "$i$f$forEach",
        "$i$a$-forEach-AppBackupManager$restoreVodData$2$1",
        "existingSources",
        "idMapping",
        "remappedWatchlist",
        "existingSources",
        "idMapping"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$5",
        "L$6",
        "L$7",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $playbackStates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/PlaybackState;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $restoreMode:Lcom/gunes/tv/RestoreMode;

.field final synthetic $vodSources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSource;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $watchlistItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/WatchlistItem;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AppBackupManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/RestoreMode;Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/RestoreMode;",
            "Lcom/gunes/tv/AppBackupManager;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSource;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/WatchlistItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/PlaybackState;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AppBackupManager$restoreVodData$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    iput-object p2, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iput-object p3, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$vodSources:Ljava/util/List;

    iput-object p4, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$watchlistItems:Ljava/util/List;

    iput-object p5, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$playbackStates:Ljava/util/List;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;

    iget-object v1, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    iget-object v2, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v3, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$vodSources:Ljava/util/List;

    iget-object v4, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$watchlistItems:Ljava/util/List;

    iget-object v5, p0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$playbackStates:Ljava/util/List;

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;-><init>(Lcom/gunes/tv/RestoreMode;Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1114
    iget v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    iget-object v1, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    iget-object v1, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    goto :goto_0

    :pswitch_1
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$0:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_d

    :pswitch_2
    iget v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->I$0:I

    iget-object v6, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$7:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodSource;

    iget-object v6, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$6:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodSource;

    iget-object v7, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    iget-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$3:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/AppBackupManager;

    iget-object v9, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Iterable;

    iget-object v10, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/util/Map;

    iget-object v11, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$0:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    move-object v5, v11

    const/4 v11, 0x0

    goto/16 :goto_a

    :pswitch_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_7

    :goto_0
    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_f

    :pswitch_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_6
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_7
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_4

    :pswitch_8
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :pswitch_9
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_a
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_b
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1115
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    sget-object v6, Lcom/gunes/tv/RestoreMode;->OVERWRITE:Lcom/gunes/tv/RestoreMode;

    if-ne v2, v6, :cond_6

    .line 1116
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v4, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v3}, Lcom/gunes/tv/VodDao;->clearAllVodItems(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_0

    goto/16 :goto_e

    .line 1117
    :cond_0
    :goto_1
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x2

    iput v4, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v3}, Lcom/gunes/tv/VodDao;->clearAllWatchlistItems(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_1

    goto/16 :goto_e

    .line 1118
    :cond_1
    :goto_2
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x3

    iput v4, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v3}, Lcom/gunes/tv/VodDao;->clearAllPlaybackStates(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    goto/16 :goto_e

    .line 1119
    :cond_2
    :goto_3
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x4

    iput v4, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v3}, Lcom/gunes/tv/VodDao;->clearAllVodSources(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3

    goto/16 :goto_e

    .line 1121
    :cond_3
    :goto_4
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$vodSources:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$vodSources:Ljava/util/List;

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x5

    iput v5, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v3, v4}, Lcom/gunes/tv/VodDao;->insertVodSources(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    goto/16 :goto_e

    .line 1122
    :cond_4
    :goto_5
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$watchlistItems:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$watchlistItems:Ljava/util/List;

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x6

    iput v5, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v3, v4}, Lcom/gunes/tv/VodDao;->insertWatchlistItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    goto/16 :goto_e

    .line 1123
    :cond_5
    :goto_6
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$playbackStates:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$playbackStates:Ljava/util/List;

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x7

    iput v5, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v3, v4}, Lcom/gunes/tv/VodDao;->insertPlaybackStates(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_11

    goto/16 :goto_e

    .line 1126
    :cond_6
    iget-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v2

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/16 v7, 0x8

    iput v7, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v2, v6}, Lcom/gunes/tv/VodDao;->getAllSourcesList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_7

    goto/16 :goto_e

    .line 1114
    :cond_7
    :goto_7
    check-cast v2, Ljava/util/List;

    .line 1127
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v6, Ljava/util/Map;

    .line 1129
    iget-object v7, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$vodSources:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    iget-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    .line 1373
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-object v10, v7

    move-object v7, v2

    move-object v2, v6

    const/4 v6, 0x0

    :goto_8
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lcom/gunes/tv/VodSource;

    .line 1130
    move-object v13, v7

    check-cast v13, Ljava/lang/Iterable;

    .line 1374
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_9

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcom/gunes/tv/VodSource;

    .line 1131
    invoke-virtual {v15}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1132
    invoke-virtual {v15}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_9

    :cond_9
    const/4 v14, 0x0

    .line 1130
    :goto_9
    move-object v3, v14

    check-cast v3, Lcom/gunes/tv/VodSource;

    if-nez v3, :cond_b

    .line 1135
    invoke-static {v8}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v5

    const/16 v25, 0xffe

    const/16 v26, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v12 .. v26}, Lcom/gunes/tv/VodSource;->copy$default(Lcom/gunes/tv/VodSource;ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/VodSource;

    move-result-object v13

    iput-object v7, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$1:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$2:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$3:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$4:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$5:Ljava/lang/Object;

    iput-object v12, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$6:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$7:Ljava/lang/Object;

    iput v6, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->I$0:I

    const/4 v11, 0x0

    iput v11, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->I$1:I

    const/16 v3, 0x9

    iput v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v5, v13, v0}, Lcom/gunes/tv/VodDao;->insertVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_a

    goto/16 :goto_e

    :cond_a
    move-object v5, v7

    move-object v7, v9

    move-object v9, v10

    move-object v10, v2

    move v2, v6

    move-object v6, v12

    :goto_a
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    long-to-int v3, v12

    .line 1136
    invoke-virtual {v6}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v6

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v10, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v6, v2

    move-object v2, v10

    move-object v10, v9

    move-object v9, v7

    move-object v7, v5

    goto/16 :goto_8

    :cond_b
    const/4 v11, 0x0

    .line 1138
    invoke-virtual {v12}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v3

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_8

    .line 1142
    :cond_c
    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$watchlistItems:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_10

    .line 1143
    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$watchlistItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .line 1377
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1378
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1379
    move-object v8, v6

    check-cast v8, Lcom/gunes/tv/WatchlistItem;

    .line 1144
    invoke-virtual {v8}, Lcom/gunes/tv/WatchlistItem;->getSourceId()I

    move-result v6

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_d

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_c

    :cond_d
    invoke-virtual {v8}, Lcom/gunes/tv/WatchlistItem;->getSourceId()I

    move-result v6

    :goto_c
    move v10, v6

    const/16 v17, 0x7c

    const/16 v18, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    .line 1145
    invoke-static/range {v8 .. v18}, Lcom/gunes/tv/WatchlistItem;->copy$default(Lcom/gunes/tv/WatchlistItem;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILjava/lang/Object;)Lcom/gunes/tv/WatchlistItem;

    move-result-object v6

    .line 1379
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 1380
    :cond_e
    check-cast v4, Ljava/util/List;

    .line 1147
    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v3}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v3

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$2:Ljava/lang/Object;

    const/4 v8, 0x0

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$3:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$4:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$5:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$6:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$7:Ljava/lang/Object;

    iput v5, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v3, v4, v6}, Lcom/gunes/tv/VodDao;->insertWatchlistItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_f

    goto :goto_e

    :cond_f
    move-object v3, v7

    :goto_d
    move-object v7, v3

    .line 1150
    :cond_10
    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$playbackStates:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_11

    .line 1151
    iget-object v3, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v3}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v3

    iget-object v4, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->$playbackStates:Ljava/util/List;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$1:Ljava/lang/Object;

    const/4 v8, 0x0

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$2:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$3:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$4:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$5:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$6:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->L$7:Ljava/lang/Object;

    const/16 v2, 0xb

    iput v2, v0, Lcom/gunes/tv/AppBackupManager$restoreVodData$2;->label:I

    invoke-interface {v3, v4, v5}, Lcom/gunes/tv/VodDao;->insertPlaybackStates(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_11

    :goto_e
    return-object v1

    .line 1154
    :cond_11
    :goto_f
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
