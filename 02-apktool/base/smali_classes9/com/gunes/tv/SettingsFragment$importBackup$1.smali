.class final Lcom/gunes/tv/SettingsFragment$importBackup$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SettingsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SettingsFragment;->importBackup(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)V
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
    value = "SMAP\nSettingsFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingsFragment.kt\ncom/gunes/tv/SettingsFragment$importBackup$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2200:1\n1#2:2201\n*E\n"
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
    c = "com.gunes.tv.SettingsFragment$importBackup$1"
    f = "SettingsFragment.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x36a
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-SettingsFragment$importBackup$1$1"
    }
    s = {
        "L$0",
        "L$1",
        "I$0"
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

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SettingsFragment;


# direct methods
.method constructor <init>(Landroid/net/Uri;Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lcom/gunes/tv/SettingsFragment;",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Lcom/gunes/tv/RestoreMode;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SettingsFragment$importBackup$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iput-object p3, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$sections:Ljava/util/Set;

    iput-object p4, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    iput-object p5, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$password:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/SettingsFragment$importBackup$1;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$uri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v3, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$sections:Ljava/util/Set;

    iget-object v4, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    iget-object v5, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$password:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SettingsFragment$importBackup$1;-><init>(Landroid/net/Uri;Lcom/gunes/tv/SettingsFragment;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$importBackup$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$importBackup$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SettingsFragment$importBackup$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SettingsFragment$importBackup$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 872
    iget v2, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const-string/jumbo v5, "staged_import.gunesbackup"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v7, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v13, p0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v13, p0

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 874
    :try_start_1
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v9, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$uri:Landroid/net/Uri;

    iget-object v10, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$sections:Ljava/util/Set;

    iget-object v11, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$restoreMode:Lcom/gunes/tv/RestoreMode;

    iget-object v12, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$password:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    :try_start_2
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lcom/gunes/tv/SettingsFragment;->access$getBackupManager(Lcom/gunes/tv/SettingsFragment;)Lcom/gunes/tv/AppBackupManager;

    move-result-object v8

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->L$1:Ljava/lang/Object;

    iput v6, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->I$0:I

    iput v7, p0, Lcom/gunes/tv/SettingsFragment$importBackup$1;->label:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v13, p0

    :try_start_3
    invoke-virtual/range {v8 .. v13}, Lcom/gunes/tv/AppBackupManager;->importFromUri(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    check-cast p1, Lcom/gunes/tv/BackupImportResult;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :goto_1
    move-object p1, v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v13, p0

    goto :goto_1

    :goto_2
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 875
    :goto_3
    iget-object v0, v13, Lcom/gunes/tv/SettingsFragment$importBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object v1, p1

    check-cast v1, Lcom/gunes/tv/BackupImportResult;

    .line 876
    invoke-static {v0}, Lcom/gunes/tv/SettingsFragment;->access$hideBackupProgress(Lcom/gunes/tv/SettingsFragment;)V

    .line 877
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 878
    invoke-static {v0, v1}, Lcom/gunes/tv/SettingsFragment;->access$showImportCompletedDialog(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BackupImportResult;)V

    .line 880
    :cond_3
    iget-object v0, v13, Lcom/gunes/tv/SettingsFragment$importBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 881
    invoke-static {v0}, Lcom/gunes/tv/SettingsFragment;->access$hideBackupProgress(Lcom/gunes/tv/SettingsFragment;)V

    .line 882
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 883
    invoke-static {v0, p1}, Lcom/gunes/tv/SettingsFragment;->access$showBackupError(Lcom/gunes/tv/SettingsFragment;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 886
    :cond_4
    iget-object p1, v13, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$uri:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    check-cast p1, Ljava/lang/CharSequence;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {p1, v5, v6, v4, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-ne p1, v7, :cond_5

    .line 887
    iget-object p1, v13, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$uri:Landroid/net/Uri;

    :try_start_5
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object p1, v0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 890
    :cond_5
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catchall_4
    move-exception v0

    goto :goto_5

    :catchall_5
    move-exception v0

    move-object v13, p0

    :goto_5
    move-object p1, v0

    .line 886
    iget-object v0, v13, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    check-cast v0, Ljava/lang/CharSequence;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v0, v5, v6, v4, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v7, :cond_6

    .line 887
    iget-object v0, v13, Lcom/gunes/tv/SettingsFragment$importBackup$1;->$uri:Landroid/net/Uri;

    :try_start_6
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_6

    :catchall_6
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    :goto_6
    throw p1
.end method
