.class public final Lcom/gunes/tv/databinding/DialogSpeedTestBinding;
.super Ljava/lang/Object;
.source "DialogSpeedTestBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnCloseTop:Landroid/widget/ImageButton;

.field public final btnDialogCloseBottom:Lcom/google/android/material/button/MaterialButton;

.field public final btnFastCom:Lcom/google/android/material/button/MaterialButton;

.field public final btnRestartTest:Lcom/google/android/material/button/MaterialButton;

.field public final containerVerdict:Landroid/widget/LinearLayout;

.field public final pbSpeedTest:Landroid/widget/ProgressBar;

.field private final rootView:Landroid/widget/ScrollView;

.field public final tvDialogSubtitle:Landroid/widget/TextView;

.field public final tvDialogTitle:Landroid/widget/TextView;

.field public final tvJitterStatus:Landroid/widget/TextView;

.field public final tvJitterValue:Landroid/widget/TextView;

.field public final tvPeakStatus:Landroid/widget/TextView;

.field public final tvPeakValue:Landroid/widget/TextView;

.field public final tvPingStatus:Landroid/widget/TextView;

.field public final tvPingValue:Landroid/widget/TextView;

.field public final tvSpeedMbs:Landroid/widget/TextView;

.field public final tvSpeedUnit:Landroid/widget/TextView;

.field public final tvSpeedValue:Landroid/widget/TextView;

.field public final tvStatusBadge:Landroid/widget/TextView;

.field public final tvVerdictDesc:Landroid/widget/TextView;

.field public final tvVerdictHeader:Landroid/widget/TextView;

.field public final tvVerdictTitle:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/ScrollView;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            0x0
        }
        names = {
            "rootView",
            "btnCloseTop",
            "btnDialogCloseBottom",
            "btnFastCom",
            "btnRestartTest",
            "containerVerdict",
            "pbSpeedTest",
            "tvDialogSubtitle",
            "tvDialogTitle",
            "tvJitterStatus",
            "tvJitterValue",
            "tvPeakStatus",
            "tvPeakValue",
            "tvPingStatus",
            "tvPingValue",
            "tvSpeedMbs",
            "tvSpeedUnit",
            "tvSpeedValue",
            "tvStatusBadge",
            "tvVerdictDesc",
            "tvVerdictHeader",
            "tvVerdictTitle"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->rootView:Landroid/widget/ScrollView;

    .line 100
    iput-object p2, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->btnCloseTop:Landroid/widget/ImageButton;

    .line 101
    iput-object p3, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->btnDialogCloseBottom:Lcom/google/android/material/button/MaterialButton;

    .line 102
    iput-object p4, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->btnFastCom:Lcom/google/android/material/button/MaterialButton;

    .line 103
    iput-object p5, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->btnRestartTest:Lcom/google/android/material/button/MaterialButton;

    .line 104
    iput-object p6, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->containerVerdict:Landroid/widget/LinearLayout;

    .line 105
    iput-object p7, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->pbSpeedTest:Landroid/widget/ProgressBar;

    .line 106
    iput-object p8, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvDialogSubtitle:Landroid/widget/TextView;

    .line 107
    iput-object p9, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvDialogTitle:Landroid/widget/TextView;

    .line 108
    iput-object p10, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvJitterStatus:Landroid/widget/TextView;

    .line 109
    iput-object p11, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvJitterValue:Landroid/widget/TextView;

    .line 110
    iput-object p12, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvPeakStatus:Landroid/widget/TextView;

    .line 111
    iput-object p13, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvPeakValue:Landroid/widget/TextView;

    .line 112
    iput-object p14, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvPingStatus:Landroid/widget/TextView;

    .line 113
    iput-object p15, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvPingValue:Landroid/widget/TextView;

    move-object/from16 p1, p16

    .line 114
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvSpeedMbs:Landroid/widget/TextView;

    move-object/from16 p1, p17

    .line 115
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvSpeedUnit:Landroid/widget/TextView;

    move-object/from16 p1, p18

    .line 116
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvSpeedValue:Landroid/widget/TextView;

    move-object/from16 p1, p19

    .line 117
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvStatusBadge:Landroid/widget/TextView;

    move-object/from16 p1, p20

    .line 118
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvVerdictDesc:Landroid/widget/TextView;

    move-object/from16 p1, p21

    .line 119
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvVerdictHeader:Landroid/widget/TextView;

    move-object/from16 p1, p22

    .line 120
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->tvVerdictTitle:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogSpeedTestBinding;
    .locals 26
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 150
    sget v1, Lcom/gunes/tv/R$id;->btn_close_top:I

    .line 151
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageButton;

    if-eqz v5, :cond_0

    .line 156
    sget v1, Lcom/gunes/tv/R$id;->btn_dialog_close_bottom:I

    .line 157
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    if-eqz v6, :cond_0

    .line 162
    sget v1, Lcom/gunes/tv/R$id;->btn_fast_com:I

    .line 163
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/google/android/material/button/MaterialButton;

    if-eqz v7, :cond_0

    .line 168
    sget v1, Lcom/gunes/tv/R$id;->btn_restart_test:I

    .line 169
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/google/android/material/button/MaterialButton;

    if-eqz v8, :cond_0

    .line 174
    sget v1, Lcom/gunes/tv/R$id;->container_verdict:I

    .line 175
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_0

    .line 180
    sget v1, Lcom/gunes/tv/R$id;->pb_speed_test:I

    .line 181
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroid/widget/ProgressBar;

    if-eqz v10, :cond_0

    .line 186
    sget v1, Lcom/gunes/tv/R$id;->tv_dialog_subtitle:I

    .line 187
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/TextView;

    if-eqz v11, :cond_0

    .line 192
    sget v1, Lcom/gunes/tv/R$id;->tv_dialog_title:I

    .line 193
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_0

    .line 198
    sget v1, Lcom/gunes/tv/R$id;->tv_jitter_status:I

    .line 199
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroid/widget/TextView;

    if-eqz v13, :cond_0

    .line 204
    sget v1, Lcom/gunes/tv/R$id;->tv_jitter_value:I

    .line 205
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/TextView;

    if-eqz v14, :cond_0

    .line 210
    sget v1, Lcom/gunes/tv/R$id;->tv_peak_status:I

    .line 211
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/TextView;

    if-eqz v15, :cond_0

    .line 216
    sget v1, Lcom/gunes/tv/R$id;->tv_peak_value:I

    .line 217
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/TextView;

    if-eqz v16, :cond_0

    .line 222
    sget v1, Lcom/gunes/tv/R$id;->tv_ping_status:I

    .line 223
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/TextView;

    if-eqz v17, :cond_0

    .line 228
    sget v1, Lcom/gunes/tv/R$id;->tv_ping_value:I

    .line 229
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/TextView;

    if-eqz v18, :cond_0

    .line 234
    sget v1, Lcom/gunes/tv/R$id;->tv_speed_mbs:I

    .line 235
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Landroid/widget/TextView;

    if-eqz v19, :cond_0

    .line 240
    sget v1, Lcom/gunes/tv/R$id;->tv_speed_unit:I

    .line 241
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/TextView;

    if-eqz v20, :cond_0

    .line 246
    sget v1, Lcom/gunes/tv/R$id;->tv_speed_value:I

    .line 247
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/TextView;

    if-eqz v21, :cond_0

    .line 252
    sget v1, Lcom/gunes/tv/R$id;->tv_status_badge:I

    .line 253
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_0

    .line 258
    sget v1, Lcom/gunes/tv/R$id;->tv_verdict_desc:I

    .line 259
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Landroid/widget/TextView;

    if-eqz v23, :cond_0

    .line 264
    sget v1, Lcom/gunes/tv/R$id;->tv_verdict_header:I

    .line 265
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v24, v2

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_0

    .line 270
    sget v1, Lcom/gunes/tv/R$id;->tv_verdict_title:I

    .line 271
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v25, v2

    check-cast v25, Landroid/widget/TextView;

    if-eqz v25, :cond_0

    .line 276
    new-instance v3, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;

    move-object v4, v0

    check-cast v4, Landroid/widget/ScrollView;

    invoke-direct/range {v3 .. v25}, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;-><init>(Landroid/widget/ScrollView;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v3

    .line 282
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 283
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/DialogSpeedTestBinding;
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

    .line 131
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogSpeedTestBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogSpeedTestBinding;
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

    .line 137
    sget v0, Lcom/gunes/tv/R$layout;->dialog_speed_test:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 139
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 141
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogSpeedTestBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/ScrollView;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/gunes/tv/databinding/DialogSpeedTestBinding;->rootView:Landroid/widget/ScrollView;

    return-object v0
.end method
