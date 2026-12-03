.class public final Lcom/gunes/tv/databinding/FragmentSettingsBinding;
.super Ljava/lang/Object;
.source "FragmentSettingsBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnAdvancedColorCustomize:Lcom/google/android/material/button/MaterialButton;

.field public final btnBackupExport:Lcom/google/android/material/button/MaterialButton;

.field public final btnBackupImport:Lcom/google/android/material/button/MaterialButton;

.field public final btnDnsTest:Lcom/google/android/material/button/MaterialButton;

.field public final btnEarlyAccess:Lcom/google/android/material/button/MaterialButton;

.field public final btnHomeSectionsConfig:Lcom/google/android/material/button/MaterialButton;

.field public final btnKeyboardSelect:Lcom/google/android/material/button/MaterialButton;

.field public final btnLanguageSelect:Lcom/google/android/material/button/MaterialButton;

.field public final btnQuickBackup:Lcom/google/android/material/button/MaterialButton;

.field public final btnSendEmailFeedback:Landroid/widget/Button;

.field public final btnSpeedTest:Lcom/google/android/material/button/MaterialButton;

.field public final btnSubscribeRemoveAds:Lcom/google/android/material/button/MaterialButton;

.field public final btnSubscribeRemoveAdsYearly:Lcom/google/android/material/button/MaterialButton;

.field public final btnSupport:Landroid/widget/Button;

.field public final btnThemeSelect:Lcom/google/android/material/button/MaterialButton;

.field public final btnUsageGuide:Landroid/widget/Button;

.field public final btnWifiTransfer:Lcom/google/android/material/button/MaterialButton;

.field public final chipCatAbout:Landroid/widget/TextView;

.field public final chipCatAppearance:Landroid/widget/TextView;

.field public final chipCatBackup:Landroid/widget/TextView;

.field public final chipCatInput:Landroid/widget/TextView;

.field public final chipCatSecurity:Landroid/widget/TextView;

.field public final headerCatAbout:Landroid/widget/TextView;

.field public final headerCatAppearance:Landroid/widget/TextView;

.field public final headerCatBackup:Landroid/widget/TextView;

.field public final headerCatInput:Landroid/widget/TextView;

.field public final headerCatSecurity:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/FrameLayout;

.field public final scrollSettingsCategories:Landroid/widget/HorizontalScrollView;

.field public final settingsScrollView:Landroid/widget/ScrollView;

.field public final supporterCrownAnimation:Lcom/airbnb/lottie/LottieAnimationView;

.field public final tvAppVersion:Landroid/widget/TextView;

.field public final tvPrivacyOptions:Landroid/widget/TextView;

.field public final tvPrivacyPolicy:Landroid/widget/TextView;

.field public final tvSupporterThanks:Landroid/widget/TextView;

.field public final vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/Button;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/Button;Lcom/google/android/material/button/MaterialButton;Landroid/widget/Button;Lcom/google/android/material/button/MaterialButton;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/ScrollView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/google/android/material/switchmaterial/SwitchMaterial;)V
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
            "btnAdvancedColorCustomize",
            "btnBackupExport",
            "btnBackupImport",
            "btnDnsTest",
            "btnEarlyAccess",
            "btnHomeSectionsConfig",
            "btnKeyboardSelect",
            "btnLanguageSelect",
            "btnQuickBackup",
            "btnSendEmailFeedback",
            "btnSpeedTest",
            "btnSubscribeRemoveAds",
            "btnSubscribeRemoveAdsYearly",
            "btnSupport",
            "btnThemeSelect",
            "btnUsageGuide",
            "btnWifiTransfer",
            "chipCatAbout",
            "chipCatAppearance",
            "chipCatBackup",
            "chipCatInput",
            "chipCatSecurity",
            "headerCatAbout",
            "headerCatAppearance",
            "headerCatBackup",
            "headerCatInput",
            "headerCatSecurity",
            "scrollSettingsCategories",
            "settingsScrollView",
            "supporterCrownAnimation",
            "tvAppVersion",
            "tvPrivacyOptions",
            "tvPrivacyPolicy",
            "tvSupporterThanks",
            "vpnSwitch"
        }
    .end annotation

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->rootView:Landroid/widget/FrameLayout;

    .line 153
    iput-object p2, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnAdvancedColorCustomize:Lcom/google/android/material/button/MaterialButton;

    .line 154
    iput-object p3, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnBackupExport:Lcom/google/android/material/button/MaterialButton;

    .line 155
    iput-object p4, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnBackupImport:Lcom/google/android/material/button/MaterialButton;

    .line 156
    iput-object p5, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnDnsTest:Lcom/google/android/material/button/MaterialButton;

    .line 157
    iput-object p6, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnEarlyAccess:Lcom/google/android/material/button/MaterialButton;

    .line 158
    iput-object p7, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnHomeSectionsConfig:Lcom/google/android/material/button/MaterialButton;

    .line 159
    iput-object p8, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnKeyboardSelect:Lcom/google/android/material/button/MaterialButton;

    .line 160
    iput-object p9, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnLanguageSelect:Lcom/google/android/material/button/MaterialButton;

    .line 161
    iput-object p10, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnQuickBackup:Lcom/google/android/material/button/MaterialButton;

    .line 162
    iput-object p11, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnSendEmailFeedback:Landroid/widget/Button;

    .line 163
    iput-object p12, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnSpeedTest:Lcom/google/android/material/button/MaterialButton;

    .line 164
    iput-object p13, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnSubscribeRemoveAds:Lcom/google/android/material/button/MaterialButton;

    .line 165
    iput-object p14, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnSubscribeRemoveAdsYearly:Lcom/google/android/material/button/MaterialButton;

    .line 166
    iput-object p15, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnSupport:Landroid/widget/Button;

    move-object/from16 p1, p16

    .line 167
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnThemeSelect:Lcom/google/android/material/button/MaterialButton;

    move-object/from16 p1, p17

    .line 168
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnUsageGuide:Landroid/widget/Button;

    move-object/from16 p1, p18

    .line 169
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->btnWifiTransfer:Lcom/google/android/material/button/MaterialButton;

    move-object/from16 p1, p19

    .line 170
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->chipCatAbout:Landroid/widget/TextView;

    move-object/from16 p1, p20

    .line 171
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->chipCatAppearance:Landroid/widget/TextView;

    move-object/from16 p1, p21

    .line 172
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->chipCatBackup:Landroid/widget/TextView;

    move-object/from16 p1, p22

    .line 173
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->chipCatInput:Landroid/widget/TextView;

    move-object/from16 p1, p23

    .line 174
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->chipCatSecurity:Landroid/widget/TextView;

    move-object/from16 p1, p24

    .line 175
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->headerCatAbout:Landroid/widget/TextView;

    move-object/from16 p1, p25

    .line 176
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->headerCatAppearance:Landroid/widget/TextView;

    move-object/from16 p1, p26

    .line 177
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->headerCatBackup:Landroid/widget/TextView;

    move-object/from16 p1, p27

    .line 178
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->headerCatInput:Landroid/widget/TextView;

    move-object/from16 p1, p28

    .line 179
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->headerCatSecurity:Landroid/widget/TextView;

    move-object/from16 p1, p29

    .line 180
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->scrollSettingsCategories:Landroid/widget/HorizontalScrollView;

    move-object/from16 p1, p30

    .line 181
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->settingsScrollView:Landroid/widget/ScrollView;

    move-object/from16 p1, p31

    .line 182
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->supporterCrownAnimation:Lcom/airbnb/lottie/LottieAnimationView;

    move-object/from16 p1, p32

    .line 183
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->tvAppVersion:Landroid/widget/TextView;

    move-object/from16 p1, p33

    .line 184
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->tvPrivacyOptions:Landroid/widget/TextView;

    move-object/from16 p1, p34

    .line 185
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->tvPrivacyPolicy:Landroid/widget/TextView;

    move-object/from16 p1, p35

    .line 186
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->tvSupporterThanks:Landroid/widget/TextView;

    move-object/from16 p1, p36

    .line 187
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->vpnSwitch:Lcom/google/android/material/switchmaterial/SwitchMaterial;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentSettingsBinding;
    .locals 40
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 217
    sget v1, Lcom/gunes/tv/R$id;->btn_advanced_color_customize:I

    .line 218
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/google/android/material/button/MaterialButton;

    if-eqz v5, :cond_0

    .line 223
    sget v1, Lcom/gunes/tv/R$id;->btn_backup_export:I

    .line 224
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    if-eqz v6, :cond_0

    .line 229
    sget v1, Lcom/gunes/tv/R$id;->btn_backup_import:I

    .line 230
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/google/android/material/button/MaterialButton;

    if-eqz v7, :cond_0

    .line 235
    sget v1, Lcom/gunes/tv/R$id;->btn_dns_test:I

    .line 236
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/google/android/material/button/MaterialButton;

    if-eqz v8, :cond_0

    .line 241
    sget v1, Lcom/gunes/tv/R$id;->btn_early_access:I

    .line 242
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/google/android/material/button/MaterialButton;

    if-eqz v9, :cond_0

    .line 247
    sget v1, Lcom/gunes/tv/R$id;->btn_home_sections_config:I

    .line 248
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/google/android/material/button/MaterialButton;

    if-eqz v10, :cond_0

    .line 253
    sget v1, Lcom/gunes/tv/R$id;->btn_keyboard_select:I

    .line 254
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/google/android/material/button/MaterialButton;

    if-eqz v11, :cond_0

    .line 259
    sget v1, Lcom/gunes/tv/R$id;->btn_language_select:I

    .line 260
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/google/android/material/button/MaterialButton;

    if-eqz v12, :cond_0

    .line 265
    sget v1, Lcom/gunes/tv/R$id;->btn_quick_backup:I

    .line 266
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/google/android/material/button/MaterialButton;

    if-eqz v13, :cond_0

    .line 271
    sget v1, Lcom/gunes/tv/R$id;->btn_send_email_feedback:I

    .line 272
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/Button;

    if-eqz v14, :cond_0

    .line 277
    sget v1, Lcom/gunes/tv/R$id;->btn_speed_test:I

    .line 278
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/google/android/material/button/MaterialButton;

    if-eqz v15, :cond_0

    .line 283
    sget v1, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads:I

    .line 284
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/google/android/material/button/MaterialButton;

    if-eqz v16, :cond_0

    .line 289
    sget v1, Lcom/gunes/tv/R$id;->btn_subscribe_remove_ads_yearly:I

    .line 290
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/google/android/material/button/MaterialButton;

    if-eqz v17, :cond_0

    .line 295
    sget v1, Lcom/gunes/tv/R$id;->btn_support:I

    .line 296
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/Button;

    if-eqz v18, :cond_0

    .line 301
    sget v1, Lcom/gunes/tv/R$id;->btn_theme_select:I

    .line 302
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Lcom/google/android/material/button/MaterialButton;

    if-eqz v19, :cond_0

    .line 307
    sget v1, Lcom/gunes/tv/R$id;->btn_usage_guide:I

    .line 308
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/Button;

    if-eqz v20, :cond_0

    .line 313
    sget v1, Lcom/gunes/tv/R$id;->btn_wifi_transfer:I

    .line 314
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Lcom/google/android/material/button/MaterialButton;

    if-eqz v21, :cond_0

    .line 319
    sget v1, Lcom/gunes/tv/R$id;->chip_cat_about:I

    .line 320
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_0

    .line 325
    sget v1, Lcom/gunes/tv/R$id;->chip_cat_appearance:I

    .line 326
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Landroid/widget/TextView;

    if-eqz v23, :cond_0

    .line 331
    sget v1, Lcom/gunes/tv/R$id;->chip_cat_backup:I

    .line 332
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v24, v2

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_0

    .line 337
    sget v1, Lcom/gunes/tv/R$id;->chip_cat_input:I

    .line 338
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v25, v2

    check-cast v25, Landroid/widget/TextView;

    if-eqz v25, :cond_0

    .line 343
    sget v1, Lcom/gunes/tv/R$id;->chip_cat_security:I

    .line 344
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v26, v2

    check-cast v26, Landroid/widget/TextView;

    if-eqz v26, :cond_0

    .line 349
    sget v1, Lcom/gunes/tv/R$id;->header_cat_about:I

    .line 350
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v27, v2

    check-cast v27, Landroid/widget/TextView;

    if-eqz v27, :cond_0

    .line 355
    sget v1, Lcom/gunes/tv/R$id;->header_cat_appearance:I

    .line 356
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v28, v2

    check-cast v28, Landroid/widget/TextView;

    if-eqz v28, :cond_0

    .line 361
    sget v1, Lcom/gunes/tv/R$id;->header_cat_backup:I

    .line 362
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v29, v2

    check-cast v29, Landroid/widget/TextView;

    if-eqz v29, :cond_0

    .line 367
    sget v1, Lcom/gunes/tv/R$id;->header_cat_input:I

    .line 368
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v30, v2

    check-cast v30, Landroid/widget/TextView;

    if-eqz v30, :cond_0

    .line 373
    sget v1, Lcom/gunes/tv/R$id;->header_cat_security:I

    .line 374
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v31, v2

    check-cast v31, Landroid/widget/TextView;

    if-eqz v31, :cond_0

    .line 379
    sget v1, Lcom/gunes/tv/R$id;->scroll_settings_categories:I

    .line 380
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v32, v2

    check-cast v32, Landroid/widget/HorizontalScrollView;

    if-eqz v32, :cond_0

    .line 385
    sget v1, Lcom/gunes/tv/R$id;->settings_scroll_view:I

    .line 386
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v33, v2

    check-cast v33, Landroid/widget/ScrollView;

    if-eqz v33, :cond_0

    .line 391
    sget v1, Lcom/gunes/tv/R$id;->supporter_crown_animation:I

    .line 392
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v34, v2

    check-cast v34, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v34, :cond_0

    .line 397
    sget v1, Lcom/gunes/tv/R$id;->tv_app_version:I

    .line 398
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v35, v2

    check-cast v35, Landroid/widget/TextView;

    if-eqz v35, :cond_0

    .line 403
    sget v1, Lcom/gunes/tv/R$id;->tv_privacy_options:I

    .line 404
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v36, v2

    check-cast v36, Landroid/widget/TextView;

    if-eqz v36, :cond_0

    .line 409
    sget v1, Lcom/gunes/tv/R$id;->tv_privacy_policy:I

    .line 410
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v37, v2

    check-cast v37, Landroid/widget/TextView;

    if-eqz v37, :cond_0

    .line 415
    sget v1, Lcom/gunes/tv/R$id;->tv_supporter_thanks:I

    .line 416
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v38, v2

    check-cast v38, Landroid/widget/TextView;

    if-eqz v38, :cond_0

    .line 421
    sget v1, Lcom/gunes/tv/R$id;->vpn_switch:I

    .line 422
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v39, v2

    check-cast v39, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    if-eqz v39, :cond_0

    .line 427
    new-instance v3, Lcom/gunes/tv/databinding/FragmentSettingsBinding;

    move-object v4, v0

    check-cast v4, Landroid/widget/FrameLayout;

    invoke-direct/range {v3 .. v39}, Lcom/gunes/tv/databinding/FragmentSettingsBinding;-><init>(Landroid/widget/FrameLayout;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/Button;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/Button;Lcom/google/android/material/button/MaterialButton;Landroid/widget/Button;Lcom/google/android/material/button/MaterialButton;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/ScrollView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/google/android/material/switchmaterial/SwitchMaterial;)V

    return-object v3

    .line 437
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 438
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/FragmentSettingsBinding;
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

    .line 198
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentSettingsBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentSettingsBinding;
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

    .line 204
    sget v0, Lcom/gunes/tv/R$layout;->fragment_settings:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 206
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 208
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentSettingsBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/gunes/tv/databinding/FragmentSettingsBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
