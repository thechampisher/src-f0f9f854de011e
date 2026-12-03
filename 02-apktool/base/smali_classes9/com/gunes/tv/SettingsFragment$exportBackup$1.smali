.class final Lcom/gunes/tv/SettingsFragment$exportBackup$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SettingsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SettingsFragment;->exportBackup(Landroid/net/Uri;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;)V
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
    value = "SMAP\nSettingsFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingsFragment.kt\ncom/gunes/tv/SettingsFragment$exportBackup$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2200:1\n1#2:2201\n*E\n"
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
    c = "com.gunes.tv.SettingsFragment$exportBackup$1"
    f = "SettingsFragment.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x298
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-SettingsFragment$exportBackup$1$1"
    }
    s = {
        "L$0",
        "L$1",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $localBackupFile:Ljava/io/File;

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

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SettingsFragment;


# direct methods
.method public static synthetic $r8$lambda$kk2G1-syMX-sM7dgY074VXxQmCc(Lcom/gunes/tv/SettingsFragment;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->invokeSuspend$lambda$1$1(Lcom/gunes/tv/SettingsFragment;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;Ljava/io/File;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SettingsFragment;",
            "Landroid/net/Uri;",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SettingsFragment$exportBackup$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$sections:Ljava/util/Set;

    iput-object p4, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$password:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$localBackupFile:Ljava/io/File;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1$1(Lcom/gunes/tv/SettingsFragment;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 690
    invoke-static {p0, p1}, Lcom/gunes/tv/SettingsFragment;->access$shareBackupFile(Lcom/gunes/tv/SettingsFragment;Ljava/io/File;)V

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

    new-instance v0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$uri:Landroid/net/Uri;

    iget-object v3, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$sections:Ljava/util/Set;

    iget-object v4, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$password:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$localBackupFile:Ljava/io/File;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SettingsFragment$exportBackup$1;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;Ljava/io/File;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SettingsFragment$exportBackup$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 663
    iget v2, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 664
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$uri:Landroid/net/Uri;

    iget-object v5, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$sections:Ljava/util/Set;

    iget-object v6, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$password:Ljava/lang/String;

    :try_start_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lcom/gunes/tv/SettingsFragment;->access$getBackupManager(Lcom/gunes/tv/SettingsFragment;)Lcom/gunes/tv/AppBackupManager;

    move-result-object p1

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->I$0:I

    iput v4, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->label:I

    invoke-virtual {p1, v2, v5, v6, p0}, Lcom/gunes/tv/AppBackupManager;->exportToUri(Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    check-cast p1, Lcom/gunes/tv/BackupExportResult;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 665
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$localBackupFile:Ljava/io/File;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$uri:Landroid/net/Uri;

    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    move-object v4, p1

    check-cast v4, Lcom/gunes/tv/BackupExportResult;

    .line 666
    invoke-static {v0}, Lcom/gunes/tv/SettingsFragment;->access$hideBackupProgress(Lcom/gunes/tv/SettingsFragment;)V

    .line 667
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 669
    sget v5, Lcom/gunes/tv/R$string;->settings_backup_export_success:I

    .line 670
    invoke-virtual {v4}, Lcom/gunes/tv/BackupExportResult;->getPreferenceFileCount()I

    move-result v6

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    .line 671
    invoke-virtual {v4}, Lcom/gunes/tv/BackupExportResult;->getVodSourceCount()I

    move-result v7

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v7

    .line 672
    invoke-virtual {v4}, Lcom/gunes/tv/BackupExportResult;->getBackedUpFileCount()I

    move-result v8

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    .line 673
    invoke-virtual {v4}, Lcom/gunes/tv/BackupExportResult;->getSkippedFileCount()I

    move-result v9

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v6, v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v6

    .line 668
    invoke-virtual {v0, v5, v6}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 674
    invoke-virtual {v4}, Lcom/gunes/tv/BackupExportResult;->isEncrypted()Z

    move-result v4

    if-eqz v4, :cond_3

    sget v4, Lcom/gunes/tv/R$string;->settings_backup_password_enter_title:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\n\ud83d\udd12 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_3
    const-string v4, ""

    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 676
    new-instance v5, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 677
    sget v6, Lcom/gunes/tv/R$string;->settings_backup_export:I

    invoke-virtual {v5, v6}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v5

    .line 678
    sget v6, Lcom/gunes/tv/R$string;->common_close:I

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v5

    if-nez v1, :cond_6

    .line 680
    :try_start_2
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 681
    new-instance v6, Ljava/io/File;

    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v8

    sget-object v9, Lcom/gunes/tv/AppBackupManager;->Companion:Lcom/gunes/tv/AppBackupManager$Companion;

    invoke-virtual {v9}, Lcom/gunes/tv/AppBackupManager$Companion;->buildSuggestedFileName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 682
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-virtual {v8, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    if-eqz v2, :cond_4

    check-cast v2, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    move-object v8, v2

    check-cast v8, Ljava/io/InputStream;

    .line 683
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v9, Ljava/io/Closeable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    move-object v10, v9

    check-cast v10, Ljava/io/FileOutputStream;

    check-cast v10, Ljava/io/OutputStream;

    const/4 v11, 0x2

    invoke-static {v8, v10, v3, v11, v7}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J

    move-result-wide v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    invoke-static {v9, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 682
    :try_start_6
    invoke-static {v2, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_3

    :catchall_1
    move-exception v3

    .line 683
    :try_start_7
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v6

    :try_start_8
    invoke-static {v9, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v3

    .line 682
    :try_start_9
    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception v6

    :try_start_a
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6

    .line 680
    :cond_4
    :goto_3
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 686
    :goto_4
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_5

    :cond_5
    move-object v7, v2

    :goto_5
    check-cast v7, Ljava/io/File;

    goto :goto_6

    :cond_6
    move-object v7, v1

    :goto_6
    if-eqz v7, :cond_7

    .line 688
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 689
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_share_btn:I

    new-instance v3, Lcom/gunes/tv/SettingsFragment$exportBackup$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v7}, Lcom/gunes/tv/SettingsFragment$exportBackup$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/SettingsFragment;Ljava/io/File;)V

    invoke-virtual {v5, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    :cond_7
    if-eqz v1, :cond_8

    .line 697
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_local_export_saved:I

    .line 698
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 696
    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 695
    invoke-virtual {v5, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_7

    .line 702
    :cond_8
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v5, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 704
    :goto_7
    invoke-virtual {v5}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 706
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->$localBackupFile:Ljava/io/File;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$exportBackup$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_b

    if-eqz v0, :cond_a

    .line 707
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 708
    :cond_a
    invoke-static {v1}, Lcom/gunes/tv/SettingsFragment;->access$hideBackupProgress(Lcom/gunes/tv/SettingsFragment;)V

    .line 709
    invoke-virtual {v1}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 710
    invoke-static {v1, p1}, Lcom/gunes/tv/SettingsFragment;->access$showBackupError(Lcom/gunes/tv/SettingsFragment;Ljava/lang/Throwable;)V

    .line 712
    :cond_b
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
