.class final Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WifiTransferDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Landroidx/appcompat/app/AlertDialog;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/appcompat/app/AlertDialog;",
        "kotlin.jvm.PlatformType",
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
    c = "com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$1"
    f = "WifiTransferDialog.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $result:Lcom/gunes/tv/BackupImportResult;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferDialog;


# direct methods
.method public static synthetic $r8$lambda$5tfRDbk3p2UWx3ozMbRfexFdPoI(Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/WifiTransferDialog;Lcom/gunes/tv/BackupImportResult;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WifiTransferDialog;",
            "Lcom/gunes/tv/BackupImportResult;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->$result:Lcom/gunes/tv/BackupImportResult;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 570
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p2

    const-class v0, Lcom/gunes/tv/SplashActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const p2, 0x10008000

    .line 571
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 573
    invoke-virtual {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->startActivity(Landroid/content/Intent;)V

    .line 574
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;

    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->$result:Lcom/gunes/tv/BackupImportResult;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;-><init>(Lcom/gunes/tv/WifiTransferDialog;Lcom/gunes/tv/BackupImportResult;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Landroidx/appcompat/app/AlertDialog;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 563
    iget v0, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 564
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    invoke-static {p1}, Lcom/gunes/tv/WifiTransferDialog;->access$getContainerTransferProgress$p(Lcom/gunes/tv/WifiTransferDialog;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "containerTransferProgress"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 565
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    invoke-virtual {v0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 566
    const-string v0, "Yeniden Ba\u015flatma Gerekli"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 567
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->$result:Lcom/gunes/tv/BackupImportResult;

    invoke-virtual {v0}, Lcom/gunes/tv/BackupImportResult;->getPreferenceFileCount()I

    move-result v0

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->$result:Lcom/gunes/tv/BackupImportResult;

    invoke-virtual {v1}, Lcom/gunes/tv/BackupImportResult;->getVodSourceCount()I

    move-result v1

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->$result:Lcom/gunes/tv/BackupImportResult;

    invoke-virtual {v2}, Lcom/gunes/tv/BackupImportResult;->getRestoredFileCount()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Yedek ba\u015far\u0131yla geri y\u00fcklendi ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ayar, "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " VOD kayna\u011f\u0131, "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " dosya).\n\nDe\u011fi\u015fikliklerin tam uygulanmas\u0131 i\u00e7in uygulama yeniden ba\u015flat\u0131lacak."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 568
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 569
    const-string v0, "Yeniden Ba\u015flat"

    check-cast v0, Ljava/lang/CharSequence;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1;->this$0:Lcom/gunes/tv/WifiTransferDialog;

    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {p1, v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 576
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    return-object p1

    .line 563
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
