.class public final Lcom/gunes/tv/databinding/DialogWifiTransferBinding;
.super Ljava/lang/Object;
.source "DialogWifiTransferBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnDialogClose:Landroid/widget/ImageButton;

.field public final btnModeReceive:Lcom/google/android/material/button/MaterialButton;

.field public final btnModeSend:Lcom/google/android/material/button/MaterialButton;

.field public final btnPickBackup:Lcom/google/android/material/button/MaterialButton;

.field public final btnPickFile:Lcom/google/android/material/button/MaterialButton;

.field public final btnPickM3u:Lcom/google/android/material/button/MaterialButton;

.field public final btnPickUrl:Lcom/google/android/material/button/MaterialButton;

.field public final btnSendManualIp:Lcom/google/android/material/button/MaterialButton;

.field public final btnSendRemoteCode:Lcom/google/android/material/button/MaterialButton;

.field public final containerReceiveMode:Landroid/widget/LinearLayout;

.field public final containerSendMode:Landroid/widget/LinearLayout;

.field public final containerTransferProgress:Landroid/widget/LinearLayout;

.field public final etManualIp:Landroid/widget/EditText;

.field public final etRemoteCode:Landroid/widget/EditText;

.field public final llDiscoveredDevices:Landroid/widget/LinearLayout;

.field public final pbTransfer:Landroid/widget/ProgressBar;

.field private final rootView:Landroid/widget/ScrollView;

.field public final tvDialogSubtitle:Landroid/widget/TextView;

.field public final tvDialogTitle:Landroid/widget/TextView;

.field public final tvLocalWebUrl:Landroid/widget/TextView;

.field public final tvPairingCode:Landroid/widget/TextView;

.field public final tvProgressFilename:Landroid/widget/TextView;

.field public final tvProgressPercent:Landroid/widget/TextView;

.field public final tvProgressSpeed:Landroid/widget/TextView;

.field public final tvReceiveStatus:Landroid/widget/TextView;

.field public final tvRemoteWebUrl:Landroid/widget/TextView;

.field public final tvSearchingDevices:Landroid/widget/TextView;

.field public final tvSelectedFileInfo:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/ScrollView;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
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
            0x0
        }
        names = {
            "rootView",
            "btnDialogClose",
            "btnModeReceive",
            "btnModeSend",
            "btnPickBackup",
            "btnPickFile",
            "btnPickM3u",
            "btnPickUrl",
            "btnSendManualIp",
            "btnSendRemoteCode",
            "containerReceiveMode",
            "containerSendMode",
            "containerTransferProgress",
            "etManualIp",
            "etRemoteCode",
            "llDiscoveredDevices",
            "pbTransfer",
            "tvDialogSubtitle",
            "tvDialogTitle",
            "tvLocalWebUrl",
            "tvPairingCode",
            "tvProgressFilename",
            "tvProgressPercent",
            "tvProgressSpeed",
            "tvReceiveStatus",
            "tvRemoteWebUrl",
            "tvSearchingDevices",
            "tvSelectedFileInfo"
        }
    .end annotation

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->rootView:Landroid/widget/ScrollView;

    .line 124
    iput-object p2, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnDialogClose:Landroid/widget/ImageButton;

    .line 125
    iput-object p3, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnModeReceive:Lcom/google/android/material/button/MaterialButton;

    .line 126
    iput-object p4, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnModeSend:Lcom/google/android/material/button/MaterialButton;

    .line 127
    iput-object p5, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnPickBackup:Lcom/google/android/material/button/MaterialButton;

    .line 128
    iput-object p6, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnPickFile:Lcom/google/android/material/button/MaterialButton;

    .line 129
    iput-object p7, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnPickM3u:Lcom/google/android/material/button/MaterialButton;

    .line 130
    iput-object p8, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnPickUrl:Lcom/google/android/material/button/MaterialButton;

    .line 131
    iput-object p9, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnSendManualIp:Lcom/google/android/material/button/MaterialButton;

    .line 132
    iput-object p10, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->btnSendRemoteCode:Lcom/google/android/material/button/MaterialButton;

    .line 133
    iput-object p11, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->containerReceiveMode:Landroid/widget/LinearLayout;

    .line 134
    iput-object p12, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->containerSendMode:Landroid/widget/LinearLayout;

    .line 135
    iput-object p13, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->containerTransferProgress:Landroid/widget/LinearLayout;

    .line 136
    iput-object p14, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->etManualIp:Landroid/widget/EditText;

    .line 137
    iput-object p15, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->etRemoteCode:Landroid/widget/EditText;

    move-object/from16 p1, p16

    .line 138
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->llDiscoveredDevices:Landroid/widget/LinearLayout;

    move-object/from16 p1, p17

    .line 139
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->pbTransfer:Landroid/widget/ProgressBar;

    move-object/from16 p1, p18

    .line 140
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvDialogSubtitle:Landroid/widget/TextView;

    move-object/from16 p1, p19

    .line 141
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvDialogTitle:Landroid/widget/TextView;

    move-object/from16 p1, p20

    .line 142
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvLocalWebUrl:Landroid/widget/TextView;

    move-object/from16 p1, p21

    .line 143
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvPairingCode:Landroid/widget/TextView;

    move-object/from16 p1, p22

    .line 144
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvProgressFilename:Landroid/widget/TextView;

    move-object/from16 p1, p23

    .line 145
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvProgressPercent:Landroid/widget/TextView;

    move-object/from16 p1, p24

    .line 146
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvProgressSpeed:Landroid/widget/TextView;

    move-object/from16 p1, p25

    .line 147
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvReceiveStatus:Landroid/widget/TextView;

    move-object/from16 p1, p26

    .line 148
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvRemoteWebUrl:Landroid/widget/TextView;

    move-object/from16 p1, p27

    .line 149
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvSearchingDevices:Landroid/widget/TextView;

    move-object/from16 p1, p28

    .line 150
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->tvSelectedFileInfo:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogWifiTransferBinding;
    .locals 32
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 180
    sget v1, Lcom/gunes/tv/R$id;->btn_dialog_close:I

    .line 181
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageButton;

    if-eqz v5, :cond_0

    .line 186
    sget v1, Lcom/gunes/tv/R$id;->btn_mode_receive:I

    .line 187
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    if-eqz v6, :cond_0

    .line 192
    sget v1, Lcom/gunes/tv/R$id;->btn_mode_send:I

    .line 193
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/google/android/material/button/MaterialButton;

    if-eqz v7, :cond_0

    .line 198
    sget v1, Lcom/gunes/tv/R$id;->btn_pick_backup:I

    .line 199
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/google/android/material/button/MaterialButton;

    if-eqz v8, :cond_0

    .line 204
    sget v1, Lcom/gunes/tv/R$id;->btn_pick_file:I

    .line 205
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/google/android/material/button/MaterialButton;

    if-eqz v9, :cond_0

    .line 210
    sget v1, Lcom/gunes/tv/R$id;->btn_pick_m3u:I

    .line 211
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/google/android/material/button/MaterialButton;

    if-eqz v10, :cond_0

    .line 216
    sget v1, Lcom/gunes/tv/R$id;->btn_pick_url:I

    .line 217
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/google/android/material/button/MaterialButton;

    if-eqz v11, :cond_0

    .line 222
    sget v1, Lcom/gunes/tv/R$id;->btn_send_manual_ip:I

    .line 223
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/google/android/material/button/MaterialButton;

    if-eqz v12, :cond_0

    .line 228
    sget v1, Lcom/gunes/tv/R$id;->btn_send_remote_code:I

    .line 229
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/google/android/material/button/MaterialButton;

    if-eqz v13, :cond_0

    .line 234
    sget v1, Lcom/gunes/tv/R$id;->container_receive_mode:I

    .line 235
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/LinearLayout;

    if-eqz v14, :cond_0

    .line 240
    sget v1, Lcom/gunes/tv/R$id;->container_send_mode:I

    .line 241
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/LinearLayout;

    if-eqz v15, :cond_0

    .line 246
    sget v1, Lcom/gunes/tv/R$id;->container_transfer_progress:I

    .line 247
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_0

    .line 252
    sget v1, Lcom/gunes/tv/R$id;->et_manual_ip:I

    .line 253
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/EditText;

    if-eqz v17, :cond_0

    .line 258
    sget v1, Lcom/gunes/tv/R$id;->et_remote_code:I

    .line 259
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/EditText;

    if-eqz v18, :cond_0

    .line 264
    sget v1, Lcom/gunes/tv/R$id;->ll_discovered_devices:I

    .line 265
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Landroid/widget/LinearLayout;

    if-eqz v19, :cond_0

    .line 270
    sget v1, Lcom/gunes/tv/R$id;->pb_transfer:I

    .line 271
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/ProgressBar;

    if-eqz v20, :cond_0

    .line 276
    sget v1, Lcom/gunes/tv/R$id;->tv_dialog_subtitle:I

    .line 277
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/TextView;

    if-eqz v21, :cond_0

    .line 282
    sget v1, Lcom/gunes/tv/R$id;->tv_dialog_title:I

    .line 283
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_0

    .line 288
    sget v1, Lcom/gunes/tv/R$id;->tv_local_web_url:I

    .line 289
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Landroid/widget/TextView;

    if-eqz v23, :cond_0

    .line 294
    sget v1, Lcom/gunes/tv/R$id;->tv_pairing_code:I

    .line 295
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v24, v2

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_0

    .line 300
    sget v1, Lcom/gunes/tv/R$id;->tv_progress_filename:I

    .line 301
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v25, v2

    check-cast v25, Landroid/widget/TextView;

    if-eqz v25, :cond_0

    .line 306
    sget v1, Lcom/gunes/tv/R$id;->tv_progress_percent:I

    .line 307
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v26, v2

    check-cast v26, Landroid/widget/TextView;

    if-eqz v26, :cond_0

    .line 312
    sget v1, Lcom/gunes/tv/R$id;->tv_progress_speed:I

    .line 313
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v27, v2

    check-cast v27, Landroid/widget/TextView;

    if-eqz v27, :cond_0

    .line 318
    sget v1, Lcom/gunes/tv/R$id;->tv_receive_status:I

    .line 319
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v28, v2

    check-cast v28, Landroid/widget/TextView;

    if-eqz v28, :cond_0

    .line 324
    sget v1, Lcom/gunes/tv/R$id;->tv_remote_web_url:I

    .line 325
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v29, v2

    check-cast v29, Landroid/widget/TextView;

    if-eqz v29, :cond_0

    .line 330
    sget v1, Lcom/gunes/tv/R$id;->tv_searching_devices:I

    .line 331
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v30, v2

    check-cast v30, Landroid/widget/TextView;

    if-eqz v30, :cond_0

    .line 336
    sget v1, Lcom/gunes/tv/R$id;->tv_selected_file_info:I

    .line 337
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v31, v2

    check-cast v31, Landroid/widget/TextView;

    if-eqz v31, :cond_0

    .line 342
    new-instance v3, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;

    move-object v4, v0

    check-cast v4, Landroid/widget/ScrollView;

    invoke-direct/range {v3 .. v31}, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;-><init>(Landroid/widget/ScrollView;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v3

    .line 349
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 350
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/DialogWifiTransferBinding;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inflater"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 161
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogWifiTransferBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogWifiTransferBinding;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inflater",
            "parent",
            "attachToParent"
        }
    .end annotation

    .line 167
    sget v0, Lcom/gunes/tv/R$layout;->dialog_wifi_transfer:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 169
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 171
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogWifiTransferBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/ScrollView;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/gunes/tv/databinding/DialogWifiTransferBinding;->rootView:Landroid/widget/ScrollView;

    return-object v0
.end method
