.class public final Lcom/gunes/tv/WifiTransferDialog;
.super Landroidx/fragment/app/DialogFragment;
.source "WifiTransferDialog.kt"

# interfaces
.implements Lcom/gunes/tv/WifiTransferListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/WifiTransferDialog$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWifiTransferDialog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WifiTransferDialog.kt\ncom/gunes/tv/WifiTransferDialog\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,867:1\n1761#2,3:868\n346#2,8:875\n1#3:871\n13870#4,3:872\n*S KotlinDebug\n*F\n+ 1 WifiTransferDialog.kt\ncom/gunes/tv/WifiTransferDialog\n*L\n371#1:868,3\n845#1:875,8\n827#1:872,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ea\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\t\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u00012\u00020\u0002B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0012\u00105\u001a\u0002062\u0008\u00107\u001a\u0004\u0018\u000108H\u0016J&\u00109\u001a\u0004\u0018\u00010\u00112\u0006\u0010:\u001a\u00020;2\u0008\u0010<\u001a\u0004\u0018\u00010=2\u0008\u00107\u001a\u0004\u0018\u000108H\u0016J\u0012\u0010>\u001a\u00020?2\u0008\u00107\u001a\u0004\u0018\u000108H\u0016J\u0008\u0010@\u001a\u000206H\u0016J\u0008\u0010A\u001a\u000206H\u0002J\u0010\u0010B\u001a\u0002062\u0006\u0010C\u001a\u00020DH\u0002J\u0008\u0010E\u001a\u000206H\u0002J\u0010\u0010F\u001a\u0002062\u0006\u0010G\u001a\u00020HH\u0002J\u0008\u0010I\u001a\u000206H\u0002J\u0010\u0010J\u001a\u0002062\u0006\u0010K\u001a\u000201H\u0016J\u0010\u0010L\u001a\u0002062\u0006\u0010K\u001a\u000201H\u0016J3\u0010M\u001a\u0002062\u0006\u0010N\u001a\u00020O2!\u0010P\u001a\u001d\u0012\u0013\u0012\u00110D\u00a2\u0006\u000c\u0008R\u0012\u0008\u0008S\u0012\u0004\u0008\u0008(T\u0012\u0004\u0012\u0002060QH\u0016J\u0010\u0010U\u001a\u0002062\u0006\u0010V\u001a\u00020WH\u0016J \u0010X\u001a\u0002062\u0006\u0010Y\u001a\u00020,2\u0006\u0010Z\u001a\u00020[2\u0006\u0010\\\u001a\u00020.H\u0016J\u0010\u0010]\u001a\u0002062\u0006\u0010\\\u001a\u00020.H\u0016J\u0010\u0010^\u001a\u0002062\u0006\u0010_\u001a\u00020.H\u0016J\u0010\u0010`\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\u0018\u0010b\u001a\u0002062\u0006\u0010a\u001a\u00020,2\u0006\u0010c\u001a\u00020dH\u0002J\"\u0010e\u001a\u0002062\u0006\u0010a\u001a\u00020,2\u0006\u0010c\u001a\u00020d2\u0008\u0010f\u001a\u0004\u0018\u00010.H\u0002J0\u0010g\u001a\u0002062\u0006\u0010a\u001a\u00020,2\u000c\u0010h\u001a\u0008\u0012\u0004\u0012\u00020j0i2\u0006\u0010k\u001a\u00020l2\u0008\u0010f\u001a\u0004\u0018\u00010.H\u0002J\u001c\u0010m\u001a\u0002062\u0006\u0010a\u001a\u00020,2\n\u0008\u0002\u0010n\u001a\u0004\u0018\u00010.H\u0002J\u0010\u0010o\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\u0010\u0010p\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\u0010\u0010q\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\u0008\u0010r\u001a\u000206H\u0002J\u0018\u0010s\u001a\u0002062\u0006\u0010t\u001a\u00020.2\u0006\u0010u\u001a\u00020.H\u0002J\u0010\u0010v\u001a\u0002062\u0006\u0010Y\u001a\u00020,H\u0002J\u001c\u0010w\u001a\u0002062\u0006\u0010t\u001a\u00020.2\n\u0008\u0002\u0010n\u001a\u0004\u0018\u00010.H\u0002J\u0010\u0010x\u001a\u00020.2\u0006\u0010y\u001a\u00020zH\u0002J\u0008\u0010{\u001a\u000206H\u0016J\"\u0010|\u001a\u0002062\u0006\u0010}\u001a\u00020.2\u0006\u0010a\u001a\u00020,2\u0008\u0010~\u001a\u0004\u0018\u00010.H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0007\u001a\u00020\u00088BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0011X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0019X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0019X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0019X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\"X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0019X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020(X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010/\u001a\u0008\u0012\u0004\u0012\u00020100X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u00102\u001a\u0010\u0012\u000c\u0012\n 4*\u0004\u0018\u00010.0.03X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u007f"
    }
    d2 = {
        "Lcom/gunes/tv/WifiTransferDialog;",
        "Landroidx/fragment/app/DialogFragment;",
        "Lcom/gunes/tv/WifiTransferListener;",
        "<init>",
        "()V",
        "transferManager",
        "Lcom/gunes/tv/WifiTransferManager;",
        "backupManager",
        "Lcom/gunes/tv/AppBackupManager;",
        "getBackupManager",
        "()Lcom/gunes/tv/AppBackupManager;",
        "backupManager$delegate",
        "Lkotlin/Lazy;",
        "btnModeReceive",
        "Lcom/google/android/material/button/MaterialButton;",
        "btnModeSend",
        "containerReceiveMode",
        "Landroid/view/View;",
        "containerSendMode",
        "containerTransferProgress",
        "tvReceiveStatus",
        "Landroid/widget/TextView;",
        "tvLocalWebUrl",
        "tvPairingCode",
        "btnPickM3u",
        "Landroid/widget/Button;",
        "btnPickBackup",
        "btnPickFile",
        "btnPickUrl",
        "tvSelectedFileInfo",
        "llDiscoveredDevices",
        "Landroid/widget/LinearLayout;",
        "tvSearchingDevices",
        "etManualIp",
        "Landroid/widget/EditText;",
        "btnSendManualIp",
        "etRemoteCode",
        "btnSendRemoteCode",
        "tvProgressFilename",
        "pbTransfer",
        "Landroid/widget/ProgressBar;",
        "tvProgressPercent",
        "tvProgressSpeed",
        "selectedFileToSend",
        "Ljava/io/File;",
        "selectedFileNameCustom",
        "",
        "discoveredDevicesList",
        "",
        "Lcom/gunes/tv/DiscoveredDevice;",
        "pickFileLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "kotlin.jvm.PlatformType",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateView",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onCreateDialog",
        "Landroid/app/Dialog;",
        "onStart",
        "setupClickListeners",
        "switchMode",
        "isReceiveMode",
        "",
        "generateAndSelectBackupFile",
        "handlePickedUri",
        "uri",
        "Landroid/net/Uri;",
        "updateDiscoveredDevicesUI",
        "onDeviceDiscovered",
        "device",
        "onDeviceLost",
        "onIncomingTransferRequest",
        "request",
        "Lcom/gunes/tv/IncomingTransferRequest;",
        "onDecision",
        "Lkotlin/Function1;",
        "Lkotlin/ParameterName;",
        "name",
        "accepted",
        "onTransferProgress",
        "progress",
        "Lcom/gunes/tv/TransferProgress;",
        "onTransferCompleted",
        "savedFile",
        "fileType",
        "Lcom/gunes/tv/TransferredFileType;",
        "fileName",
        "onSendCompleted",
        "onError",
        "errorMessage",
        "restoreBackupFromFile",
        "file",
        "showPasswordPromptForWifiBackup",
        "preview",
        "Lcom/gunes/tv/BackupPreviewResult;",
        "showRestoreModePromptForWifiBackup",
        "password",
        "executeWifiBackupRestore",
        "sections",
        "",
        "Lcom/gunes/tv/BackupSection;",
        "restoreMode",
        "Lcom/gunes/tv/RestoreMode;",
        "importM3uFromFile",
        "customTitle",
        "installApkFile",
        "playVideoFile",
        "openGenericFile",
        "showUrlInputDialog",
        "createAndSelectUrlPayloadFile",
        "url",
        "listName",
        "handleIncomingUrlPayload",
        "importUrlLinkToApp",
        "formatSize",
        "bytes",
        "",
        "onDestroyView",
        "showLargeFileCloudConfirmDialog",
        "codeInput",
        "customFileName",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final backupManager$delegate:Lkotlin/Lazy;

.field private btnModeReceive:Lcom/google/android/material/button/MaterialButton;

.field private btnModeSend:Lcom/google/android/material/button/MaterialButton;

.field private btnPickBackup:Landroid/widget/Button;

.field private btnPickFile:Landroid/widget/Button;

.field private btnPickM3u:Landroid/widget/Button;

.field private btnPickUrl:Landroid/widget/Button;

.field private btnSendManualIp:Landroid/widget/Button;

.field private btnSendRemoteCode:Landroid/widget/Button;

.field private containerReceiveMode:Landroid/view/View;

.field private containerSendMode:Landroid/view/View;

.field private containerTransferProgress:Landroid/view/View;

.field private final discoveredDevicesList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/DiscoveredDevice;",
            ">;"
        }
    .end annotation
.end field

.field private etManualIp:Landroid/widget/EditText;

.field private etRemoteCode:Landroid/widget/EditText;

.field private llDiscoveredDevices:Landroid/widget/LinearLayout;

.field private pbTransfer:Landroid/widget/ProgressBar;

.field private final pickFileLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private selectedFileNameCustom:Ljava/lang/String;

.field private selectedFileToSend:Ljava/io/File;

.field private transferManager:Lcom/gunes/tv/WifiTransferManager;

.field private tvLocalWebUrl:Landroid/widget/TextView;

.field private tvPairingCode:Landroid/widget/TextView;

.field private tvProgressFilename:Landroid/widget/TextView;

.field private tvProgressPercent:Landroid/widget/TextView;

.field private tvProgressSpeed:Landroid/widget/TextView;

.field private tvReceiveStatus:Landroid/widget/TextView;

.field private tvSearchingDevices:Landroid/widget/TextView;

.field private tvSelectedFileInfo:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$31FTuZqz48vSJktwrY055F07z3I(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/WifiTransferDialog;->onTransferCompleted$lambda$1(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$5bBKTThtM1uEtuZr2JCnU6QZCrY(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$1(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7dmzKWKvKMHhCyqcgssbubaDPUg(Lcom/gunes/tv/WifiTransferDialog;Landroid/net/Uri;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->pickFileLauncher$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9DpaZdOW7HdP4ASVDBYvVew1gOw(Lcom/gunes/tv/WifiTransferDialog;)Lcom/gunes/tv/AppBackupManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/WifiTransferDialog;->backupManager_delegate$lambda$0(Lcom/gunes/tv/WifiTransferDialog;)Lcom/gunes/tv/AppBackupManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BnkYVHC_-7YOA6AjwoyjfGjod8g(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->onTransferCompleted$lambda$2(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IDs3t8jI7KxxJqrsyNERZIyxwCk(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->onIncomingTransferRequest$lambda$1(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IXZjXjAJflGmD_yI48MVIllCi8o(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->onTransferCompleted$lambda$5(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$I_fv6frFRroj1DfhKRzixPaSuo0(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$6(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LCbSO2y3O4EJm7X2WOmwrIGBLuA(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/WifiTransferDialog;->showRestoreModePromptForWifiBackup$lambda$1(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$PRhkPEdl2yu1y-d0eMU0uleIe2g(Lcom/gunes/tv/WifiTransferDialog;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/WifiTransferDialog;->handleIncomingUrlPayload$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$S67ejjFFLgVq9HxyprgzFCnNays(Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/WifiTransferDialog;->showPasswordPromptForWifiBackup$lambda$2(Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$SA-tG4RiUahuR9qfFWUMw4fgfmo(Lcom/gunes/tv/DiscoveredDevice;Lcom/gunes/tv/DiscoveredDevice;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->onDeviceLost$lambda$0(Lcom/gunes/tv/DiscoveredDevice;Lcom/gunes/tv/DiscoveredDevice;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Tldr7gtDbMkEWa8eThvH7cLDZgY(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$3(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$USgqjcJHaAaKClRmKChfnGhDsVM(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->onTransferCompleted$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$dGjlMjkhC5fuGbrfo5pw8udXN_I(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->onTransferCompleted$lambda$6(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ebmNxwn8rUBY0gWu_swKKkXXAh4(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$4(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gVvPWbAffZ7rSBI3XtPfyPQ4hJY(Landroid/widget/RadioGroup;[Ljava/lang/String;Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/WifiTransferDialog;->showLargeFileCloudConfirmDialog$lambda$3(Landroid/widget/RadioGroup;[Ljava/lang/String;Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hwcNDRK7NS5T2s7n9fkcO7IhpsU(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->onTransferCompleted$lambda$3(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$iPDdmFViFUcBssCb8jR_MZP2Kdc(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$7(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$li267j_duMqFLpHojNQKShaLDdg(Lcom/gunes/tv/WifiTransferDialog;Lcom/gunes/tv/DiscoveredDevice;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->updateDiscoveredDevicesUI$lambda$0$1(Lcom/gunes/tv/WifiTransferDialog;Lcom/gunes/tv/DiscoveredDevice;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$loVKYN0pxpQveBTzys0hqTLpNMs(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->onCreateView$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mKImHIP8dPoE0w3IgMTkM8d6MEQ(Landroid/content/Context;Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->showLargeFileCloudConfirmDialog$lambda$4(Landroid/content/Context;Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$n7iknWG6oqeZcFlHRwHxYLxTiPI(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$5(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pTTYS6WnigZvEhZheD7dgghHwKc(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qA4GGhTYB0RV-yKVSgTYKGdfVtw(Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->showRestoreModePromptForWifiBackup$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$veO0W6oMglZSzbbLBYYnZMrySJ8(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->onTransferCompleted$lambda$4(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$wlbnA4rkpPFOpyVtsd0h_8-qnjA(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners$lambda$2(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$x16rEt9zpEYNbJ5UL0BcyEdL_44(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->onIncomingTransferRequest$lambda$0(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$zRoYysNwbfSuNxkI2eRrEdY2y64(Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/WifiTransferDialog;->showUrlInputDialog$lambda$5(Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    .line 32
    new-instance v0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->backupManager$delegate:Lkotlin/Lazy;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->discoveredDevicesList:Ljava/util/List;

    .line 65
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/WifiTransferDialog;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string/jumbo v1, "registerForActivityResult(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->pickFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$formatSize(Lcom/gunes/tv/WifiTransferDialog;J)Ljava/lang/String;
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->formatSize(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getBackupManager(Lcom/gunes/tv/WifiTransferDialog;)Lcom/gunes/tv/AppBackupManager;
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferDialog;->getBackupManager()Lcom/gunes/tv/AppBackupManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContainerTransferProgress$p(Lcom/gunes/tv/WifiTransferDialog;)Landroid/view/View;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTvSelectedFileInfo$p(Lcom/gunes/tv/WifiTransferDialog;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvSelectedFileInfo:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$setSelectedFileNameCustom$p(Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setSelectedFileToSend$p(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileToSend:Ljava/io/File;

    return-void
.end method

.method public static final synthetic access$showPasswordPromptForWifiBackup(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->showPasswordPromptForWifiBackup(Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;)V

    return-void
.end method

.method public static final synthetic access$showRestoreModePromptForWifiBackup(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/WifiTransferDialog;->showRestoreModePromptForWifiBackup(Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;)V

    return-void
.end method

.method private static final backupManager_delegate$lambda$0(Lcom/gunes/tv/WifiTransferDialog;)Lcom/gunes/tv/AppBackupManager;
    .locals 2

    .line 32
    new-instance v0, Lcom/gunes/tv/AppBackupManager;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lcom/gunes/tv/AppBackupManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private final createAndSelectUrlPayloadFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 728
    const-string v0, "playlist_link.url"

    .line 0
    const-string/jumbo v1, "\ud83d\udd17 Se\u00e7ilen Link: \""

    .line 729
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 730
    const-string/jumbo v3, "type"

    const-string v4, "URL"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 731
    const-string/jumbo v3, "url"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 732
    const-string v3, "listName"

    invoke-virtual {v2, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 734
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v4, 0x2

    .line 735
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v5, "toString(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    invoke-static {v3, v2, v5, v4, v5}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 737
    iput-object v3, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileToSend:Ljava/io/File;

    .line 738
    iput-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    .line 739
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvSelectedFileInfo:Landroid/widget/TextView;

    if-nez v0, :cond_0

    const-string/jumbo v0, "tvSelectedFileInfo"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v5, v0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\"\n("

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 741
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Link haz\u0131rlama hatas\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final executeWifiBackupRestore(Ljava/io/File;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;",
            "Lcom/gunes/tv/RestoreMode;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 558
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "containerTransferProgress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 559
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressFilename:Landroid/widget/TextView;

    if-nez v0, :cond_1

    const-string/jumbo v0, "tvProgressFilename"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    const-string v0, "Yedek y\u00fckleniyor..."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 560
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1;

    const/4 v9, 0x0

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/WifiTransferDialog$executeWifiBackupRestore$1;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final formatSize(J)Ljava/lang/String;
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    .line 788
    const-string p1, "0 B"

    return-object p1

    .line 789
    :cond_0
    const-string v0, "MB"

    const-string v1, "GB"

    const-string v2, "B"

    const-string v3, "KB"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    long-to-double p1, p1

    .line 790
    invoke-static {p1, p2}, Ljava/lang/Math;->log10(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x4090000000000000L    # 1024.0

    invoke-static {v3, v4}, Ljava/lang/Math;->log10(D)D

    move-result-wide v5

    div-double/2addr v1, v5

    double-to-int v1, v1

    .line 791
    sget-object v2, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-double v5, v1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    div-double/2addr p1, v3

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    aget-object p2, v0, v1

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x2

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.2f %s"

    invoke-static {v2, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "format(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final generateAndSelectBackupFile()V
    .locals 7

    .line 263
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/gunes/tv/WifiTransferDialog$generateAndSelectBackupFile$1;-><init>(Lcom/gunes/tv/WifiTransferDialog;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getBackupManager()Lcom/gunes/tv/AppBackupManager;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->backupManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/AppBackupManager;

    return-object v0
.end method

.method private final handleIncomingUrlPayload(Ljava/io/File;)V
    .locals 9

    .line 746
    const-string v0, "optString(...)"

    .line 0
    const-string v1, "Al\u0131c\u0131 cihaz\u0131n\u0131za yeni bir liste linki ula\u015ft\u0131:\n\n\ud83d\udccc \'"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 747
    :try_start_0
    invoke-static {p1, v4, v2, v4}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 748
    new-instance v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 749
    new-instance v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const-string v6, "Gelen Kanal Listesi"

    iput-object v6, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 751
    move-object v6, p1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "{"

    const/4 v8, 0x2

    invoke-static {v6, v7, v3, v8, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 752
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 753
    const-string/jumbo p1, "url"

    iget-object v7, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, p1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 754
    const-string p1, "listName"

    iget-object v7, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, p1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 757
    :cond_0
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 758
    const-string/jumbo v0, "\ud83d\udd17 Kanal Listesi Linki Al\u0131nd\u0131!"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 759
    iget-object v0, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    iget-object v6, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\'\n\ud83c\udf10 "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\n\nKanal listenize eklenmesini ister misiniz?"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 760
    const-string v0, "Kanal Listenize Ekle"

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v2, v5}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/WifiTransferDialog;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 763
    const-string/jumbo v0, "\u0130ptal"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 764
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 766
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Link i\u015fleme hatas\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final handleIncomingUrlPayload$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 761
    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p2, p2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->importUrlLinkToApp(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final handlePickedUri(Landroid/net/Uri;)V
    .locals 7

    .line 284
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferDialog$handlePickedUri$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/WifiTransferDialog$handlePickedUri$1;-><init>(Lcom/gunes/tv/WifiTransferDialog;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final importM3uFromFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 589
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/gunes/tv/MainActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 590
    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 591
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const-string v2, "audio/x-mpegurl"

    invoke-virtual {v1, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 592
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_1

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 593
    :cond_0
    const-string p1, "custom_title"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 596
    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, Lcom/gunes/tv/WifiTransferDialog;->startActivity(Landroid/content/Intent;)V

    .line 597
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "Kanal listesi aktar\u0131l\u0131yor..."

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 599
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Liste a\u00e7ma hatas\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic importM3uFromFile$default(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 587
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->importM3uFromFile(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private final importUrlLinkToApp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 772
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "parse(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->unwrapAndSanitizeUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p1

    .line 773
    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/gunes/tv/MainActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 774
    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 775
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 776
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_1

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 777
    :cond_0
    const-string p1, "custom_title"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 780
    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, Lcom/gunes/tv/WifiTransferDialog;->startActivity(Landroid/content/Intent;)V

    .line 781
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "Kanal listesi aktar\u0131l\u0131yor..."

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 783
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Link y\u00fckleme hatas\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic importUrlLinkToApp$default(Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 770
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->importUrlLinkToApp(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final installApkFile(Ljava/io/File;)V
    .locals 3

    .line 605
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".fileprovider"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 606
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 608
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 609
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x10000001

    .line 610
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 612
    invoke-virtual {p0, v0}, Lcom/gunes/tv/WifiTransferDialog;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 614
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "APK y\u00fckleme ba\u015flat\u0131lamad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final onCreateView$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    .line 114
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->dismiss()V

    return-void
.end method

.method private static final onDeviceLost$lambda$0(Lcom/gunes/tv/DiscoveredDevice;Lcom/gunes/tv/DiscoveredDevice;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 378
    invoke-virtual {p1}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final onIncomingTransferRequest$lambda$0(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x1

    .line 392
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onIncomingTransferRequest$lambda$1(Lkotlin/jvm/functions/Function1;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x0

    .line 393
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onTransferCompleted$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 439
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->restoreBackupFromFile(Ljava/io/File;)V

    return-void
.end method

.method private static final onTransferCompleted$lambda$1(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 444
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->importM3uFromFile(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static final onTransferCompleted$lambda$2(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 449
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->installApkFile(Ljava/io/File;)V

    return-void
.end method

.method private static final onTransferCompleted$lambda$3(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 454
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->openGenericFile(Ljava/io/File;)V

    return-void
.end method

.method private static final onTransferCompleted$lambda$4(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 459
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->playVideoFile(Ljava/io/File;)V

    return-void
.end method

.method private static final onTransferCompleted$lambda$5(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 462
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->openGenericFile(Ljava/io/File;)V

    return-void
.end method

.method private static final onTransferCompleted$lambda$6(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 467
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->openGenericFile(Ljava/io/File;)V

    return-void
.end method

.method private final openGenericFile(Ljava/io/File;)V
    .locals 5

    .line 639
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 640
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 638
    invoke-static {v0, v1, v2, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 646
    :catch_0
    :try_start_1
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".fileprovider"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 647
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 649
    invoke-static {p1}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 650
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    .line 651
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string/jumbo v1, "webp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :sswitch_1
    const-string/jumbo v1, "webm"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "jpeg"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :sswitch_3
    const-string v1, "heic"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :sswitch_4
    const-string v1, "flac"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :sswitch_5
    const-string/jumbo v1, "wav"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :sswitch_6
    const-string/jumbo v1, "txt"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    :sswitch_7
    const-string v1, "png"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :sswitch_8
    const-string v1, "pdf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 655
    :cond_0
    const-string v1, "application/pdf"

    goto/16 :goto_1

    .line 651
    :sswitch_9
    const-string v1, "ogg"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :sswitch_a
    const-string v1, "mov"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :sswitch_b
    const-string v1, "mp4"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :sswitch_c
    const-string v1, "mp3"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :sswitch_d
    const-string v1, "mkv"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :sswitch_e
    const-string v1, "log"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    .line 657
    :cond_1
    const-string/jumbo v1, "text/plain"

    goto/16 :goto_1

    .line 651
    :sswitch_f
    const-string v1, "m4v"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :sswitch_10
    const-string v1, "m4a"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :sswitch_11
    const-string v1, "jpg"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :sswitch_12
    const-string v1, "gif"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :sswitch_13
    const-string v1, "bmp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 652
    :cond_2
    const-string v1, "image/*"

    goto :goto_1

    .line 651
    :sswitch_14
    const-string v1, "avi"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :sswitch_15
    const-string v1, "apk"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 656
    :cond_3
    const-string v1, "application/vnd.android.package-archive"

    goto :goto_1

    .line 651
    :sswitch_16
    const-string v1, "aac"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 654
    :cond_4
    const-string v1, "audio/*"

    goto :goto_1

    .line 651
    :sswitch_17
    const-string/jumbo v1, "ts"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    .line 653
    :cond_5
    const-string/jumbo v1, "video/*"

    goto :goto_1

    .line 658
    :goto_0
    const-string v1, "*/*"

    .line 661
    :cond_6
    :goto_1
    new-instance p1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 662
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 663
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    .line 664
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 668
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x10000

    invoke-virtual {v2, p1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    const-string/jumbo v3, "queryIntentActivities(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 672
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 673
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 674
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v3, v0, v1}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    goto :goto_2

    .line 677
    :cond_7
    const-string v0, "Dosyay\u0131 A\u00e7"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 678
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 680
    invoke-virtual {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 682
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Dosya a\u00e7\u0131lamad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xe7f -> :sswitch_17
        0x17843 -> :sswitch_16
        0x17a1c -> :sswitch_15
        0x17ad4 -> :sswitch_14
        0x17d85 -> :sswitch_13
        0x18fc4 -> :sswitch_12
        0x19be1 -> :sswitch_11
        0x19fda -> :sswitch_10
        0x19fef -> :sswitch_f
        0x1a344 -> :sswitch_e
        0x1a698 -> :sswitch_d
        0x1a6f0 -> :sswitch_c
        0x1a6f1 -> :sswitch_b
        0x1a714 -> :sswitch_a
        0x1ad8f -> :sswitch_9
        0x1b0f2 -> :sswitch_8
        0x1b229 -> :sswitch_7
        0x1c270 -> :sswitch_6
        0x1caec -> :sswitch_5
        0x2fff68 -> :sswitch_4
        0x30ced7 -> :sswitch_3
        0x31e068 -> :sswitch_2
        0x379f99 -> :sswitch_1
        0x379f9c -> :sswitch_0
    .end sparse-switch
.end method

.method private static final pickFileLauncher$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/net/Uri;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 67
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->handlePickedUri(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method private final playVideoFile(Ljava/io/File;)V
    .locals 3

    .line 620
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".fileprovider"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 621
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 623
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/gunes/tv/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 624
    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 625
    const-string/jumbo v1, "video/*"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 626
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 628
    invoke-virtual {p0, v0}, Lcom/gunes/tv/WifiTransferDialog;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 630
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Video oynat\u0131lamad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final restoreBackupFromFile(Ljava/io/File;)V
    .locals 7

    .line 489
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferDialog$restoreBackupFromFile$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/WifiTransferDialog$restoreBackupFromFile$1;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final setupClickListeners()V
    .locals 3

    .line 141
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeReceive:Lcom/google/android/material/button/MaterialButton;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "btnModeReceive"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v0, v2}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeSend:Lcom/google/android/material/button/MaterialButton;

    if-nez v0, :cond_1

    const-string v0, "btnModeSend"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v0, v2}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickFile:Landroid/widget/Button;

    if-nez v0, :cond_2

    const-string v0, "btnPickFile"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickM3u:Landroid/widget/Button;

    if-nez v0, :cond_3

    const-string v0, "btnPickM3u"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_3
    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickBackup:Landroid/widget/Button;

    if-nez v0, :cond_4

    const-string v0, "btnPickBackup"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_4
    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickUrl:Landroid/widget/Button;

    if-nez v0, :cond_5

    const-string v0, "btnPickUrl"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_5
    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnSendManualIp:Landroid/widget/Button;

    if-nez v0, :cond_6

    const-string v0, "btnSendManualIp"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_6
    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->btnSendRemoteCode:Landroid/widget/Button;

    if-nez v0, :cond_7

    const-string v0, "btnSendRemoteCode"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupClickListeners$lambda$0(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 141
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->switchMode(Z)V

    return-void
.end method

.method private static final setupClickListeners$lambda$1(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 142
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->switchMode(Z)V

    return-void
.end method

.method private static final setupClickListeners$lambda$2(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    .line 145
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferDialog;->pickFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const-string p1, "*/*"

    invoke-virtual {p0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method private static final setupClickListeners$lambda$3(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    .line 149
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferDialog;->pickFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const-string p1, "*/*"

    invoke-virtual {p0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method private static final setupClickListeners$lambda$4(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    .line 153
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferDialog;->generateAndSelectBackupFile()V

    return-void
.end method

.method private static final setupClickListeners$lambda$5(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 0

    .line 157
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferDialog;->showUrlInputDialog()V

    return-void
.end method

.method private static final setupClickListeners$lambda$6(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 12

    .line 161
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->etManualIp:Landroid/widget/EditText;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p1, "etManualIp"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 162
    iget-object v4, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileToSend:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v4, :cond_9

    .line 163
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_2

    .line 167
    :cond_1
    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 168
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "L\u00fctfen hedef cihaz IP adresini girin"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 172
    :cond_2
    const-string v2, "http://"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p1, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "https://"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p1, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 174
    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    const-string v2, ":"

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v6, 0x2

    invoke-static {v5, v3, v1, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    const/16 v11, 0x22b8

    if-eqz v3, :cond_3

    .line 175
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 176
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 177
    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_4

    invoke-static {p1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    move v11, p1

    goto :goto_0

    :cond_3
    move-object v2, p1

    :cond_4
    :goto_0
    move v3, v11

    .line 180
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    if-nez p1, :cond_5

    const-string p1, "containerTransferProgress"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_5
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 181
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressFilename:Landroid/widget/TextView;

    if-nez p1, :cond_6

    const-string/jumbo p1, "tvProgressFilename"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    if-nez v1, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "G\u00f6nderiliyor: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez p1, :cond_8

    const-string/jumbo p1, "transferManager"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v0

    goto :goto_1

    :cond_8
    move-object v1, p1

    .line 186
    :goto_1
    iget-object v5, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v6, 0x0

    .line 182
    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/WifiTransferManager;->sendFileToDevice$default(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;ILjava/io/File;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 164
    :cond_9
    :goto_2
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "L\u00fctfen \u00f6nce g\u00f6nderilecek bir dosya se\u00e7in"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupClickListeners$lambda$7(Lcom/gunes/tv/WifiTransferDialog;Landroid/view/View;)V
    .locals 7

    .line 191
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->etRemoteCode:Landroid/widget/EditText;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p1, "etRemoteCode"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 192
    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileToSend:Ljava/io/File;

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    .line 193
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_2

    .line 197
    :cond_1
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 198
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "L\u00fctfen al\u0131c\u0131 cihazdaki 6 haneli e\u015fle\u015fme kodunu girin"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 203
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "playlist_link.url"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {v1}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "url"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    .line 204
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0xa00000

    cmp-long v3, v3, v5

    if-lez v3, :cond_4

    .line 205
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    invoke-direct {p0, p1, v1, v0}, Lcom/gunes/tv/WifiTransferDialog;->showLargeFileCloudConfirmDialog(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 207
    :cond_4
    :goto_0
    iget-object v3, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    if-nez v3, :cond_5

    const-string v3, "containerTransferProgress"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v0

    :cond_5
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 208
    iget-object v2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressFilename:Landroid/widget/TextView;

    if-nez v2, :cond_6

    const-string/jumbo v2, "tvProgressFilename"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Uzaktan G\u00f6nderiliyor ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")..."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v2, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez v2, :cond_7

    const-string/jumbo v2, "transferManager"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    move-object v0, v2

    .line 212
    :goto_1
    iget-object p0, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    .line 213
    const-string v2, "gofile"

    .line 209
    invoke-virtual {v0, p1, v1, p0, v2}, Lcom/gunes/tv/WifiTransferManager;->sendRemoteFileWithCode(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 194
    :cond_8
    :goto_2
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "L\u00fctfen \u00f6nce g\u00f6nderilecek bir dosya se\u00e7in"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final showLargeFileCloudConfirmDialog(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V
    .locals 14

    .line 804
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 805
    const-string v1, "litterbox"

    const-string/jumbo v2, "tmpfiles"

    const-string v3, "gofile"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v6

    .line 807
    sget v1, Lcom/gunes/tv/R$string;->cloud_server_gofile:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 808
    sget v2, Lcom/gunes/tv/R$string;->cloud_server_litterbox:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 809
    sget v3, Lcom/gunes/tv/R$string;->cloud_server_tmpfiles:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 812
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 813
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x12

    int-to-float v4, v4

    .line 814
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 815
    div-int/lit8 v5, v4, 0x2

    div-int/lit8 v7, v4, 0x4

    invoke-virtual {v2, v4, v5, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 818
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 819
    sget v5, Lcom/gunes/tv/R$string;->cloud_large_file_desc:I

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-direct {p0, v7, v8}, Lcom/gunes/tv/WifiTransferDialog;->formatSize(J)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v5, v7}, Lcom/gunes/tv/WifiTransferDialog;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0x342a1f

    .line 820
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 821
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0xc

    int-to-float v5, v5

    .line 822
    invoke-virtual {v4}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v5, v7

    float-to-int v5, v5

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v7, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 824
    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 826
    new-instance v5, Landroid/widget/RadioGroup;

    invoke-direct {v5, v0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    move v4, v7

    move v8, v4

    :goto_0
    const/4 v9, 0x3

    if-ge v4, v9, :cond_1

    .line 873
    aget-object v9, v1, v4

    add-int/lit8 v10, v8, 0x1

    .line 828
    new-instance v11, Landroid/widget/RadioButton;

    invoke-direct {v11, v0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 829
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/widget/RadioButton;->setId(I)V

    .line 830
    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v11, v9}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const/4 v9, -0x1

    .line 831
    invoke-virtual {v11, v9}, Landroid/widget/RadioButton;->setTextColor(I)V

    const/high16 v9, 0x41580000    # 13.5f

    .line 832
    invoke-virtual {v11, v9}, Landroid/widget/RadioButton;->setTextSize(F)V

    if-nez v8, :cond_0

    move v8, v3

    goto :goto_1

    :cond_0
    move v8, v7

    .line 833
    :goto_1
    invoke-virtual {v11, v8}, Landroid/widget/RadioButton;->setChecked(Z)V

    const/16 v8, 0x8

    int-to-float v8, v8

    .line 834
    invoke-virtual {v11}, Landroid/widget/RadioButton;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v8, v9

    float-to-int v8, v8

    const/4 v9, 0x6

    int-to-float v9, v9

    invoke-virtual {v11}, Landroid/widget/RadioButton;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v12, v9

    float-to-int v12, v12

    invoke-virtual {v11}, Landroid/widget/RadioButton;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v13

    iget v13, v13, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v9, v13

    float-to-int v9, v9

    invoke-virtual {v11, v8, v12, v7, v9}, Landroid/widget/RadioButton;->setPadding(IIII)V

    .line 836
    check-cast v11, Landroid/view/View;

    invoke-virtual {v5, v11}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    move v8, v10

    goto :goto_0

    .line 838
    :cond_1
    move-object v1, v5

    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 840
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 841
    sget v3, Lcom/gunes/tv/R$string;->cloud_large_file_title:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 842
    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 843
    sget v2, Lcom/gunes/tv/R$string;->cloud_confirm_send:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v4, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;

    move-object v7, p0

    move-object v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    invoke-direct/range {v4 .. v10}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;-><init>(Landroid/widget/RadioGroup;[Ljava/lang/String;Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 857
    sget v2, Lcom/gunes/tv/R$string;->cloud_cancel_wifi:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda19;

    invoke-direct {v3, v0, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda19;-><init>(Landroid/content/Context;Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 864
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showLargeFileCloudConfirmDialog$lambda$3(Landroid/widget/RadioGroup;[Ljava/lang/String;Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 3

    .line 844
    invoke-virtual {p0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p6

    .line 845
    invoke-virtual {p0}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result p7

    const/4 v0, 0x0

    invoke-static {v0, p7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p7

    check-cast p7, Ljava/lang/Iterable;

    .line 876
    invoke-interface {p7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p7

    move v1, v0

    :goto_0
    invoke-interface {p7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v2, p7

    check-cast v2, Lkotlin/collections/IntIterator;

    invoke-virtual {v2}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v2

    if-gez v1, :cond_0

    .line 877
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .line 845
    :cond_0
    invoke-virtual {p0, v2}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v2

    if-ne v2, p6, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    :goto_1
    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    .line 846
    aget-object p0, p1, p0

    .line 848
    iget-object p1, p2, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    const/4 p6, 0x0

    if-nez p1, :cond_3

    const-string p1, "containerTransferProgress"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, p6

    :cond_3
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 849
    iget-object p1, p2, Lcom/gunes/tv/WifiTransferDialog;->tvProgressFilename:Landroid/widget/TextView;

    if-nez p1, :cond_4

    const-string/jumbo p1, "tvProgressFilename"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, p6

    :cond_4
    sget p7, Lcom/gunes/tv/R$string;->cloud_uploading_to:I

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, p7, v0}, Lcom/gunes/tv/WifiTransferDialog;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p7

    check-cast p7, Ljava/lang/CharSequence;

    invoke-virtual {p1, p7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 850
    iget-object p1, p2, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez p1, :cond_5

    const-string/jumbo p1, "transferManager"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object p6, p1

    :goto_2
    invoke-virtual {p6, p3, p4, p5, p0}, Lcom/gunes/tv/WifiTransferManager;->sendRemoteFileWithCode(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static final showLargeFileCloudConfirmDialog$lambda$4(Landroid/content/Context;Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 860
    sget p2, Lcom/gunes/tv/R$string;->cloud_cancel_hint:I

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x1

    .line 858
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 862
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final showPasswordPromptForWifiBackup(Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;)V
    .locals 5

    .line 508
    new-instance v0, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x81

    .line 509
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 510
    const-string v1, "Parola"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 512
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 513
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x18

    const/16 v3, 0x10

    const/16 v4, 0x30

    .line 514
    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 515
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 517
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 518
    const-string v3, "Yedek Parolas\u0131 Gerekli"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 519
    const-string v3, "Bu yedek parola ile korunmaktad\u0131r. L\u00fctfen parolan\u0131z\u0131 girin:"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 520
    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 521
    const-string v2, "Devam"

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, p0, p1, p2}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda0;-><init>(Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;)V

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 529
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 530
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showPasswordPromptForWifiBackup$lambda$2(Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 522
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 523
    :goto_0
    move-object p4, p0

    check-cast p4, Ljava/lang/CharSequence;

    if-eqz p4, :cond_2

    invoke-static {p4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_1

    goto :goto_1

    .line 526
    :cond_1
    invoke-direct {p1, p2, p3, p0}, Lcom/gunes/tv/WifiTransferDialog;->showRestoreModePromptForWifiBackup(Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;)V

    return-void

    .line 524
    :cond_2
    :goto_1
    invoke-virtual {p1}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Parola bo\u015f b\u0131rak\u0131lamaz"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final showRestoreModePromptForWifiBackup(Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;)V
    .locals 8

    .line 535
    const-string v0, "Mevcut Verilerle Birle\u015ftir (Tavsiye Edilen)\nMevcut listelerinizi korur, yedekten gelenleri ekler."

    .line 536
    const-string/jumbo v1, "\u00dczerine Yaz (Temiz Kurulum)\nMevcut verileri siler ve yede\u011fi y\u00fckler."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 538
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 539
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 540
    const-string v3, "Geri Y\u00fckleme Y\u00f6ntemi"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 541
    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda14;

    invoke-direct {v3, v2}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda14;-><init>(Lkotlin/jvm/internal/Ref$IntRef;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 544
    const-string v1, "Y\u00fckle"

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    new-instance v1, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;)V

    invoke-virtual {v0, v7, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 548
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 549
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showRestoreModePromptForWifiBackup$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 542
    iput p2, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    return-void
.end method

.method private static final showRestoreModePromptForWifiBackup$lambda$1(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 545
    iget p0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-nez p0, :cond_0

    sget-object p0, Lcom/gunes/tv/RestoreMode;->MERGE:Lcom/gunes/tv/RestoreMode;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/gunes/tv/RestoreMode;->OVERWRITE:Lcom/gunes/tv/RestoreMode;

    .line 546
    :goto_0
    invoke-virtual {p3}, Lcom/gunes/tv/BackupPreviewResult;->getAvailableSections()Ljava/util/Set;

    move-result-object p3

    invoke-direct {p1, p2, p3, p0, p4}, Lcom/gunes/tv/WifiTransferDialog;->executeWifiBackupRestore(Ljava/io/File;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;)V

    return-void
.end method

.method private final showUrlInputDialog()V
    .locals 10

    .line 687
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 688
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 689
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x28

    const/16 v4, 0x14

    .line 690
    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 693
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 694
    sget v5, Lcom/gunes/tv/R$string;->wifi_transfer_url_dialog_hint:I

    invoke-virtual {p0, v5}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v5, 0x10

    .line 695
    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setInputType(I)V

    .line 696
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 699
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 700
    const-string v6, "Liste Ad\u0131 (Opsiyonel - \u00d6rn: Spor Kanallar\u0131)"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 701
    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 702
    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 705
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "M3U veya JSON Liste Web Ba\u011flant\u0131s\u0131 (URL):"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, 0x0

    const/16 v7, 0xa

    invoke-virtual {v2, v6, v6, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v8, -0x1

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 706
    move-object v2, v3

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 707
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "Liste \u0130smi:"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v6, v4, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 708
    move-object v2, v5

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 710
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 711
    sget v4, Lcom/gunes/tv/R$string;->wifi_transfer_url_dialog_title:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 712
    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 713
    const-string v2, "Tamam (Se\u00e7)"

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v4, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda16;

    invoke-direct {v4, v3, v0, v5, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda16;-><init>(Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {v1, v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 723
    const-string/jumbo v1, "\u0130ptal"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 724
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showUrlInputDialog$lambda$5(Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/EditText;Lcom/gunes/tv/WifiTransferDialog;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 714
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 715
    move-object p4, p0

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 716
    const-string p0, "L\u00fctfen ge\u00e7erli bir URL adresi girin"

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 720
    :cond_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p1, "Web Kanal Listesi"

    :cond_1
    check-cast p1, Ljava/lang/String;

    .line 721
    invoke-direct {p3, p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->createAndSelectUrlPayloadFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final switchMode(Z)V
    .locals 10

    .line 220
    const-string v0, "btnModeSend"

    const/high16 v1, 0x3f800000    # 1.0f

    const-string v2, "btnModeReceive"

    const v3, 0x3f19999a    # 0.6f

    const-string v4, "containerSendMode"

    const-string v5, "containerReceiveMode"

    const/4 v6, 0x0

    const/16 v7, 0x8

    const-string/jumbo v8, "transferManager"

    const/4 v9, 0x0

    if-eqz p1, :cond_14

    .line 221
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->containerReceiveMode:Landroid/view/View;

    if-nez p1, :cond_0

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_0
    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 222
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->containerSendMode:Landroid/view/View;

    if-nez p1, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_1
    invoke-virtual {p1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 223
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    if-nez p1, :cond_2

    const-string p1, "containerTransferProgress"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_2
    invoke-virtual {p1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 225
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeReceive:Lcom/google/android/material/button/MaterialButton;

    if-nez p1, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_3
    invoke-virtual {p1, v1}, Lcom/google/android/material/button/MaterialButton;->setAlpha(F)V

    .line 226
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeSend:Lcom/google/android/material/button/MaterialButton;

    if-nez p1, :cond_4

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_4
    invoke-virtual {p1, v3}, Lcom/google/android/material/button/MaterialButton;->setAlpha(F)V

    .line 228
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez p1, :cond_5

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_5
    const/4 v0, 0x1

    invoke-static {p1, v6, v0, v9}, Lcom/gunes/tv/WifiTransferManager;->startReceiverMode$default(Lcom/gunes/tv/WifiTransferManager;IILjava/lang/Object;)Z

    move-result p1

    .line 229
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez v0, :cond_6

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v9

    :cond_6
    invoke-virtual {v0}, Lcom/gunes/tv/WifiTransferManager;->getLocalIpAddress()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    const-string v0, "IP Al\u0131namad\u0131"

    .line 231
    :cond_7
    sget-object v1, Lcom/gunes/tv/WifiTransferManager;->Companion:Lcom/gunes/tv/WifiTransferManager$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/WifiTransferManager$Companion;->isEmulator()Z

    move-result v1

    const-string/jumbo v2, "tvLocalWebUrl"

    const-string v3, "http://"

    if-eqz v1, :cond_9

    .line 232
    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvLocalWebUrl:Landroid/widget/TextView;

    if-nez v1, :cond_8

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v9

    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":8888\n(\ud83d\udda5\ufe0f Em\u00fclat\u00f6r Uyar\u0131s\u0131: PC IP\'si ile ba\u011flan\u0131n)"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 234
    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvLocalWebUrl:Landroid/widget/TextView;

    if-nez v1, :cond_a

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v9

    :cond_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":8888"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvPairingCode:Landroid/widget/TextView;

    if-nez v0, :cond_b

    const-string/jumbo v0, "tvPairingCode"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v9

    :cond_b
    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez v1, :cond_c

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v9

    :cond_c
    invoke-virtual {v1}, Lcom/gunes/tv/WifiTransferManager;->getPairingCode()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    const-string/jumbo v0, "tvReceiveStatus"

    if-eqz p1, :cond_11

    .line 239
    sget-object p1, Lcom/gunes/tv/WifiTransferManager;->Companion:Lcom/gunes/tv/WifiTransferManager$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/WifiTransferManager$Companion;->isEmulator()Z

    move-result p1

    if-eqz p1, :cond_e

    .line 240
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvReceiveStatus:Landroid/widget/TextView;

    if-nez p1, :cond_d

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_d
    sget v1, Lcom/gunes/tv/R$string;->wifi_transfer_receive_status_active_emulator:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 242
    :cond_e
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvReceiveStatus:Landroid/widget/TextView;

    if-nez p1, :cond_f

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_f
    sget v1, Lcom/gunes/tv/R$string;->wifi_transfer_receive_status_active:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvReceiveStatus:Landroid/widget/TextView;

    if-nez p1, :cond_10

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_10
    move-object v9, p1

    :goto_2
    const p1, -0xef467f

    invoke-virtual {v9, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    return-void

    .line 246
    :cond_11
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvReceiveStatus:Landroid/widget/TextView;

    if-nez p1, :cond_12

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_12
    sget v1, Lcom/gunes/tv/R$string;->wifi_transfer_receive_status_error:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/WifiTransferDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvReceiveStatus:Landroid/widget/TextView;

    if-nez p1, :cond_13

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_13
    move-object v9, p1

    :goto_3
    const p1, -0x10bbbc

    invoke-virtual {v9, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    return-void

    .line 250
    :cond_14
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->containerReceiveMode:Landroid/view/View;

    if-nez p1, :cond_15

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_15
    invoke-virtual {p1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 251
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->containerSendMode:Landroid/view/View;

    if-nez p1, :cond_16

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_16
    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 253
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeReceive:Lcom/google/android/material/button/MaterialButton;

    if-nez p1, :cond_17

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_17
    invoke-virtual {p1, v3}, Lcom/google/android/material/button/MaterialButton;->setAlpha(F)V

    .line 254
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeSend:Lcom/google/android/material/button/MaterialButton;

    if-nez p1, :cond_18

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v9

    :cond_18
    invoke-virtual {p1, v1}, Lcom/google/android/material/button/MaterialButton;->setAlpha(F)V

    .line 256
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->discoveredDevicesList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 257
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferDialog;->updateDiscoveredDevicesUI()V

    .line 258
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez p1, :cond_19

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_19
    move-object v9, p1

    :goto_4
    invoke-virtual {v9}, Lcom/gunes/tv/WifiTransferManager;->startSenderDiscovery()V

    return-void
.end method

.method private final updateDiscoveredDevicesUI()V
    .locals 11

    .line 317
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->llDiscoveredDevices:Landroid/widget/LinearLayout;

    const-string v1, "llDiscoveredDevices"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 319
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->discoveredDevicesList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 320
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvSearchingDevices:Landroid/widget/TextView;

    const-string/jumbo v3, "tvSearchingDevices"

    if-nez v0, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    const-string/jumbo v4, "\ud83d\udd0d Ayn\u0131 Wi-Fi a\u011f\u0131ndaki G\u00fcne\u015f TV al\u0131c\u0131 cihazlar\u0131 aran\u0131yor..."

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->llDiscoveredDevices:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog;->tvSearchingDevices:Landroid/widget/TextView;

    if-nez v1, :cond_3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v2, v1

    :goto_0
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 325
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->discoveredDevicesList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/DiscoveredDevice;

    .line 326
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 327
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x8

    .line 331
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 330
    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    .line 327
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    invoke-virtual {v3}, Lcom/gunes/tv/DiscoveredDevice;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/gunes/tv/DiscoveredDevice;->getPort()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "\ud83d\udcfa "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\nIP: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 334
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 335
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 336
    sget v5, Lcom/gunes/tv/R$drawable;->channel_card_selector:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/16 v5, 0x1c

    const/16 v6, 0x14

    .line 337
    invoke-virtual {v4, v5, v6, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v5, 0x1

    .line 338
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 339
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setClickable(Z)V

    .line 341
    new-instance v5, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0, v3}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/WifiTransferDialog;Lcom/gunes/tv/DiscoveredDevice;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 359
    iget-object v3, p0, Lcom/gunes/tv/WifiTransferDialog;->llDiscoveredDevices:Landroid/widget/LinearLayout;

    if-nez v3, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_5
    check-cast v4, Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_1

    :cond_6
    return-void
.end method

.method private static final updateDiscoveredDevicesUI$lambda$0$1(Lcom/gunes/tv/WifiTransferDialog;Lcom/gunes/tv/DiscoveredDevice;Landroid/view/View;)V
    .locals 8

    .line 342
    iget-object v3, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileToSend:Ljava/io/File;

    const/4 p2, 0x0

    if-eqz v3, :cond_5

    .line 343
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 348
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "containerTransferProgress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    invoke-virtual {v0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 349
    iget-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressFilename:Landroid/widget/TextView;

    if-nez p2, :cond_2

    const-string/jumbo p2, "tvProgressFilename"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v1

    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    if-nez v0, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "G\u00f6nderiliyor: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    iget-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez p2, :cond_4

    const-string/jumbo p2, "transferManager"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    goto :goto_0

    :cond_4
    move-object v0, p2

    .line 352
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object v1

    .line 353
    invoke-virtual {p1}, Lcom/gunes/tv/DiscoveredDevice;->getPort()I

    move-result v2

    .line 355
    iget-object v4, p0, Lcom/gunes/tv/WifiTransferDialog;->selectedFileNameCustom:Ljava/lang/String;

    const/16 v6, 0x10

    const/4 v7, 0x0

    const/4 v5, 0x0

    .line 351
    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/WifiTransferManager;->sendFileToDevice$default(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;ILjava/io/File;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 344
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "L\u00fctfen g\u00f6nderilecek bir dosya veya yedek se\u00e7in"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 72
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 73
    sget v0, Lcom/gunes/tv/R$style;->AppTheme:I

    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/WifiTransferDialog;->setStyle(II)V

    .line 74
    new-instance p1, Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Lcom/gunes/tv/WifiTransferManager;-><init>(Landroid/content/Context;)V

    .line 75
    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/WifiTransferListener;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/WifiTransferManager;->setListener(Lcom/gunes/tv/WifiTransferListener;)V

    .line 74
    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 2

    .line 124
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;

    move-result-object p1

    const-string v0, "onCreateDialog(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_0
    return-object p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    sget p3, Lcom/gunes/tv/R$layout;->dialog_wifi_transfer:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 86
    sget p2, Lcom/gunes/tv/R$id;->btn_mode_receive:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string p3, "findViewById(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/google/android/material/button/MaterialButton;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeReceive:Lcom/google/android/material/button/MaterialButton;

    .line 87
    sget p2, Lcom/gunes/tv/R$id;->btn_mode_send:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/google/android/material/button/MaterialButton;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnModeSend:Lcom/google/android/material/button/MaterialButton;

    .line 88
    sget p2, Lcom/gunes/tv/R$id;->container_receive_mode:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->containerReceiveMode:Landroid/view/View;

    .line 89
    sget p2, Lcom/gunes/tv/R$id;->container_send_mode:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->containerSendMode:Landroid/view/View;

    .line 90
    sget p2, Lcom/gunes/tv/R$id;->container_transfer_progress:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    .line 92
    sget p2, Lcom/gunes/tv/R$id;->tv_receive_status:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvReceiveStatus:Landroid/widget/TextView;

    .line 93
    sget p2, Lcom/gunes/tv/R$id;->tv_local_web_url:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvLocalWebUrl:Landroid/widget/TextView;

    .line 94
    sget p2, Lcom/gunes/tv/R$id;->tv_pairing_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvPairingCode:Landroid/widget/TextView;

    .line 96
    sget p2, Lcom/gunes/tv/R$id;->btn_pick_m3u:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickM3u:Landroid/widget/Button;

    .line 97
    sget p2, Lcom/gunes/tv/R$id;->btn_pick_backup:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickBackup:Landroid/widget/Button;

    .line 98
    sget p2, Lcom/gunes/tv/R$id;->btn_pick_file:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickFile:Landroid/widget/Button;

    .line 99
    sget p2, Lcom/gunes/tv/R$id;->btn_pick_url:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnPickUrl:Landroid/widget/Button;

    .line 100
    sget p2, Lcom/gunes/tv/R$id;->tv_selected_file_info:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvSelectedFileInfo:Landroid/widget/TextView;

    .line 101
    sget p2, Lcom/gunes/tv/R$id;->ll_discovered_devices:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->llDiscoveredDevices:Landroid/widget/LinearLayout;

    .line 102
    sget p2, Lcom/gunes/tv/R$id;->tv_searching_devices:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvSearchingDevices:Landroid/widget/TextView;

    .line 103
    sget p2, Lcom/gunes/tv/R$id;->et_manual_ip:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->etManualIp:Landroid/widget/EditText;

    .line 104
    sget p2, Lcom/gunes/tv/R$id;->btn_send_manual_ip:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnSendManualIp:Landroid/widget/Button;

    .line 105
    sget p2, Lcom/gunes/tv/R$id;->et_remote_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->etRemoteCode:Landroid/widget/EditText;

    .line 106
    sget p2, Lcom/gunes/tv/R$id;->btn_send_remote_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->btnSendRemoteCode:Landroid/widget/Button;

    .line 108
    sget p2, Lcom/gunes/tv/R$id;->tv_progress_filename:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressFilename:Landroid/widget/TextView;

    .line 109
    sget p2, Lcom/gunes/tv/R$id;->pb_transfer:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->pbTransfer:Landroid/widget/ProgressBar;

    .line 110
    sget p2, Lcom/gunes/tv/R$id;->tv_progress_percent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressPercent:Landroid/widget/TextView;

    .line 111
    sget p2, Lcom/gunes/tv/R$id;->tv_progress_speed:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressSpeed:Landroid/widget/TextView;

    .line 113
    sget p2, Lcom/gunes/tv/R$id;->btn_dialog_close:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda20;

    invoke-direct {p3, p0}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/WifiTransferDialog;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferDialog;->setupClickListeners()V

    const/4 p2, 0x1

    .line 118
    invoke-direct {p0, p2}, Lcom/gunes/tv/WifiTransferDialog;->switchMode(Z)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 795
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onDestroyView()V

    .line 796
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez v0, :cond_0

    const-string/jumbo v0, "transferManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/WifiTransferManager;->stopAll()V

    return-void
.end method

.method public onDeviceDiscovered(Lcom/gunes/tv/DiscoveredDevice;)V
    .locals 4

    const-string v0, "device"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 366
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    const/4 v1, 0x0

    const-string/jumbo v2, "transferManager"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/WifiTransferManager;->getLocalIpAddress()Ljava/lang/String;

    move-result-object v0

    .line 367
    iget-object v3, p0, Lcom/gunes/tv/WifiTransferDialog;->transferManager:Lcom/gunes/tv/WifiTransferManager;

    if-nez v3, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    invoke-virtual {v1}, Lcom/gunes/tv/WifiTransferManager;->getDeviceName()Ljava/lang/String;

    move-result-object v1

    .line 368
    invoke-virtual {p1}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object v0

    const-string v2, "127.0.0.1"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lcom/gunes/tv/DiscoveredDevice;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 371
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->discoveredDevicesList:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 868
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_3

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 869
    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/DiscoveredDevice;

    .line 371
    invoke-virtual {v1}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/DiscoveredDevice;->getIpAddress()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-void

    .line 372
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->discoveredDevicesList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferDialog;->updateDiscoveredDevicesUI()V

    :cond_6
    :goto_2
    return-void
.end method

.method public onDeviceLost(Lcom/gunes/tv/DiscoveredDevice;)V
    .locals 2

    const-string v0, "device"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 378
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->discoveredDevicesList:Ljava/util/List;

    new-instance v1, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda13;

    invoke-direct {v1, p1}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/DiscoveredDevice;)V

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 379
    invoke-direct {p0}, Lcom/gunes/tv/WifiTransferDialog;->updateDiscoveredDevicesUI()V

    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 3

    const-string v0, "errorMessage"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 482
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    if-nez v0, :cond_0

    const-string v0, "containerTransferProgress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 483
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Hata: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onIncomingTransferRequest(Lcom/gunes/tv/IncomingTransferRequest;Lkotlin/jvm/functions/Function1;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/IncomingTransferRequest;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "request"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDecision"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 386
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 387
    const-string/jumbo v1, "\ud83d\udce5 Gelen Transfer \u0130ste\u011fi"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 388
    invoke-virtual {p1}, Lcom/gunes/tv/IncomingTransferRequest;->getSenderName()Ljava/lang/String;

    move-result-object v1

    .line 389
    invoke-virtual {p1}, Lcom/gunes/tv/IncomingTransferRequest;->getFileName()Ljava/lang/String;

    move-result-object v2

    .line 390
    invoke-virtual {p1}, Lcom/gunes/tv/IncomingTransferRequest;->getFileSize()J

    move-result-wide v3

    invoke-direct {p0, v3, v4}, Lcom/gunes/tv/WifiTransferDialog;->formatSize(J)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " size bir dosya g\u00f6ndermek istiyor:\n\n\ud83d\udcc4 Dosya: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\ud83d\udcca Boyut: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\nKabul ediyor musunuz?"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 388
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 392
    const-string v0, "Kabul Et"

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda11;

    invoke-direct {v1, p2}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda11;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 393
    const-string v0, "Reddet"

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda21;

    invoke-direct {v1, p2}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda21;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    .line 394
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 395
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public onSendCompleted(Ljava/lang/String;)V
    .locals 3

    const-string v0, "fileName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 477
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    if-nez v0, :cond_0

    const-string v0, "containerTransferProgress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 478
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2705 \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' ba\u015far\u0131yla g\u00f6nderildi!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onStart()V
    .locals 6

    .line 130
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V

    .line 131
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 133
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v2, v2

    const-wide v4, 0x3feeb851eb851eb8L    # 0.96

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const/16 v3, 0x258

    int-to-float v3, v3

    .line 134
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v1

    float-to-int v1, v3

    .line 133
    invoke-static {v2, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v1

    const/4 v2, -0x2

    .line 136
    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    return-void
.end method

.method public onTransferCompleted(Ljava/io/File;Lcom/gunes/tv/TransferredFileType;Ljava/lang/String;)V
    .locals 5

    const-string/jumbo v0, "savedFile"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileType"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 412
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "containerTransferProgress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 414
    sget-object v0, Lcom/gunes/tv/TransferredFileType;->URL_LINK:Lcom/gunes/tv/TransferredFileType;

    if-ne p2, v0, :cond_1

    .line 415
    invoke-direct {p0, p1}, Lcom/gunes/tv/WifiTransferDialog;->handleIncomingUrlPayload(Ljava/io/File;)V

    return-void

    .line 419
    :cond_1
    sget-object v0, Lcom/gunes/tv/WifiTransferDialog$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/gunes/tv/TransferredFileType;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 429
    :pswitch_0
    const-string/jumbo v0, "\ud83d\udcc1 Dosya Ba\u015far\u0131yla Al\u0131nd\u0131!"

    goto :goto_0

    .line 428
    :pswitch_1
    const-string/jumbo v0, "\ud83d\udcc4 Dok\u00fcman Al\u0131nd\u0131!"

    goto :goto_0

    .line 427
    :pswitch_2
    const-string/jumbo v0, "\ud83c\udfb5 M\u00fczik / Ses Dosyas\u0131 Al\u0131nd\u0131!"

    goto :goto_0

    .line 426
    :pswitch_3
    const-string/jumbo v0, "\ud83c\udfac Film / Video Al\u0131nd\u0131!"

    goto :goto_0

    .line 425
    :pswitch_4
    const-string/jumbo v0, "\ud83d\uddbc\ufe0f Foto\u011fraf / Resim Al\u0131nd\u0131!"

    goto :goto_0

    .line 424
    :pswitch_5
    const-string/jumbo v0, "\ud83d\udce6 APK Uygulamas\u0131 Al\u0131nd\u0131!"

    goto :goto_0

    .line 423
    :pswitch_6
    const-string/jumbo v0, "\ud83d\udd17 Liste Linki Al\u0131nd\u0131!"

    goto :goto_0

    .line 422
    :pswitch_7
    const-string/jumbo v0, "\ud83d\udccb JSON Kanal Listesi Al\u0131nd\u0131!"

    goto :goto_0

    .line 421
    :pswitch_8
    const-string/jumbo v0, "\ud83d\udccb M3U Kanal Listesi Al\u0131nd\u0131!"

    goto :goto_0

    .line 420
    :pswitch_9
    const-string/jumbo v0, "\ud83d\udcbe G\u00fcne\u015f TV Yede\u011fi Al\u0131nd\u0131!"

    .line 432
    :goto_0
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferDialog;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 433
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 434
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Dosya \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' ba\u015far\u0131yla indirildi.\n\nNe yapmak istersiniz?"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 436
    sget-object v2, Lcom/gunes/tv/WifiTransferDialog$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/gunes/tv/TransferredFileType;->ordinal()I

    move-result p2

    aget p2, v2, p2

    const/4 v2, 0x1

    if-eq p2, v2, :cond_6

    const/4 v2, 0x2

    if-eq p2, v2, :cond_5

    const/4 v2, 0x3

    if-eq p2, v2, :cond_5

    const/4 p3, 0x5

    if-eq p2, p3, :cond_4

    const/4 p3, 0x6

    if-eq p2, p3, :cond_3

    const/4 p3, 0x7

    if-eq p2, p3, :cond_2

    .line 466
    const-string p2, "Dosyay\u0131 A\u00e7 / Payla\u015f"

    check-cast p2, Ljava/lang/CharSequence;

    new-instance p3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda12;

    invoke-direct {p3, p0, p1}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V

    invoke-virtual {v0, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_1

    .line 458
    :cond_2
    const-string p2, "G\u00fcne\u015f TV\'de Oynat"

    check-cast p2, Ljava/lang/CharSequence;

    new-instance p3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda9;

    invoke-direct {p3, p0, p1}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V

    invoke-virtual {v0, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 461
    const-string p2, "Ba\u015fka Uygulamada A\u00e7"

    check-cast p2, Ljava/lang/CharSequence;

    new-instance p3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda10;

    invoke-direct {p3, p0, p1}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V

    invoke-virtual {v0, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_1

    .line 453
    :cond_3
    const-string p2, "Foto\u011fraf\u0131 A\u00e7 / Galeri"

    check-cast p2, Ljava/lang/CharSequence;

    new-instance p3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda8;

    invoke-direct {p3, p0, p1}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V

    invoke-virtual {v0, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_1

    .line 448
    :cond_4
    const-string p2, "Uygulamay\u0131 Kur (Install)"

    check-cast p2, Ljava/lang/CharSequence;

    new-instance p3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda7;

    invoke-direct {p3, p0, p1}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V

    invoke-virtual {v0, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_1

    .line 443
    :cond_5
    const-string p2, "Kanal Listesine Ekle"

    check-cast p2, Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p1, p3}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, p2, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_1

    .line 438
    :cond_6
    const-string p2, "G\u00fcne\u015f TV Yede\u011fini Y\u00fckle"

    check-cast p2, Ljava/lang/CharSequence;

    new-instance p3, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0, p1}, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V

    invoke-virtual {v0, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 472
    :goto_1
    const-string p1, "Tamam (Kapat)"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 473
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    :pswitch_data_0
    .packed-switch 0x1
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

.method public onTransferProgress(Lcom/gunes/tv/TransferProgress;)V
    .locals 7

    const-string v0, "progress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 399
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->containerTransferProgress:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "containerTransferProgress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 400
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressFilename:Landroid/widget/TextView;

    if-nez v0, :cond_1

    const-string/jumbo v0, "tvProgressFilename"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    invoke-virtual {p1}, Lcom/gunes/tv/TransferProgress;->getFileName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Aktar\u0131l\u0131yor: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 402
    invoke-virtual {p1}, Lcom/gunes/tv/TransferProgress;->getTotalBytes()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_2

    .line 403
    invoke-virtual {p1}, Lcom/gunes/tv/TransferProgress;->getBytesTransferred()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-virtual {p1}, Lcom/gunes/tv/TransferProgress;->getTotalBytes()J

    move-result-wide v4

    long-to-double v4, v4

    div-double/2addr v2, v4

    const/16 v0, 0x64

    int-to-double v4, v0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    .line 406
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->pbTransfer:Landroid/widget/ProgressBar;

    if-nez v0, :cond_3

    const-string v0, "pbTransfer"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_3
    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 407
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressPercent:Landroid/widget/TextView;

    if-nez v0, :cond_4

    const-string/jumbo v0, "tvProgressPercent"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/TransferProgress;->getBytesTransferred()J

    move-result-wide v3

    invoke-direct {p0, v3, v4}, Lcom/gunes/tv/WifiTransferDialog;->formatSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/TransferProgress;->getTotalBytes()J

    move-result-wide v4

    invoke-direct {p0, v4, v5}, Lcom/gunes/tv/WifiTransferDialog;->formatSize(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "%"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 408
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog;->tvProgressSpeed:Landroid/widget/TextView;

    if-nez v0, :cond_5

    const-string/jumbo v0, "tvProgressSpeed"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    move-object v1, v0

    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/TransferProgress;->getSpeedBytesPerSec()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/WifiTransferDialog;->formatSize(J)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/s"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
