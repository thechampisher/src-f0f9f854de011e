.class final Lcom/gunes/tv/AppBackupManager$exportToUri$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppBackupManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AppBackupManager;->exportToUri(Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/BackupExportResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppBackupManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppBackupManager.kt\ncom/gunes/tv/AppBackupManager$exportToUri$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1372:1\n1#2:1373\n1563#3:1374\n1634#3,3:1375\n1563#3:1378\n1634#3,3:1379\n1869#3,2:1382\n*S KotlinDebug\n*F\n+ 1 AppBackupManager.kt\ncom/gunes/tv/AppBackupManager$exportToUri$2\n*L\n280#1:1374\n280#1:1375,3\n296#1:1378\n296#1:1379,3\n321#1:1382,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/BackupExportResult;",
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
    c = "com.gunes.tv.AppBackupManager$exportToUri$2"
    f = "AppBackupManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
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
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4
    }
    l = {
        0x103,
        0x104,
        0x105,
        0x10a,
        0x10b
    }
    m = "invokeSuspend"
    n = {
        "tempDir",
        "allPreferences",
        "preferences",
        "includeVodData",
        "tempDir",
        "allPreferences",
        "preferences",
        "vodSources",
        "includeVodData",
        "tempDir",
        "allPreferences",
        "preferences",
        "vodSources",
        "watchlistItems",
        "includeVodData",
        "tempDir",
        "allPreferences",
        "preferences",
        "vodSources",
        "watchlistItems",
        "playbackStates",
        "userChannelListDb",
        "userChannelListDao",
        "includeVodData",
        "includeLiveSources",
        "tempDir",
        "allPreferences",
        "preferences",
        "vodSources",
        "watchlistItems",
        "playbackStates",
        "userChannelListDb",
        "userChannelListDao",
        "userLists",
        "includeVodData",
        "includeLiveSources"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "Z$0",
        "Z$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "Z$0",
        "Z$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $password:Ljava/lang/String;

.field final synthetic $sections:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/gunes/tv/BackupSection;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $uri:Landroid/net/Uri;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field Z$0:Z

.field Z$1:Z

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AppBackupManager;


# direct methods
.method constructor <init>(Ljava/util/Set;Lcom/gunes/tv/AppBackupManager;Ljava/lang/String;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Lcom/gunes/tv/AppBackupManager;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AppBackupManager$exportToUri$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    iput-object p2, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iput-object p3, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$password:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$uri:Landroid/net/Uri;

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

    new-instance v0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;

    iget-object v1, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    iget-object v2, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v3, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$password:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$uri:Landroid/net/Uri;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/AppBackupManager$exportToUri$2;-><init>(Ljava/util/Set;Lcom/gunes/tv/AppBackupManager;Ljava/lang/String;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/BackupExportResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v1, p0

    const-string/jumbo v0, "toJson(...)"

    const-string v2, "getBytes(...)"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 250
    iget v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->label:I

    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v4, :cond_5

    if-eq v4, v9, :cond_4

    if-eq v4, v8, :cond_3

    if-eq v4, v7, :cond_2

    if-eq v4, v6, :cond_1

    if-ne v4, v5, :cond_0

    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$8:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$7:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/UserChannelListDao;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$6:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/UserChannelListDatabase;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    check-cast v11, Ljava/io/File;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v13, v5

    move-object/from16 v5, p1

    goto/16 :goto_d

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$1:Z

    iget-boolean v6, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$7:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/UserChannelListDao;

    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$6:Ljava/lang/Object;

    check-cast v11, Lcom/gunes/tv/UserChannelListDatabase;

    iget-object v12, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$5:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$4:Ljava/lang/Object;

    check-cast v13, Ljava/util/List;

    iget-object v14, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    check-cast v14, Ljava/util/List;

    iget-object v15, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    check-cast v15, Ljava/util/List;

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    check-cast v8, Ljava/io/File;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v9, v11

    move-object v11, v8

    move-object v8, v9

    move-object v9, v7

    move v7, v6

    move-object/from16 v6, p1

    goto/16 :goto_9

    :catchall_0
    move-exception v0

    move-object v11, v8

    goto/16 :goto_16

    :cond_2
    iget-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    check-cast v12, Ljava/io/File;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v13, v11

    move-object v11, v8

    move-object v8, v7

    move-object/from16 v7, p1

    goto/16 :goto_6

    :cond_3
    iget-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    check-cast v12, Ljava/io/File;

    :try_start_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v13, v12

    move-object v12, v11

    move-object v11, v13

    move-object/from16 v13, p1

    goto/16 :goto_3

    :catchall_1
    move-exception v0

    move-object v11, v12

    goto/16 :goto_16

    :cond_4
    iget-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    check-cast v11, Ljava/io/File;

    :try_start_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object/from16 v12, p1

    goto :goto_0

    :catchall_2
    move-exception v0

    goto/16 :goto_16

    :cond_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 251
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_17

    .line 253
    new-instance v11, Ljava/io/File;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v4}, Lcom/gunes/tv/AppBackupManager;->access$getAppContext$p(Lcom/gunes/tv/AppBackupManager;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "backup_export_"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v11, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    .line 255
    :try_start_5
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v4, v10, v9, v10}, Lcom/gunes/tv/AppBackupManager;->cleanupOldRestoredFiles$default(Lcom/gunes/tv/AppBackupManager;Ljava/io/File;ILjava/lang/Object;)V

    .line 256
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v4}, Lcom/gunes/tv/AppBackupManager;->access$collectSharedPreferenceBackups(Lcom/gunes/tv/AppBackupManager;)Ljava/util/List;

    move-result-object v8

    .line 257
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    invoke-static {v4, v8, v5}, Lcom/gunes/tv/AppBackupManager;->access$filterPreferencesForSections(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    move-result-object v5

    .line 258
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    sget-object v12, Lcom/gunes/tv/BackupSection;->VOD_DATA:Lcom/gunes/tv/BackupSection;

    invoke-interface {v4, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 259
    iget-object v12, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v12}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v12

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    iput-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iput v9, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->label:I

    invoke-interface {v12, v13}, Lcom/gunes/tv/VodDao;->getAllSourcesList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v3, :cond_6

    goto/16 :goto_c

    :cond_6
    :goto_0
    check-cast v12, Ljava/util/List;

    :goto_1
    move-object/from16 v30, v8

    move-object v8, v5

    move-object v5, v12

    move-object/from16 v12, v30

    goto :goto_2

    :cond_7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v12

    goto :goto_1

    :goto_2
    if-eqz v4, :cond_9

    .line 260
    iget-object v13, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v13}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v13

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    iput-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    const/4 v15, 0x2

    iput v15, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->label:I

    invoke-interface {v13, v14}, Lcom/gunes/tv/VodDao;->getAllWatchlistItems(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v3, :cond_8

    goto/16 :goto_c

    :cond_8
    :goto_3
    check-cast v13, Ljava/util/List;

    :goto_4
    move-object/from16 v30, v8

    move-object v8, v5

    move-object v5, v13

    move-object v13, v12

    move-object v12, v11

    move-object/from16 v11, v30

    goto :goto_5

    :cond_9
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v13
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_4

    :goto_5
    if-eqz v4, :cond_b

    .line 261
    :try_start_6
    iget-object v14, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v14}, Lcom/gunes/tv/AppBackupManager;->access$getDao(Lcom/gunes/tv/AppBackupManager;)Lcom/gunes/tv/VodDao;

    move-result-object v14

    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    iput-object v12, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$4:Ljava/lang/Object;

    iput-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iput v7, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->label:I

    invoke-interface {v14, v15}, Lcom/gunes/tv/VodDao;->getAllPlaybackStates(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v3, :cond_a

    goto/16 :goto_c

    :cond_a
    :goto_6
    check-cast v7, Ljava/util/List;

    :goto_7
    move-object v14, v13

    move-object v13, v5

    move-object v5, v14

    move-object v14, v8

    move-object v15, v11

    move-object v11, v12

    move-object v12, v7

    goto :goto_8

    :cond_b
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_7

    .line 263
    :goto_8
    :try_start_7
    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    sget-object v8, Lcom/gunes/tv/BackupSection;->LIVE_TV_SOURCES:Lcom/gunes/tv/BackupSection;

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    .line 264
    sget-object v8, Lcom/gunes/tv/UserChannelListDatabase;->Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

    iget-object v9, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v9}, Lcom/gunes/tv/AppBackupManager;->access$getAppContext$p(Lcom/gunes/tv/AppBackupManager;)Landroid/content/Context;

    move-result-object v9

    const-string v10, "access$getAppContext$p(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Lcom/gunes/tv/UserChannelListDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/UserChannelListDatabase;

    move-result-object v8

    .line 265
    invoke-virtual {v8}, Lcom/gunes/tv/UserChannelListDatabase;->userChannelListDao()Lcom/gunes/tv/UserChannelListDao;

    move-result-object v9

    if-eqz v7, :cond_d

    .line 266
    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$4:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$5:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$6:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$7:Ljava/lang/Object;

    iput-boolean v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iput-boolean v7, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$1:Z

    const/4 v6, 0x4

    iput v6, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->label:I

    invoke-interface {v9, v10}, Lcom/gunes/tv/UserChannelListDao;->getAllLists(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_c

    goto :goto_c

    :cond_c
    move/from16 v30, v7

    move v7, v4

    move/from16 v4, v30

    :goto_9
    check-cast v6, Ljava/util/List;

    move-object v10, v9

    move-object v9, v8

    move v8, v4

    :goto_a
    move-object v4, v12

    goto :goto_b

    :cond_d
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    move-object v10, v9

    move-object v9, v8

    move v8, v7

    move v7, v4

    goto :goto_a

    :goto_b
    if-eqz v8, :cond_f

    .line 267
    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v11, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$0:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$1:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$2:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$3:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$4:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$5:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$6:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$7:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->L$8:Ljava/lang/Object;

    iput-boolean v7, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$0:Z

    iput-boolean v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->Z$1:Z

    const/4 v5, 0x5

    iput v5, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->label:I

    invoke-interface {v10, v12}, Lcom/gunes/tv/UserChannelListDao;->getAllItems(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v3, :cond_e

    :goto_c
    return-object v3

    :cond_e
    move-object v3, v6

    move-object v6, v14

    move-object v7, v15

    :goto_d
    check-cast v5, Ljava/util/List;

    move-object/from16 v26, v3

    move-object v14, v6

    move-object v15, v7

    :goto_e
    move-object/from16 v25, v4

    move-object/from16 v27, v5

    move-object/from16 v24, v13

    goto :goto_f

    :cond_f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    move-object/from16 v26, v6

    goto :goto_e

    .line 269
    :goto_f
    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    invoke-static {v3, v15, v14, v4, v11}, Lcom/gunes/tv/AppBackupManager;->access$prepareFilesForExport(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Ljava/io/File;)Lcom/gunes/tv/PreparedFilesResult;

    move-result-object v3

    .line 271
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$password:Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_11

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_10

    goto :goto_10

    :cond_10
    const/4 v9, 0x0

    goto :goto_11

    :cond_11
    :goto_10
    const/4 v9, 0x1

    :goto_11
    xor-int/lit8 v21, v9, 0x1

    .line 273
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v4}, Lcom/gunes/tv/AppBackupManager;->access$getGson$p(Lcom/gunes/tv/AppBackupManager;)Lcom/google/gson/Gson;

    move-result-object v4

    invoke-virtual {v4, v15}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v6}, Lcom/gunes/tv/AppBackupManager;->access$getGson$p(Lcom/gunes/tv/AppBackupManager;)Lcom/google/gson/Gson;

    move-result-object v6

    invoke-virtual {v6, v14}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 274
    sget-object v6, Lcom/gunes/tv/BackupCrypto;->INSTANCE:Lcom/gunes/tv/BackupCrypto;

    sget-object v7, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Lcom/gunes/tv/BackupCrypto;->sha256([B)Ljava/lang/String;

    move-result-object v29

    .line 278
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 279
    const-string v20, "5.4"

    .line 280
    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$sections:Ljava/util/Set;

    check-cast v4, Ljava/lang/Iterable;

    .line 1374
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 1375
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1376
    check-cast v8, Lcom/gunes/tv/BackupSection;

    .line 280
    invoke-virtual {v8}, Lcom/gunes/tv/BackupSection;->name()Ljava/lang/String;

    move-result-object v8

    .line 1376
    invoke-interface {v6, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1377
    :cond_12
    check-cast v6, Ljava/util/List;

    .line 1374
    check-cast v6, Ljava/lang/Iterable;

    .line 280
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    .line 276
    new-instance v16, Lcom/gunes/tv/BackupMetadata;

    const/16 v17, 0x3

    move/from16 v22, v21

    move-object/from16 v23, v29

    move-object/from16 v21, v4

    invoke-direct/range {v16 .. v23}, Lcom/gunes/tv/BackupMetadata;-><init>(IJLjava/lang/String;Ljava/util/List;ZLjava/lang/String;)V

    move-object/from16 v4, v16

    move/from16 v6, v22

    .line 287
    invoke-virtual {v4}, Lcom/gunes/tv/BackupMetadata;->getCreatedAtEpochMs()J

    move-result-wide v18

    .line 288
    invoke-virtual {v4}, Lcom/gunes/tv/BackupMetadata;->getAppVersionName()Ljava/lang/String;

    move-result-object v20

    .line 289
    invoke-virtual {v4}, Lcom/gunes/tv/BackupMetadata;->getIncludedSections()Ljava/util/List;

    move-result-object v21

    .line 296
    invoke-virtual {v3}, Lcom/gunes/tv/PreparedFilesResult;->getFiles()Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .line 1378
    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v8, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v10, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .line 1379
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_13
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_13

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1380
    check-cast v8, Lcom/gunes/tv/PreparedBackupFile;

    .line 296
    invoke-virtual {v8}, Lcom/gunes/tv/PreparedBackupFile;->getReference()Lcom/gunes/tv/BackupFileRef;

    move-result-object v8

    .line 1380
    invoke-interface {v10, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 1381
    :cond_13
    move-object/from16 v28, v10

    check-cast v28, Ljava/util/List;

    .line 285
    new-instance v16, Lcom/gunes/tv/BackupPayload;

    const/16 v17, 0x3

    move-object/from16 v23, v14

    move-object/from16 v22, v15

    invoke-direct/range {v16 .. v29}, Lcom/gunes/tv/BackupPayload;-><init>(IJLjava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    move-object/from16 v7, v16

    .line 300
    iget-object v8, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v10, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$uri:Landroid/net/Uri;

    invoke-static {v8, v10}, Lcom/gunes/tv/AppBackupManager;->access$openBackupOutputStream(Lcom/gunes/tv/AppBackupManager;Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v8

    if-eqz v8, :cond_16

    .line 303
    check-cast v8, Ljava/io/Closeable;

    iget-object v10, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v12, v1, Lcom/gunes/tv/AppBackupManager$exportToUri$2;->$password:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    move-object v13, v8

    check-cast v13, Ljava/io/OutputStream;

    .line 304
    new-instance v14, Ljava/util/zip/ZipOutputStream;

    new-instance v15, Ljava/io/BufferedOutputStream;

    invoke-direct {v15, v13}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v15, Ljava/io/OutputStream;

    invoke-direct {v14, v15}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v14, Ljava/io/Closeable;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    :try_start_9
    move-object v13, v14

    check-cast v13, Ljava/util/zip/ZipOutputStream;

    .line 308
    const-string v15, "metadata.json"

    .line 309
    invoke-static {v10}, Lcom/gunes/tv/AppBackupManager;->access$getGson$p(Lcom/gunes/tv/AppBackupManager;)Lcom/google/gson/Gson;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 306
    invoke-static {v10, v13, v15, v4}, Lcom/gunes/tv/AppBackupManager;->access$writeZipEntry(Lcom/gunes/tv/AppBackupManager;Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 312
    invoke-static {v10}, Lcom/gunes/tv/AppBackupManager;->access$getGson$p(Lcom/gunes/tv/AppBackupManager;)Lcom/google/gson/Gson;

    move-result-object v4

    invoke-virtual {v4, v7}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v9, :cond_14

    .line 314
    sget-object v2, Lcom/gunes/tv/BackupCrypto;->INSTANCE:Lcom/gunes/tv/BackupCrypto;

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    const-string/jumbo v5, "toCharArray(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v4}, Lcom/gunes/tv/BackupCrypto;->encrypt([B[C)[B

    move-result-object v0

    .line 315
    const-string v2, "backup.enc"

    invoke-static {v10, v13, v2, v0}, Lcom/gunes/tv/AppBackupManager;->access$writeZipEntry(Lcom/gunes/tv/AppBackupManager;Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    goto :goto_14

    .line 317
    :cond_14
    const-string v2, "backup.json"

    invoke-static {v10, v13, v2, v0}, Lcom/gunes/tv/AppBackupManager;->access$writeZipEntry(Lcom/gunes/tv/AppBackupManager;Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 321
    :goto_14
    invoke-virtual {v3}, Lcom/gunes/tv/PreparedFilesResult;->getFiles()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1382
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/PreparedBackupFile;

    .line 322
    new-instance v4, Ljava/util/zip/ZipEntry;

    invoke-virtual {v2}, Lcom/gunes/tv/PreparedBackupFile;->getReference()Lcom/gunes/tv/BackupFileRef;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/BackupFileRef;->getArchivePath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance v4, Ljava/io/FileInputStream;

    .line 323
    invoke-virtual {v2}, Lcom/gunes/tv/PreparedBackupFile;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/Closeable;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :try_start_a
    move-object v2, v4

    check-cast v2, Ljava/io/FileInputStream;

    .line 324
    check-cast v2, Ljava/io/InputStream;

    move-object v5, v13

    check-cast v5, Ljava/io/OutputStream;

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v15, 0x2

    invoke-static {v2, v5, v7, v15, v9}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 323
    :try_start_b
    invoke-static {v4, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 326
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_15

    :catchall_3
    move-exception v0

    move-object v2, v0

    .line 323
    :try_start_c
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception v0

    :try_start_d
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 328
    :cond_15
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    const/4 v9, 0x0

    .line 304
    :try_start_e
    invoke-static {v14, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 329
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 303
    :try_start_f
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 331
    new-instance v16, Lcom/gunes/tv/BackupExportResult;

    .line 332
    invoke-interface/range {v22 .. v22}, Ljava/util/List;->size()I

    move-result v17

    .line 333
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v18

    .line 334
    invoke-virtual {v3}, Lcom/gunes/tv/PreparedFilesResult;->getFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v19

    .line 335
    invoke-virtual {v3}, Lcom/gunes/tv/PreparedFilesResult;->getSkippedCount()I

    move-result v20

    move/from16 v21, v6

    .line 331
    invoke-direct/range {v16 .. v21}, Lcom/gunes/tv/BackupExportResult;-><init>(IIIIZ)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 339
    invoke-static {v11}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    return-object v16

    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 304
    :try_start_10
    throw v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    :catchall_6
    move-exception v0

    :try_start_11
    invoke-static {v14, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :catchall_7
    move-exception v0

    move-object v2, v0

    .line 303
    :try_start_12
    throw v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    :catchall_8
    move-exception v0

    :try_start_13
    invoke-static {v8, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 301
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Backup output stream could not be opened."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    .line 339
    :goto_16
    invoke-static {v11}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    throw v0

    .line 251
    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v2, "No backup sections selected."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
