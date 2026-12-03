.class final Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WifiTransferDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferDialog;->generateAndSelectBackupFile()V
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
    c = "com.gunes.tv.WifiTransferDialog$generateAndSelectBackupFile$1"
    f = "WifiTransferDialog.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x2
    }
    l = {
        0x10a,
        0x10c,
        0x114
    }
    m = "invokeSuspend"
    n = {
        "tempBackupFile",
        "tempBackupFile",
        "result",
        "e"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferDialog;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WifiTransferDialog;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WifiTransferDialog;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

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

    new-instance p1, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;

    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;-><init>(Lcom/gunes/tv/WifiTransferDialog;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 263
    iget v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->label:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_3

    if-eq v0, v4, :cond_2

    if-eq v0, v3, :cond_1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/BackupExportResult;

    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 265
    :try_start_2
    new-instance v0, Ljava/io/File;

    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    invoke-virtual {p1}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    sget-object v6, Lcom/gunes/tv/AppBackupManager;->Companion:Lcom/gunes/tv/AppBackupManager$Companion;

    invoke-virtual {v6}, Lcom/gunes/tv/AppBackupManager$Companion;->buildSuggestedFileName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 266
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    invoke-static {p1}, Lcom/gunes/tv/WifiTransferDialog;->access$getBackupManager(Lcom/gunes/tv/WifiTransferDialog;)Lcom/gunes/tv/AppBackupManager;

    move-result-object v6

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v7

    const-string p1, "fromFile(...)"

    invoke-static {v7, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/gunes/tv/BackupSection;->values()[Lcom/gunes/tv/BackupSection;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/ArraysKt;->toSet([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v8

    move-object v10, p0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$0:Ljava/lang/Object;

    iput v4, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->label:I

    const/4 v9, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lcom/gunes/tv/AppBackupManager;->exportToUri$default(Lcom/gunes/tv/AppBackupManager;Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    goto :goto_1

    .line 263
    :cond_4
    :goto_0
    check-cast p1, Lcom/gunes/tv/BackupExportResult;

    .line 268
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1$1;

    iget-object v7, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    invoke-direct {v6, v7, v0, p1, v5}, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1$1;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupExportResult;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->label:I

    invoke-static {v4, v6, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-ne p1, v1, :cond_5

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 276
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1$2;

    iget-object v4, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    invoke-direct {v3, v4, p1, v5}, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1$2;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$0:Ljava/lang/Object;

    iput-object v5, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;->label:I

    invoke-static {v0, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    :goto_1
    return-object v1

    .line 280
    :cond_5
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
