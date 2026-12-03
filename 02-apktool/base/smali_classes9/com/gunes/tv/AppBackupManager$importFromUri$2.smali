.class final Lcom/gunes/tv/AppBackupManager$importFromUri$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppBackupManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AppBackupManager;->importFromUri(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/BackupImportResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppBackupManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppBackupManager.kt\ncom/gunes/tv/AppBackupManager$importFromUri$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1372:1\n1#2:1373\n774#3:1374\n865#3,2:1375\n1563#3:1377\n1634#3,3:1378\n*S KotlinDebug\n*F\n+ 1 AppBackupManager.kt\ncom/gunes/tv/AppBackupManager$importFromUri$2\n*L\n423#1:1374\n423#1:1375,2\n427#1:1377\n427#1:1378,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/BackupImportResult;",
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
    c = "com.gunes.tv.AppBackupManager$importFromUri$2"
    f = "AppBackupManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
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
        0x1b8,
        0x1bd
    }
    m = "invokeSuspend"
    n = {
        "tempDir",
        "snapshot",
        "backupPackage",
        "availableSections",
        "selectedSections",
        "preferences",
        "vodSources",
        "watchlistItems",
        "playbackStates",
        "userLists",
        "userItems",
        "selectedLocations",
        "selectedFiles",
        "restoredLocations",
        "patchedPreferences",
        "patchedVodSources",
        "affectedNames",
        "tempDir",
        "snapshot",
        "backupPackage",
        "availableSections",
        "selectedSections",
        "preferences",
        "vodSources",
        "watchlistItems",
        "playbackStates",
        "userLists",
        "userItems",
        "selectedLocations",
        "selectedFiles",
        "restoredLocations",
        "patchedPreferences",
        "patchedVodSources",
        "affectedNames"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "L$13",
        "L$14",
        "L$15",
        "L$16",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "L$13",
        "L$14",
        "L$15",
        "L$16"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $password:Ljava/lang/String;

.field final synthetic $restoreMode:Lcom/gunes/tv/RestoreMode;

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

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$12:Ljava/lang/Object;

.field L$13:Ljava/lang/Object;

.field L$14:Ljava/lang/Object;

.field L$15:Ljava/lang/Object;

.field L$16:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AppBackupManager;


# direct methods
.method constructor <init>(Ljava/util/Set;Lcom/gunes/tv/AppBackupManager;Landroid/net/Uri;Ljava/lang/String;Lcom/gunes/tv/RestoreMode;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Lcom/gunes/tv/AppBackupManager;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/RestoreMode;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AppBackupManager$importFromUri$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$sections:Ljava/util/Set;

    iput-object p2, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iput-object p3, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$uri:Landroid/net/Uri;

    iput-object p4, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$password:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;

    iget-object v1, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$sections:Ljava/util/Set;

    iget-object v2, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v3, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$uri:Landroid/net/Uri;

    iget-object v4, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$password:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/AppBackupManager$importFromUri$2;-><init>(Ljava/util/Set;Lcom/gunes/tv/AppBackupManager;Landroid/net/Uri;Ljava/lang/String;Lcom/gunes/tv/RestoreMode;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/BackupImportResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 38

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 401
    iget v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$16:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    iget-object v0, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$15:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$14:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$13:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$12:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$11:Ljava/lang/Object;

    check-cast v4, Ljava/util/Set;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$10:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$9:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$8:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$7:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/util/Set;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/util/Set;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$2:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/OpenedBackupPackage;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$0:Ljava/lang/Object;

    check-cast v5, Ljava/io/File;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_a

    :catchall_0
    move-exception v0

    goto/16 :goto_e

    :catch_0
    move-exception v0

    goto/16 :goto_d

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$16:Ljava/lang/Object;

    check-cast v2, Ljava/util/Set;

    iget-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$15:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$14:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$13:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$12:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$11:Ljava/lang/Object;

    check-cast v8, Ljava/util/Set;

    iget-object v9, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$10:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$9:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$8:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$7:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$6:Ljava/lang/Object;

    check-cast v13, Ljava/util/List;

    iget-object v14, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$5:Ljava/lang/Object;

    check-cast v14, Ljava/util/List;

    iget-object v15, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$4:Ljava/lang/Object;

    check-cast v15, Ljava/util/Set;

    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/util/Set;

    move-object/from16 v16, v2

    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/OpenedBackupPackage;

    move-object/from16 v17, v2

    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    move-object/from16 v18, v2

    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/io/File;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto/16 :goto_7

    :catchall_1
    move-exception v0

    move-object v5, v2

    goto/16 :goto_e

    :catch_1
    move-exception v0

    move-object v5, v2

    move-object/from16 v4, v18

    goto/16 :goto_d

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 402
    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$sections:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_13

    .line 404
    new-instance v5, Ljava/io/File;

    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2}, Lcom/gunes/tv/AppBackupManager;->access$getAppContext$p(Lcom/gunes/tv/AppBackupManager;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "backup_import_"

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    const/4 v2, 0x0

    .line 407
    :try_start_2
    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v3, v2, v4, v2}, Lcom/gunes/tv/AppBackupManager;->cleanupOldRestoredFiles$default(Lcom/gunes/tv/AppBackupManager;Ljava/io/File;ILjava/lang/Object;)V

    .line 408
    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$uri:Landroid/net/Uri;

    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$password:Ljava/lang/String;

    invoke-static {v3, v6, v5, v7}, Lcom/gunes/tv/AppBackupManager;->access$openBackupPackage(Lcom/gunes/tv/AppBackupManager;Landroid/net/Uri;Ljava/io/File;Ljava/lang/String;)Lcom/gunes/tv/OpenedBackupPackage;

    move-result-object v3

    .line 409
    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/gunes/tv/AppBackupManager;->access$resolveAvailableSections(Lcom/gunes/tv/AppBackupManager;Lcom/gunes/tv/BackupPayload;)Ljava/util/Set;

    move-result-object v6

    .line 410
    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$sections:Ljava/util/Set;

    check-cast v7, Ljava/lang/Iterable;

    move-object v8, v6

    check-cast v8, Ljava/lang/Iterable;

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->intersect(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v15

    .line 411
    invoke-interface {v15}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_11

    .line 415
    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/BackupPayload;->getPreferences()Ljava/util/List;

    move-result-object v8

    invoke-static {v7, v8, v15}, Lcom/gunes/tv/AppBackupManager;->access$filterPreferencesForSections(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    move-result-object v14

    .line 416
    sget-object v7, Lcom/gunes/tv/BackupSection;->VOD_DATA:Lcom/gunes/tv/BackupSection;

    invoke-interface {v15, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v7, :cond_3

    :try_start_3
    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/BackupPayload;->getVodSources()Ljava/util/List;

    move-result-object v7
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catch_2
    move-exception v0

    move-object v4, v2

    goto/16 :goto_d

    :cond_3
    :try_start_4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    :goto_0
    move-object v13, v7

    .line 417
    sget-object v7, Lcom/gunes/tv/BackupSection;->VOD_DATA:Lcom/gunes/tv/BackupSection;

    invoke-interface {v15, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v7, :cond_4

    :try_start_5
    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/BackupPayload;->getWatchlistItems()Ljava/util/List;

    move-result-object v7
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :cond_4
    :try_start_6
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    :goto_1
    move-object/from16 v18, v7

    .line 418
    sget-object v7, Lcom/gunes/tv/BackupSection;->VOD_DATA:Lcom/gunes/tv/BackupSection;

    invoke-interface {v15, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v7, :cond_5

    :try_start_7
    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/BackupPayload;->getPlaybackStates()Ljava/util/List;

    move-result-object v7
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_2

    :cond_5
    :try_start_8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    :goto_2
    move-object/from16 v19, v7

    .line 419
    sget-object v7, Lcom/gunes/tv/BackupSection;->LIVE_TV_SOURCES:Lcom/gunes/tv/BackupSection;

    invoke-interface {v15, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v7, :cond_6

    :try_start_9
    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/BackupPayload;->getUserChannelLists()Ljava/util/List;

    move-result-object v7
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_3

    :cond_6
    :try_start_a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    :goto_3
    move-object v10, v7

    .line 420
    sget-object v7, Lcom/gunes/tv/BackupSection;->LIVE_TV_SOURCES:Lcom/gunes/tv/BackupSection;

    invoke-interface {v15, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-eqz v7, :cond_7

    :try_start_b
    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/BackupPayload;->getUserChannelListItems()Ljava/util/List;

    move-result-object v7
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    goto :goto_4

    :cond_7
    :try_start_c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    :goto_4
    move-object v9, v7

    .line 422
    iget-object v7, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v7, v14, v13, v15}, Lcom/gunes/tv/AppBackupManager;->access$collectSelectedFileLocations(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/List;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v8

    .line 423
    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getPayload()Lcom/gunes/tv/BackupPayload;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/BackupPayload;->getFiles()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 1374
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .line 1375
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v16, v12

    check-cast v16, Lcom/gunes/tv/BackupFileRef;

    .line 423
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/BackupFileRef;->getOriginalLocation()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1375
    invoke-interface {v11, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_8
    const/4 v2, 0x0

    goto :goto_5

    .line 1376
    :cond_9
    move-object v7, v11

    check-cast v7, Ljava/util/List;

    .line 424
    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-virtual {v3}, Lcom/gunes/tv/OpenedBackupPackage;->getExtractedFiles()Ljava/util/Map;

    move-result-object v11

    invoke-static {v2, v7, v11}, Lcom/gunes/tv/AppBackupManager;->access$restoreFiles(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    .line 426
    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v11, v14, v2}, Lcom/gunes/tv/AppBackupManager;->access$patchPreferencesForRestoredFiles(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/Map;)Ljava/util/List;

    move-result-object v11

    .line 427
    move-object v12, v13

    check-cast v12, Ljava/lang/Iterable;

    .line 1377
    new-instance v4, Ljava/util/ArrayList;

    move-object/from16 v22, v3

    const/16 v3, 0xa

    invoke-static {v12, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1378
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1379
    move-object/from16 v23, v12

    check-cast v23, Lcom/gunes/tv/VodSource;

    .line 428
    invoke-virtual/range {v23 .. v23}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v2, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_a

    invoke-virtual/range {v23 .. v23}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v12

    :cond_a
    move-object/from16 v27, v12

    const/16 v36, 0xff7

    const/16 v37, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    invoke-static/range {v23 .. v37}, Lcom/gunes/tv/VodSource;->copy$default(Lcom/gunes/tv/VodSource;ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/VodSource;

    move-result-object v12

    .line 1379
    invoke-interface {v4, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1380
    :cond_b
    check-cast v4, Ljava/util/List;

    .line 432
    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v3, v15}, Lcom/gunes/tv/AppBackupManager;->access$getAffectedPreferenceNames(Lcom/gunes/tv/AppBackupManager;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 433
    iget-object v12, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v12, v3}, Lcom/gunes/tv/AppBackupManager;->access$snapshotPreferences(Lcom/gunes/tv/AppBackupManager;Ljava/util/Set;)Ljava/util/Map;

    move-result-object v12
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_6
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    move-object/from16 v23, v3

    .line 436
    :try_start_d
    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    move-object/from16 v24, v6

    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    invoke-static {v3, v11, v15, v6}, Lcom/gunes/tv/AppBackupManager;->access$restorePreferencesForSections(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;)V

    .line 439
    sget-object v3, Lcom/gunes/tv/BackupSection;->VOD_DATA:Lcom/gunes/tv/BackupSection;

    invoke-interface {v15, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 440
    iget-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    move-object/from16 v21, v1

    check-cast v21, Lkotlin/coroutines/Continuation;

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$0:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$1:Ljava/lang/Object;

    move-object/from16 v17, v3

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$3:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$4:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$5:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$6:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$7:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$8:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$9:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$10:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$11:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$12:Ljava/lang/Object;

    iput-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$13:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$14:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$15:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$16:Ljava/lang/Object;

    const/4 v3, 0x1

    iput v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->label:I

    move-object/from16 v20, v6

    move-object/from16 v16, v17

    move-object/from16 v17, v4

    invoke-static/range {v16 .. v21}, Lcom/gunes/tv/AppBackupManager;->access$restoreVodData(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/RestoreMode;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    if-ne v3, v0, :cond_c

    goto/16 :goto_9

    :cond_c
    move-object/from16 v3, v18

    move-object/from16 v18, v12

    move-object v12, v3

    move-object v6, v2

    move-object v2, v5

    move-object v5, v11

    move-object/from16 v4, v17

    move-object/from16 v11, v19

    move-object/from16 v17, v22

    move-object/from16 v16, v23

    move-object/from16 v3, v24

    :goto_7
    move-object/from16 v19, v5

    move-object v5, v2

    move-object/from16 v2, v19

    move-object/from16 v19, v6

    move-object v6, v3

    move-object/from16 v3, v19

    move-object/from16 v19, v18

    move-object/from16 v18, v12

    move-object/from16 v12, v19

    move-object/from16 v19, v11

    goto :goto_8

    :cond_d
    move-object/from16 v17, v4

    move-object v3, v2

    move-object v2, v11

    move-object/from16 v17, v22

    move-object/from16 v16, v23

    move-object/from16 v6, v24

    .line 444
    :goto_8
    :try_start_e
    sget-object v11, Lcom/gunes/tv/BackupSection;->LIVE_TV_SOURCES:Lcom/gunes/tv/BackupSection;

    invoke-interface {v15, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_10

    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_5
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    if-eqz v11, :cond_e

    :try_start_f
    move-object v11, v9

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    if-nez v11, :cond_10

    .line 445
    :cond_e
    :try_start_10
    iget-object v11, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    move-object/from16 p1, v6

    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    move-object/from16 v20, v7

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$0:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$1:Ljava/lang/Object;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_5
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    move-object/from16 v21, v5

    :try_start_11
    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$2:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$3:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$4:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$5:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$6:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$7:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$8:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$9:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$10:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$11:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$12:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$13:Ljava/lang/Object;

    iput-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$14:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$15:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->L$16:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->label:I

    invoke-static {v11, v10, v9, v6, v7}, Lcom/gunes/tv/AppBackupManager;->access$restoreUserChannelLists(Lcom/gunes/tv/AppBackupManager;Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/RestoreMode;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_3
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    if-ne v5, v0, :cond_f

    :goto_9
    return-object v0

    :cond_f
    move-object v0, v4

    move-object v4, v12

    move-object/from16 v5, v21

    :goto_a
    move-object v12, v4

    move-object v4, v0

    goto :goto_b

    :catchall_2
    move-exception v0

    move-object/from16 v5, v21

    goto :goto_e

    :catch_3
    move-exception v0

    move-object v4, v12

    move-object/from16 v5, v21

    goto :goto_d

    :cond_10
    move-object/from16 v21, v5

    move-object/from16 v5, v21

    .line 448
    :goto_b
    :try_start_12
    new-instance v0, Lcom/gunes/tv/BackupImportResult;

    .line 449
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 450
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 451
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    .line 452
    iget-object v6, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    .line 448
    invoke-direct {v0, v2, v4, v3, v6}, Lcom/gunes/tv/BackupImportResult;-><init>(IIILcom/gunes/tv/RestoreMode;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 459
    invoke-static {v5}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    return-object v0

    :catch_4
    move-exception v0

    goto :goto_c

    :catchall_3
    move-exception v0

    move-object/from16 v21, v5

    goto :goto_e

    :catch_5
    move-exception v0

    move-object/from16 v21, v5

    :goto_c
    move-object v4, v12

    goto :goto_d

    .line 412
    :cond_11
    :try_start_13
    new-instance v0, Ljava/io/IOException;

    const-string v2, "The backup does not contain the selected data."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_6
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    :catch_6
    move-exception v0

    const/4 v4, 0x0

    :goto_d
    if-eqz v4, :cond_12

    .line 456
    :try_start_14
    iget-object v2, v1, Lcom/gunes/tv/AppBackupManager$importFromUri$2;->this$0:Lcom/gunes/tv/AppBackupManager;

    invoke-static {v2, v4}, Lcom/gunes/tv/AppBackupManager;->access$rollbackPreferences(Lcom/gunes/tv/AppBackupManager;Ljava/util/Map;)V

    .line 457
    :cond_12
    throw v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    .line 459
    :goto_e
    invoke-static {v5}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    throw v0

    .line 402
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v2, "No restore sections selected."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
