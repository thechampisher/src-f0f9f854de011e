.class public Lcom/gunes/tv/AddChannelListFragment;
.super Landroidx/fragment/app/Fragment;
.source "AddChannelListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AddChannelListFragment$Companion;,
        Lcom/gunes/tv/AddChannelListFragment$SourceType;,
        Lcom/gunes/tv/AddChannelListFragment$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAddChannelListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddChannelListFragment.kt\ncom/gunes/tv/AddChannelListFragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1452:1\n360#2,7:1453\n295#2,2:1460\n295#2,2:1462\n1#3:1464\n*S KotlinDebug\n*F\n+ 1 AddChannelListFragment.kt\ncom/gunes/tv/AddChannelListFragment\n*L\n1109#1:1453,7\n1275#1:1460,2\n1276#1:1462,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0082\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0017\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0018\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\u0008\u0017\u0018\u0000 R2\u00020\u0001:\u0002QRB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0016J$\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!2\u0008\u0010\"\u001a\u0004\u0018\u00010#2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0016J\u001a\u0010$\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u001f2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0017J\u0010\u0010&\u001a\u00020\u00112\u0006\u0010\'\u001a\u00020\u0011H\u0002J\u0018\u0010(\u001a\u00020\u001b2\u0006\u0010)\u001a\u00020\u00142\u0008\u0008\u0002\u0010*\u001a\u00020\u0005J\u0010\u0010+\u001a\u00020\u001b2\u0006\u0010)\u001a\u00020\u0014H\u0002J\u0008\u0010,\u001a\u00020\u001bH\u0002J\u0008\u0010-\u001a\u00020\u001bH\u0002J\u0010\u0010.\u001a\u00020\u001b2\u0006\u0010/\u001a\u00020\u0008H\u0002J\u0010\u00100\u001a\u00020\u001b2\u0006\u00101\u001a\u00020\u0008H\u0002J\u0008\u00102\u001a\u00020\u001bH\u0002J\u0008\u00103\u001a\u00020\u001bH\u0003J\u0008\u00104\u001a\u00020\u001bH\u0002J\u0008\u00105\u001a\u00020\u001bH\u0003J\u0010\u00106\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u0008H\u0002J\u0010\u00107\u001a\u00020\u001b2\u0006\u00108\u001a\u00020\u0008H\u0003J\u0016\u00109\u001a\u00020\u001b2\u000c\u0010:\u001a\u0008\u0012\u0004\u0012\u00020<0;H\u0002J\u001e\u0010=\u001a\u00020\u001b2\u000c\u0010:\u001a\u0008\u0012\u0004\u0012\u00020<0;2\u0006\u0010>\u001a\u00020?H\u0002JJ\u0010@\u001a\u00020\u001b2\u0006\u0010A\u001a\u00020\u00082\u0006\u0010B\u001a\u00020\u00082\u0006\u0010C\u001a\u00020\u00082\u0008\u0010D\u001a\u0004\u0018\u00010\u00082\u0008\u0010E\u001a\u0004\u0018\u00010\u00082\u0006\u0010F\u001a\u00020G2\u000c\u0010H\u001a\u0008\u0012\u0004\u0012\u00020\u001b0IH\u0002J\u0008\u0010J\u001a\u00020\u001bH\u0016J\u0008\u0010K\u001a\u00020\u001bH\u0016J\u0008\u0010L\u001a\u00020\u001bH\u0002J\u0010\u0010M\u001a\u00020\u001b2\u0006\u0010N\u001a\u00020\u001fH\u0002J\u0010\u0010O\u001a\u00020\u001b2\u0006\u0010P\u001a\u00020#H\u0002R\u0014\u0010\u0004\u001a\u00020\u00058VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0004\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\nR\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u00020\u000c8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0016\u001a\u0010\u0012\u000c\u0012\n \u0019*\u0004\u0018\u00010\u00180\u00180\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006S"
    }
    d2 = {
        "Lcom/gunes/tv/AddChannelListFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "isRadioMode",
        "",
        "()Z",
        "targetSource",
        "",
        "getTargetSource",
        "()Ljava/lang/String;",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;",
        "editIndex",
        "",
        "activeFilePicker",
        "currentSourceType",
        "Lcom/gunes/tv/AddChannelListFragment$SourceType;",
        "activeM3uFormat",
        "pickFile",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "Landroid/content/Intent;",
        "kotlin.jvm.PlatformType",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onViewCreated",
        "view",
        "getThemeColor",
        "attr",
        "selectSource",
        "type",
        "requestFormFocus",
        "updateCardDirectionalNavigation",
        "setupSourceCards",
        "detectFromClipboard",
        "extractXtreamFromUrl",
        "rawUrl",
        "updateM3uFormatChips",
        "format",
        "populateFieldsForEditing",
        "setupButtons",
        "setupExtras",
        "setupStandardButtons",
        "normalizeDirectMediaUrl",
        "fetchAndShowSelectionDialog",
        "username",
        "showCustomSelectionDialog",
        "githubLists",
        "",
        "Lcom/gunes/tv/GithubListInfo;",
        "processSelectedLists",
        "checkedItems",
        "",
        "handleIptvnatorJson",
        "jsonContent",
        "fallbackName",
        "finalUrl",
        "poster",
        "epg",
        "mainActivity",
        "Lcom/gunes/tv/MainActivity;",
        "onContinueAsNormalJson",
        "Lkotlin/Function0;",
        "onResume",
        "onDestroyView",
        "setupKeyboardAndScrollHandling",
        "scrollToFocusedView",
        "focusedView",
        "setupAllEditTextsFocusScroll",
        "viewGroup",
        "SourceType",
        "Companion",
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
.field public static final $stable:I

.field private static final ARG_EDIT_INDEX:Ljava/lang/String; = "edit_index"

.field private static final ARG_RADIO_MODE:Ljava/lang/String; = "is_radio_mode"

.field public static final Companion:Lcom/gunes/tv/AddChannelListFragment$Companion;


# instance fields
.field private _binding:Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

.field private activeFilePicker:Ljava/lang/String;

.field private activeM3uFormat:Ljava/lang/String;

.field private currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

.field private editIndex:I

.field private final pickFile:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$2s_aJyC0n3wSj82Yfiqtl2OMUm8(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$1(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$65arDteDcjU_5RZIaqR29kjsZCI(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupButtons$lambda$3(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$A6Sx06DW-TIsWSuYmwvfaRpIy90(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$6(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BDdSU09OsKXhMdV7vbPmAqj36bQ(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$1(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CC8N6UX_iwlHtEs0MPz0pAlmwhM(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->showCustomSelectionDialog$lambda$1(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DPlanlHMMzbOXWMq1I-9_FCnp70(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$2(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$GmsASRtXevf6YX82U50OHlLrAHk(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupButtons$lambda$0(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Ij0ExIx0fzbqwVs6PR_5gChlh3g(Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment;->handleIptvnatorJson$lambda$5(Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IsLr9JGzdi940yqMR1N-U_amCEE(Lcom/gunes/tv/AddChannelListFragment;Ljava/util/List;Lcom/gunes/tv/GithubListAdapter;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/AddChannelListFragment;->showCustomSelectionDialog$lambda$2(Lcom/gunes/tv/AddChannelListFragment;Ljava/util/List;Lcom/gunes/tv/GithubListAdapter;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JuZQ_eXzx9cvFsZQc1604_Ej9qY(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupExtras$lambda$4(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LS8e3MgzFWFi2NJBUbiPpDGcXeY(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$4(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Mv44pQKIIq9DhMeAIHvMmDNh4U4(Lcom/gunes/tv/AddChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/AddChannelListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N2y74MUvXyyGBteIZy3_uBIiMCM(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$3(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Two0MbutzP3blxHoq8IXT2NVFwE(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupButtons$lambda$4(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Uwb2raBdKV9vFzG6g8gUZYL7P3s(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$5(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VWS4f1hpNti37Yv-PUA7gGDmXwQ(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupExtras$lambda$2(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Vy8p3CddATkgccUd2_P8qg4hDMY(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$8(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$WOnIRyfog8NzxzBMAZu2hQUWVEk(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XVX-pyc9lqMYmiiCScxF3bC5EQY(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$7(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YNfQHNAJ0Ym2pqwrSazuS1-UY74(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$7(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_IxHdKDNgl_wlbj_u-Rf4rOVNTs(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupButtons$lambda$2(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_UOkq7gat7CIbbGrqhN1YN2uq78(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$0(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_ucY7JxRZ456iFviAKSYJJQzpXY(IZ)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->showCustomSelectionDialog$lambda$0(IZ)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$cNlazUJqqf3F69AlSOQtMGsOGb8(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$2(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eZL7lF8V4344_DmVGUzBYY1UihE(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$9(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fl7uvBBmcWZm7Hs4vrGDhdI3MjU(Lcom/gunes/tv/AddChannelListFragment;Landroidx/activity/result/ActivityResult;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->pickFile$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gacsS9a5H-lJ9V1FNUrBW8iYGK0(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$6(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$hVMOLwmXj2EI2pdQcJ4n40nAY7c(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/AddChannelListFragment;->handleIptvnatorJson$lambda$2(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hsZKEECrja1V23G-CT0x0FWobgc(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupKeyboardAndScrollHandling$lambda$0$0$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i32Gl0DSVeeSh9S8GXAwEzjYODU(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupAllEditTextsFocusScroll$lambda$0$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iNoBfX2UhhfwSgpgp3M8eYWlTic(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupButtons$lambda$5(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kCzPctnb3JDjPv_BtO27vQ5RF9k(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupAllEditTextsFocusScroll$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kkKzLrTbjOLxEkJL1P4tY4ChMFc(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupButtons$lambda$1(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oKTSwEcxhd6bz4yLj0A9dLvB88E(ILcom/gunes/tv/AddChannelListFragment;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/AddChannelListFragment;->setupKeyboardAndScrollHandling$lambda$0(ILcom/gunes/tv/AddChannelListFragment;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oP6S77Ki0kH0EnHY5ouorSDpHJA(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$12(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p-XNRv_oRzqSIp4ksqpT1l4y1W4(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$3(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qfnHvsHiyei6zVTlrGWQVlYdnJU(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupExtras$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qnL3iGHMBzb1wT3kIdFCINvsOEk(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$5(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$r3ednx7Q4UZRzSBcyKeI2k_A-xA(Landroid/widget/EditText;Lcom/gunes/tv/AddChannelListFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/AddChannelListFragment;->setupExtras$lambda$0$1(Landroid/widget/EditText;Lcom/gunes/tv/AddChannelListFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$sI6KUo_drId8TkLXbkGPfxfJW-s(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$8(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vn_e0CqBqJV41AD4UBffv6gJ2B8(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$10(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$wOA3A28jddkOMVfRge3UWMsWY3Y(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupExtras$lambda$1(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wfcBWrqRO9MLNXS_IMvHBoVTiwo(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->setupExtras$lambda$3(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xPKyt5Bi25l91O4UsRE5ioTQ5vM(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/AddChannelListFragment;->handleIptvnatorJson$lambda$4(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$zPAA9GXdxAe8Ki7ElI_-1FwzirM(Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment;->handleIptvnatorJson$lambda$3(Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$zjkUs8t7WHQS1RvWOLXxYRJzM0o(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$4(Lcom/gunes/tv/AddChannelListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$zs9TEWaD1ZEcTS1CMt_8XsgJcjY(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards$lambda$11(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AddChannelListFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment;->Companion:Lcom/gunes/tv/AddChannelListFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/AddChannelListFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    .line 61
    const-string v0, "m3u8"

    iput-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->activeFilePicker:Ljava/lang/String;

    .line 62
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    iput-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    .line 63
    const-string v0, "m3u"

    iput-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    .line 65
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string/jumbo v1, "registerForActivityResult(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$setupStandardButtons$lambda$4$saveAsNormalJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$4$saveAsNormalJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$showCustomSelectionDialog(Lcom/gunes/tv/AddChannelListFragment;Ljava/util/List;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->showCustomSelectionDialog(Ljava/util/List;)V

    return-void
.end method

.method private final detectFromClipboard()V
    .locals 8

    .line 413
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/content/ClipboardManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/content/ClipboardManager;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 414
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v2

    .line 415
    :goto_1
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_c

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_6

    .line 420
    :cond_2
    const-string/jumbo v4, "username="

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    const/4 v6, 0x2

    if-eqz v4, :cond_3

    const-string v4, "password="

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 421
    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v3, v1, v6, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 422
    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->extractXtreamFromUrl(Ljava/lang/String;)V

    .line 423
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_xtream_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 425
    :cond_3
    const-string v4, ".m3u"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, ".m3u8"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_b

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_5

    .line 431
    :cond_4
    const-string v4, ".json"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_a

    const-string v4, "/catalog.json"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_5

    goto/16 :goto_4

    .line 437
    :cond_5
    const-string v4, "portal.php"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_9

    const-string v4, ":8080/c"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_3

    .line 442
    :cond_6
    const-string v4, "http://"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_8

    const-string v4, "https://"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_2

    .line 448
    :cond_7
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/gunes/tv/R$string;->add_toast_clipboard_text_format:I

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 443
    :cond_8
    :goto_2
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v0, v1, v6, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 444
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 445
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_stream_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 438
    :cond_9
    :goto_3
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v0, v1, v6, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 439
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacPortalUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 440
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_mac_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 432
    :cond_a
    :goto_4
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v0, v1, v6, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 433
    const-string v0, "json"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    .line 434
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 435
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_json_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 426
    :cond_b
    :goto_5
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v0, v1, v6, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 427
    const-string v0, "m3u"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    .line 428
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 429
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_m3u_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 416
    :cond_c
    :goto_6
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_clipboard_empty:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final extractXtreamFromUrl(Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    .line 455
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 456
    const-string/jumbo v2, "username"

    invoke-virtual {v1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 457
    const-string v3, "password"

    invoke-virtual {v1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 458
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "://"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 460
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_4

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_4

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 461
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v4, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 462
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamUsername:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 463
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamPassword:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 464
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 465
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    const-string v2, "Xtream VIP"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 467
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->add_toast_xtream_extracted:I

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    .line 469
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    const-string v2, "?"

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {p1, v2, v4, v3, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "/get.php"

    invoke-static {v2, v5, v4, v3, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 470
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->add_toast_xtream_server_filled:I

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 473
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v2, p1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 474
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v2, Lcom/gunes/tv/R$string;->add_toast_xtream_server_transferred_format:I

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    const-string v1, ""

    :cond_5
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final fetchAndShowSelectionDialog(Ljava/lang/String;)V
    .locals 8

    .line 1024
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->isRadioMode()Z

    move-result v0

    const-string v1, "https://raw.githubusercontent.com/"

    if-eqz v0, :cond_0

    .line 1025
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/gunestv/refs/heads/main/radio2.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1027
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/gunestv/refs/heads/main/live2.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1030
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;

    const/4 v4, 0x0

    invoke-direct {v1, p0, v0, p1, v4}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;-><init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getThemeColor(I)I
    .locals 3

    .line 165
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 166
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 167
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1
.end method

.method private final handleIptvnatorJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/functions/Function0;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v7, p7

    .line 1269
    invoke-static {p1}, Lcom/gunes/tv/IptvnatorParserKt;->parseIptvnatorBackup(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1270
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1271
    invoke-interface {v7}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    .line 1275
    :cond_0
    check-cast v0, Ljava/lang/Iterable;

    .line 1460
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v8, 0x0

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    .line 1275
    invoke-virtual {v4}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalType()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "stalker"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalUrl()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-eqz v5, :cond_1

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getMacAddress()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_1

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_0

    :cond_3
    move-object v3, v8

    :cond_4
    move-object v1, v3

    check-cast v1, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    .line 1462
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    .line 1276
    invoke-virtual {v4}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalType()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "xtream"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v4}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getServerUrl()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-eqz v5, :cond_5

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {v4}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getUsername()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_5

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_1

    :cond_7
    move-object v3, v8

    :cond_8
    check-cast v3, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    .line 1278
    const-string v0, "getString(...)"

    if-eqz v1, :cond_9

    .line 1280
    sget v3, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_stalker_message:I

    .line 1281
    invoke-virtual {v1}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 1282
    invoke-virtual {v1}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalUrl()Ljava/lang/String;

    move-result-object v5

    .line 1283
    invoke-virtual {v1}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getMacAddress()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    .line 1279
    invoke-virtual {p0, v3, v4}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1283
    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1286
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1287
    sget v4, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_title:I

    invoke-virtual {v0, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1288
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v9

    .line 1289
    sget v10, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_add_mac:I

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda25;

    move-object v2, p0

    move-object v6, p2

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v3, p6

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v10, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1312
    sget v1, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_add_normal_json:I

    new-instance v3, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda26;

    invoke-direct {v3, v7}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda26;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1315
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {v0, v1, v8}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1316
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    :cond_9
    if-eqz v3, :cond_a

    .line 1319
    sget v1, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_xtream_message:I

    .line 1320
    invoke-virtual {v3}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 1321
    invoke-virtual {v3}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getServerUrl()Ljava/lang/String;

    move-result-object v5

    .line 1322
    invoke-virtual {v3}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getUsername()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    .line 1318
    invoke-virtual {p0, v1, v4}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1322
    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1325
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1326
    sget v4, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_title:I

    invoke-virtual {v0, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1327
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v9

    .line 1328
    sget v10, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_add_xtream:I

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;

    move-object v2, p0

    move-object v6, p2

    move-object v4, p4

    move-object/from16 v5, p5

    move-object v1, v3

    move-object/from16 v3, p6

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v10, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1352
    sget v1, Lcom/gunes/tv/R$string;->add_dialog_iptvnator_add_normal_json:I

    new-instance v2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda28;

    invoke-direct {v2, v7}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda28;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1355
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {v0, v1, v8}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1356
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 1358
    :cond_a
    invoke-interface {v7}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void
.end method

.method private static final handleIptvnatorJson$lambda$2(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 16

    move-object/from16 v0, p1

    .line 1291
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object/from16 v1, p5

    :cond_0
    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 1292
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPortalUrl()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1293
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getMacAddress()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1294
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v6, 0x0

    if-nez v2, :cond_1

    move-object v1, v6

    :cond_1
    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    .line 1295
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_2

    move-object v1, v6

    :cond_2
    move-object v9, v1

    check-cast v9, Ljava/lang/String;

    .line 1296
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :cond_3
    move-object v6, v1

    :goto_0
    move-object v10, v6

    check-cast v10, Ljava/lang/String;

    .line 1297
    invoke-virtual/range {p2 .. p2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    iget v2, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/Provider;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    :cond_4
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_5
    move-object v11, v1

    .line 1290
    new-instance v2, Lcom/gunes/tv/MacProvider;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v14, 0x18

    const/4 v15, 0x0

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    invoke-direct/range {v2 .. v15}, Lcom/gunes/tv/MacProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1301
    new-instance v1, Lcom/gunes/tv/Provider$Mac;

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/Provider$Mac;-><init>(Lcom/gunes/tv/MacProvider;Ljava/lang/String;)V

    .line 1302
    iget v3, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_6

    .line 1303
    invoke-virtual/range {p2 .. p2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    iget v4, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v3, v4, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1304
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v3, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    invoke-virtual {v2}, Lcom/gunes/tv/MacProvider;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 1306
    :cond_6
    invoke-virtual/range {p2 .. p2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1307
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v3, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    invoke-virtual {v2}, Lcom/gunes/tv/MacProvider;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1309
    :goto_1
    invoke-static/range {p2 .. p2}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 1310
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private static final handleIptvnatorJson$lambda$3(Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1313
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private static final handleIptvnatorJson$lambda$4(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 12

    .line 1330
    invoke-virtual {p0}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getTitle()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object/from16 v0, p5

    :cond_0
    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 1331
    invoke-virtual {p0}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getServerUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1332
    invoke-virtual {p0}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getUsername()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1333
    invoke-virtual {p0}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getPassword()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, ""

    :cond_1
    move-object v5, p0

    .line 1334
    invoke-direct {p1}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    move-object p0, v1

    :cond_2
    move-object v6, p0

    check-cast v6, Ljava/lang/String;

    .line 1335
    invoke-direct {p1}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_3

    move-object p0, v1

    :cond_3
    move-object v7, p0

    check-cast v7, Ljava/lang/String;

    .line 1336
    invoke-direct {p1}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    move-object v1, p0

    :goto_0
    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    .line 1337
    invoke-virtual {p2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p0

    iget v0, p1, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/Provider;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_6

    :cond_5
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_6
    move-object v9, p0

    .line 1329
    new-instance v1, Lcom/gunes/tv/XtreamProvider;

    move-object v10, p3

    move-object/from16 v11, p4

    invoke-direct/range {v1 .. v11}, Lcom/gunes/tv/XtreamProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1341
    new-instance p0, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/gunes/tv/Provider$Xtream;-><init>(Lcom/gunes/tv/XtreamProvider;Ljava/lang/String;)V

    .line 1342
    iget v0, p1, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_7

    .line 1343
    invoke-virtual {p2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    iget v2, p1, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v0, v2, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1344
    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 1346
    :cond_7
    invoke-virtual {p2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1347
    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1349
    :goto_1
    invoke-static {p2}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 1350
    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private static final handleIptvnatorJson$lambda$5(Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1353
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final normalizeDirectMediaUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1009
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1011
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "://"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1012
    const-string v1, "content:"

    invoke-static {v0, v1, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1013
    const-string v1, "file:"

    invoke-static {v0, v1, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1014
    const-string v0, "/"

    invoke-static {p1, v0, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1016
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/AddChannelListFragment;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {p0}, Lcom/google/android/material/card/MaterialCardView;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final pickFile$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroidx/activity/result/ActivityResult;)V
    .locals 8

    const-string v0, "AddChannelList"

    const-string/jumbo v1, "result"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getResultCode()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    .line 67
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getData()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 70
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 72
    const-string v2, "URI izni al\u0131namad\u0131"

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    :goto_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    iget-object v2, p0, Lcom/gunes/tv/AddChannelListFragment;->activeFilePicker:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x0

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_7

    :sswitch_0
    const-string v3, "json"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_7

    .line 90
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 91
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etJsonUrl:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 93
    :try_start_1
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_f

    check-cast p1, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    move-object v1, p1

    check-cast v1, Ljava/io/InputStream;

    .line 94
    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v1, v3, Ljava/io/BufferedReader;

    if-eqz v1, :cond_1

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v1, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v1

    :goto_1
    check-cast v3, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    move-object v1, v3

    check-cast v1, Ljava/io/BufferedReader;

    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 95
    invoke-static {v1}, Lcom/gunes/tv/IptvnatorParserKt;->isIptvnatorBackup(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 96
    invoke-static {v1}, Lcom/gunes/tv/IptvnatorParserKt;->parseIptvnatorBackup(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 97
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/IptvnatorPlaylistEntry;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/gunes/tv/IptvnatorPlaylistEntry;->getTitle()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_2
    move-object v1, v4

    .line 98
    :goto_2
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_5

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_4

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 99
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 102
    :cond_5
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 93
    :try_start_5
    invoke-static {p1, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto/16 :goto_8

    :catchall_0
    move-exception p0

    .line 94
    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_7
    invoke-static {v3, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p0

    .line 93
    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v1

    :try_start_9
    invoke-static {p1, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    :catch_1
    move-exception p0

    .line 104
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "JSON dosya ba\u015fl\u0131\u011f\u0131 okunamad\u0131: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto/16 :goto_8

    .line 76
    :sswitch_1
    const-string p1, "html"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_7

    .line 108
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 109
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etHtmlUrl:Landroid/widget/EditText;

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_8

    .line 76
    :sswitch_2
    const-string v0, "epg"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 78
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v2, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v2, :cond_7

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_4

    :cond_7
    move-object v0, v4

    .line 79
    :goto_4
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, ".gz"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v2, v3, v6, v5, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string/jumbo v2, "xml.gz"

    goto :goto_5

    :cond_8
    const-string/jumbo v2, "xml"

    :goto_5
    if-eqz v0, :cond_9

    .line 82
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "epg_"

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 80
    invoke-static {v0, p1, v2}, Lcom/gunes/tv/MainActivityChannelFetchKt;->copyUriToInternalStorage(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    :cond_9
    if-eqz v4, :cond_b

    .line 84
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_a

    goto :goto_6

    :cond_a
    move-object v1, p1

    .line 85
    :cond_b
    :goto_6
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etEpgSource:Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz p1, :cond_c

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 86
    :cond_c
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/gunes/tv/R$string;->add_toast_epg_selected:I

    invoke-static {p0, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_8

    .line 76
    :sswitch_3
    const-string p1, "direct"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_7

    .line 88
    :cond_d
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 111
    :cond_e
    :goto_7
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    :goto_8
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4f5e6417 -> :sswitch_3
        0x1891c -> :sswitch_2
        0x3107ab -> :sswitch_1
        0x31ece8 -> :sswitch_0
    .end sparse-switch
.end method

.method private final populateFieldsForEditing()V
    .locals 6

    .line 506
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    goto/16 :goto_8

    .line 507
    :cond_1
    iget v1, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    if-ltz v1, :cond_23

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_2

    goto/16 :goto_8

    .line 509
    :cond_2
    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Provider;

    .line 512
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 513
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 514
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    if-nez v3, :cond_3

    move-object v3, v4

    :cond_3
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 515
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etEpgSource:Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getEpgSource()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    move-object v3, v4

    :cond_4
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 516
    :cond_5
    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getEpgSource()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_6
    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_8

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_1

    .line 517
    :cond_7
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->optionalHeadersBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 518
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->headersChevron:Landroid/widget/TextView;

    sget v5, Lcom/gunes/tv/R$string;->add_chevron_hide:I

    invoke-virtual {p0, v5}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 522
    :cond_8
    :goto_1
    instance-of v1, v0, Lcom/gunes/tv/Provider$M3u8;

    const/4 v5, 0x2

    if-eqz v1, :cond_c

    .line 523
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v1, v3, v5, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 524
    const-string v1, "m3u"

    invoke-direct {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    .line 525
    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v1

    .line 526
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 527
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/M3u8Provider;->getSource()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 528
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/M3u8Provider;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_9

    move-object v2, v4

    :cond_9
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 529
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/M3u8Provider;->getReferer()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_a

    move-object v2, v4

    :cond_a
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 530
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/M3u8Provider;->getOrigin()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_2

    :cond_b
    move-object v4, v1

    :goto_2
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 531
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddM3u8:Landroid/widget/Button;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 533
    :cond_c
    instance-of v1, v0, Lcom/gunes/tv/Provider$Service;

    if-eqz v1, :cond_10

    .line 534
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v1, v3, v5, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 535
    const-string v1, "json"

    invoke-direct {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    .line 536
    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v1

    .line 537
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 538
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/ServiceProvider;->getUrl()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 539
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/ServiceProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_d

    move-object v2, v4

    :cond_d
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 540
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/ServiceProvider;->getReferer()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_e

    move-object v2, v4

    :cond_e
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 541
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/ServiceProvider;->getOrigin()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_f

    goto :goto_3

    :cond_f
    move-object v4, v1

    :goto_3
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 542
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddM3u8:Landroid/widget/Button;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 544
    :cond_10
    instance-of v1, v0, Lcom/gunes/tv/Provider$Html;

    if-eqz v1, :cond_14

    .line 545
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v1, v3, v5, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 546
    const-string v1, "html"

    invoke-direct {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    .line 547
    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$Html;->getHtmlProvider()Lcom/gunes/tv/HtmlProvider;

    move-result-object v1

    .line 548
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 549
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/HtmlProvider;->getSource()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 550
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/HtmlProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_11

    move-object v2, v4

    :cond_11
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 551
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/HtmlProvider;->getReferer()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_12

    move-object v2, v4

    :cond_12
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 552
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/HtmlProvider;->getOrigin()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_13

    goto :goto_4

    :cond_13
    move-object v4, v1

    :goto_4
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 553
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddM3u8:Landroid/widget/Button;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 555
    :cond_14
    instance-of v1, v0, Lcom/gunes/tv/Provider$Xtream;

    if-eqz v1, :cond_18

    .line 556
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v1, v3, v5, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 557
    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$Xtream;->getXtreamProvider()Lcom/gunes/tv/XtreamProvider;

    move-result-object v1

    .line 558
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 559
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 560
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamUsername:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getUsername()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 561
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamPassword:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getPassword()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 562
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_15

    move-object v2, v4

    :cond_15
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 563
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getReferer()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_16

    move-object v2, v4

    :cond_16
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 564
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/XtreamProvider;->getOrigin()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_17

    goto :goto_5

    :cond_17
    move-object v4, v1

    :goto_5
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 565
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddXtream:Landroid/widget/Button;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 567
    :cond_18
    instance-of v1, v0, Lcom/gunes/tv/Provider$Mac;

    if-eqz v1, :cond_1e

    .line 568
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v1, v3, v5, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 569
    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/Provider$Mac;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$Mac;->getMacProvider()Lcom/gunes/tv/MacProvider;

    move-result-object v1

    .line 570
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 571
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacPortalUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MacProvider;->getPortalUrl()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 572
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacAddress:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MacProvider;->getMacAddress()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 573
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacUsername:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MacProvider;->getUsername()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_19

    move-object v2, v4

    :cond_19
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 574
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacPassword:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MacProvider;->getPassword()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1a

    move-object v2, v4

    :cond_1a
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 575
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MacProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1b

    move-object v2, v4

    :cond_1b
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 576
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MacProvider;->getReferer()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1c

    move-object v2, v4

    :cond_1c
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 577
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MacProvider;->getOrigin()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1d

    goto :goto_6

    :cond_1d
    move-object v4, v1

    :goto_6
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 578
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddMac:Landroid/widget/Button;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 580
    :cond_1e
    instance-of v1, v0, Lcom/gunes/tv/Provider$MediaHub;

    if-eqz v1, :cond_22

    .line 581
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {p0, v1, v3, v5, v2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V

    .line 582
    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/Provider$MediaHub;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$MediaHub;->getMediaHubProvider()Lcom/gunes/tv/MediaHubProvider;

    move-result-object v1

    .line 583
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMediaHubName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 584
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMediaHubUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MediaHubProvider;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 585
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MediaHubProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1f

    move-object v2, v4

    :cond_1f
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 586
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MediaHubProvider;->getReferer()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_20

    move-object v2, v4

    :cond_20
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 587
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/MediaHubProvider;->getOrigin()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_21

    goto :goto_7

    :cond_21
    move-object v4, v1

    :goto_7
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 588
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddMediaHub:Landroid/widget/Button;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 521
    :cond_22
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_23
    :goto_8
    return-void
.end method

.method private final processSelectedLists(Ljava/util/List;[Z)V
    .locals 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/GithubListInfo;",
            ">;[Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 1099
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    instance-of v3, v2, Lcom/gunes/tv/MainActivity;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_1

    return-void

    .line 1103
    :cond_1
    array-length v3, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v6, v3, :cond_28

    .line 1104
    aget-boolean v10, v1, v6

    if-eqz v10, :cond_26

    move-object/from16 v10, p1

    .line 1105
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gunes/tv/GithubListInfo;

    .line 1106
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v13, "toLowerCase(...)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1107
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v9

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "processSelectedLists listInfo["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "]: name="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ua="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ref="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " org="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "HEADER_DEBUG"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1109
    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v4

    .line 1454
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v14, "mhub"

    const-string v15, "json"

    const-string v13, "mac"

    const-string/jumbo v1, "xtream"

    move-object/from16 v17, v2

    const-string v2, "mediahub"

    move/from16 v18, v3

    const-string v3, "m3u8"

    if-eqz v9, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1455
    check-cast v9, Lcom/gunes/tv/Provider;

    move-object/from16 v19, v4

    .line 1110
    invoke-virtual {v9}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v4

    move/from16 v20, v5

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 1111
    instance-of v4, v9, Lcom/gunes/tv/Provider$M3u8;

    if-eqz v4, :cond_2

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto :goto_3

    .line 1112
    :cond_2
    instance-of v4, v9, Lcom/gunes/tv/Provider$Service;

    if-eqz v4, :cond_3

    invoke-static {v12, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto :goto_3

    .line 1113
    :cond_3
    instance-of v4, v9, Lcom/gunes/tv/Provider$Xtream;

    if-eqz v4, :cond_4

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto :goto_3

    .line 1114
    :cond_4
    instance-of v4, v9, Lcom/gunes/tv/Provider$Mac;

    if-eqz v4, :cond_5

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto :goto_3

    .line 1115
    :cond_5
    instance-of v4, v9, Lcom/gunes/tv/Provider$MediaHub;

    if-eqz v4, :cond_7

    invoke-static {v12, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    :cond_6
    const/4 v4, 0x1

    goto :goto_3

    :cond_7
    const/4 v4, 0x0

    :goto_3
    if-eqz v4, :cond_8

    move/from16 v5, v20

    goto :goto_4

    :cond_8
    add-int/lit8 v5, v20, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, v17

    move/from16 v3, v18

    move-object/from16 v4, v19

    goto :goto_2

    :cond_9
    const/4 v5, -0x1

    .line 1120
    :goto_4
    const-string/jumbo v4, "toUpperCase(...)"

    const-string v9, "http://"

    move/from16 v19, v6

    const-string v6, "http"

    move/from16 v20, v7

    const/4 v7, -0x1

    if-eq v5, v7, :cond_1d

    .line 1121
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v7

    invoke-static {v7, v5}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/Provider;

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_a
    const/4 v7, 0x0

    .line 1122
    :goto_5
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v16

    move-object/from16 v21, v7

    const-string/jumbo v7, "toString(...)"

    sparse-switch v16, :sswitch_data_0

    goto/16 :goto_d

    :sswitch_0
    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    goto/16 :goto_d

    :sswitch_1
    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_d

    .line 1123
    :cond_b
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$M3u8;

    .line 1124
    new-instance v22, Lcom/gunes/tv/M3u8Provider;

    .line 1125
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v23

    .line 1126
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v24

    .line 1128
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v26

    .line 1129
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v27

    .line 1130
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v28

    if-nez v21, :cond_c

    .line 1131
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v29, v3

    goto :goto_6

    :cond_c
    move-object/from16 v29, v21

    .line 1132
    :goto_6
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_d

    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Provider;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    :cond_d
    move-object/from16 v30, v3

    const/16 v32, 0x100

    const/16 v33, 0x0

    const/16 v25, 0x0

    const/16 v31, 0x0

    .line 1124
    invoke-direct/range {v22 .. v33}, Lcom/gunes/tv/M3u8Provider;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v22

    .line 1134
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1123
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$M3u8;-><init>(Lcom/gunes/tv/M3u8Provider;Ljava/lang/String;)V

    invoke-interface {v1, v5, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d

    .line 1122
    :sswitch_2
    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto/16 :goto_d

    .line 1136
    :cond_e
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$Service;

    .line 1137
    new-instance v22, Lcom/gunes/tv/ServiceProvider;

    .line 1138
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v23

    .line 1139
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v24

    .line 1140
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v25

    .line 1141
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v26

    .line 1142
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v27

    if-nez v21, :cond_f

    .line 1143
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v28, v3

    goto :goto_7

    :cond_f
    move-object/from16 v28, v21

    .line 1144
    :goto_7
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_10

    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Provider;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    :cond_10
    move-object/from16 v29, v3

    const/16 v31, 0x80

    const/16 v32, 0x0

    const/16 v30, 0x0

    .line 1137
    invoke-direct/range {v22 .. v32}, Lcom/gunes/tv/ServiceProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v22

    .line 1146
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1136
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$Service;-><init>(Lcom/gunes/tv/ServiceProvider;Ljava/lang/String;)V

    invoke-interface {v1, v5, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d

    .line 1122
    :sswitch_3
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto/16 :goto_d

    .line 1165
    :cond_11
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getMac()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 1166
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v12, 0x0

    invoke-static {v1, v6, v12, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    :cond_12
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    :goto_8
    move-object/from16 v24, v1

    .line 1167
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$Mac;

    .line 1168
    new-instance v22, Lcom/gunes/tv/MacProvider;

    .line 1169
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v23

    .line 1171
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getMac()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v29, 0x4

    const/16 v30, 0x0

    const-string v26, "-"

    const-string v27, ":"

    const/16 v28, 0x0

    move-object/from16 v25, v3

    invoke-static/range {v25 .. v30}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v25

    .line 1172
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUsername()Ljava/lang/String;

    move-result-object v26

    .line 1173
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPassword()Ljava/lang/String;

    move-result-object v27

    .line 1174
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v28

    .line 1175
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v29

    .line 1176
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v30

    if-nez v21, :cond_13

    .line 1177
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v31, v3

    goto :goto_9

    :cond_13
    move-object/from16 v31, v21

    .line 1178
    :goto_9
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_14

    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Provider;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    :cond_14
    move-object/from16 v32, v3

    const/16 v34, 0x400

    const/16 v35, 0x0

    const/16 v33, 0x0

    .line 1168
    invoke-direct/range {v22 .. v35}, Lcom/gunes/tv/MacProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v22

    .line 1180
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1167
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$Mac;-><init>(Lcom/gunes/tv/MacProvider;Ljava/lang/String;)V

    invoke-interface {v1, v5, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d

    .line 1122
    :sswitch_4
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto/16 :goto_d

    .line 1148
    :cond_15
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUsername()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1c

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPassword()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 1149
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v12, 0x0

    invoke-static {v1, v6, v12, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_a

    :cond_16
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    :goto_a
    move-object/from16 v24, v1

    .line 1150
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$Xtream;

    .line 1151
    new-instance v22, Lcom/gunes/tv/XtreamProvider;

    .line 1152
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v23

    .line 1154
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUsername()Ljava/lang/String;

    move-result-object v25

    .line 1155
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPassword()Ljava/lang/String;

    move-result-object v26

    .line 1156
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v27

    .line 1157
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v28

    .line 1158
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v29

    if-nez v21, :cond_17

    .line 1159
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v30, v3

    goto :goto_b

    :cond_17
    move-object/from16 v30, v21

    .line 1160
    :goto_b
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_18

    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Provider;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    :cond_18
    move-object/from16 v31, v3

    const/16 v33, 0x200

    const/16 v34, 0x0

    const/16 v32, 0x0

    .line 1151
    invoke-direct/range {v22 .. v34}, Lcom/gunes/tv/XtreamProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v22

    .line 1162
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1150
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$Xtream;-><init>(Lcom/gunes/tv/XtreamProvider;Ljava/lang/String;)V

    invoke-interface {v1, v5, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 1122
    :sswitch_5
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_d

    .line 1184
    :cond_19
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$MediaHub;

    .line 1185
    new-instance v22, Lcom/gunes/tv/MediaHubProvider;

    .line 1186
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v23

    .line 1187
    sget-object v3, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 1189
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v26

    .line 1190
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v27

    .line 1191
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v28

    if-nez v21, :cond_1a

    .line 1192
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v29, v3

    goto :goto_c

    :cond_1a
    move-object/from16 v29, v21

    .line 1193
    :goto_c
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1b

    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Provider;

    invoke-virtual {v3}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    :cond_1b
    move-object/from16 v30, v3

    const/16 v32, 0x100

    const/16 v33, 0x0

    .line 1185
    const-string v25, "iptv"

    const/16 v31, 0x0

    invoke-direct/range {v22 .. v33}, Lcom/gunes/tv/MediaHubProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v22

    .line 1195
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1184
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$MediaHub;-><init>(Lcom/gunes/tv/MediaHubProvider;Ljava/lang/String;)V

    invoke-interface {v1, v5, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1c
    :goto_d
    add-int/lit8 v8, v8, 0x1

    move/from16 v7, v20

    goto/16 :goto_10

    .line 1201
    :cond_1d
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_1

    :goto_e
    goto/16 :goto_15

    :sswitch_6
    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_e

    :cond_1e
    const/4 v3, 0x0

    goto/16 :goto_13

    :sswitch_7
    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    goto :goto_e

    .line 1203
    :cond_1f
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$M3u8;

    .line 1204
    new-instance v21, Lcom/gunes/tv/M3u8Provider;

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v25

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v29

    const/16 v31, 0x140

    const/16 v32, 0x0

    const/16 v24, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    invoke-direct/range {v21 .. v32}, Lcom/gunes/tv/M3u8Provider;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v21

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1203
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$M3u8;-><init>(Lcom/gunes/tv/M3u8Provider;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 1201
    :sswitch_8
    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    goto :goto_e

    .line 1208
    :cond_20
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$Service;

    .line 1209
    new-instance v21, Lcom/gunes/tv/ServiceProvider;

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v24

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v25

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v28

    const/16 v30, 0xa0

    const/16 v31, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    invoke-direct/range {v21 .. v31}, Lcom/gunes/tv/ServiceProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v21

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1208
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$Service;-><init>(Lcom/gunes/tv/ServiceProvider;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_f
    add-int/lit8 v7, v20, 0x1

    :goto_10
    const/4 v3, 0x0

    goto/16 :goto_17

    .line 1201
    :sswitch_9
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_e

    .line 1221
    :cond_21
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getMac()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 1222
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v12, 0x0

    invoke-static {v1, v6, v12, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_11

    :cond_22
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    :goto_11
    move-object/from16 v23, v1

    .line 1223
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$Mac;

    .line 1224
    new-instance v21, Lcom/gunes/tv/MacProvider;

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getMac()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v28, 0x4

    const/16 v29, 0x0

    const-string v25, "-"

    const-string v26, ":"

    const/16 v27, 0x0

    move-object/from16 v24, v3

    invoke-static/range {v24 .. v29}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v24

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUsername()Ljava/lang/String;

    move-result-object v25

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPassword()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v28

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v29

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v31

    const/16 v33, 0x500

    const/16 v34, 0x0

    const/16 v30, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v21 .. v34}, Lcom/gunes/tv/MacProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v21

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    .line 1223
    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Provider$Mac;-><init>(Lcom/gunes/tv/MacProvider;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_f

    .line 1201
    :sswitch_a
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    goto/16 :goto_e

    .line 1213
    :cond_23
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUsername()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_27

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPassword()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 1214
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v12, 0x0

    invoke-static {v1, v6, v12, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_12

    :cond_24
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    :goto_12
    move-object/from16 v23, v1

    .line 1215
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/Provider$Xtream;

    .line 1216
    new-instance v21, Lcom/gunes/tv/XtreamProvider;

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUsername()Ljava/lang/String;

    move-result-object v24

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPassword()Ljava/lang/String;

    move-result-object v25

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v28

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v30

    const/16 v32, 0x280

    const/16 v33, 0x0

    const/16 v29, 0x0

    const/16 v31, 0x0

    invoke-direct/range {v21 .. v33}, Lcom/gunes/tv/XtreamProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v4, v21

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v5

    .line 1215
    invoke-direct {v2, v4, v5}, Lcom/gunes/tv/Provider$Xtream;-><init>(Lcom/gunes/tv/XtreamProvider;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :sswitch_b
    const/4 v3, 0x0

    .line 1201
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    goto :goto_16

    .line 1229
    :cond_25
    :goto_13
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    .line 1230
    new-instance v2, Lcom/gunes/tv/Provider$MediaHub;

    .line 1231
    new-instance v21, Lcom/gunes/tv/MediaHubProvider;

    .line 1232
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v22

    .line 1233
    sget-object v4, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 1235
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v25

    .line 1236
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v26

    .line 1237
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v27

    .line 1238
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v29

    const/16 v31, 0x140

    const/16 v32, 0x0

    .line 1231
    const-string v24, "iptv"

    const/16 v28, 0x0

    const/16 v30, 0x0

    invoke-direct/range {v21 .. v32}, Lcom/gunes/tv/MediaHubProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v4, v21

    .line 1240
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v5

    .line 1230
    invoke-direct {v2, v4, v5}, Lcom/gunes/tv/Provider$MediaHub;-><init>(Lcom/gunes/tv/MediaHubProvider;Ljava/lang/String;)V

    .line 1229
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_14
    add-int/lit8 v7, v20, 0x1

    goto :goto_17

    :cond_26
    move-object/from16 v10, p1

    move-object/from16 v17, v2

    move/from16 v18, v3

    move/from16 v19, v6

    move/from16 v20, v7

    :cond_27
    :goto_15
    const/4 v3, 0x0

    :goto_16
    move/from16 v7, v20

    :goto_17
    add-int/lit8 v6, v19, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, v17

    move/from16 v3, v18

    goto/16 :goto_1

    :cond_28
    move-object/from16 v17, v2

    move/from16 v20, v7

    if-gtz v20, :cond_2a

    if-lez v8, :cond_29

    goto :goto_18

    .line 1256
    :cond_29
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_no_action_performed:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v12, 0x0

    invoke-static {v1, v2, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1251
    :cond_2a
    :goto_18
    invoke-static/range {v17 .. v17}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 1252
    sget v1, Lcom/gunes/tv/R$string;->toast_added_and_updated_summary_format:I

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1253
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1254
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x35b0956f -> :sswitch_5
        -0x2ca27565 -> :sswitch_4
        0x1a54f -> :sswitch_3
        0x31ece8 -> :sswitch_2
        0x325a49 -> :sswitch_1
        0x332168 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x35b0956f -> :sswitch_b
        -0x2ca27565 -> :sswitch_a
        0x1a54f -> :sswitch_9
        0x31ece8 -> :sswitch_8
        0x325a49 -> :sswitch_7
        0x332168 -> :sswitch_6
    .end sparse-switch
.end method

.method private final scrollToFocusedView(Landroid/view/View;)V
    .locals 3

    .line 1413
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 1414
    :cond_1
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1415
    invoke-virtual {p1, v1}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 1416
    invoke-virtual {v0, p1, v1}, Landroid/widget/ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    const/16 p1, 0x48

    int-to-float p1, p1

    .line 1418
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v2

    float-to-int p1, p1

    .line 1419
    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p1

    const/4 p1, 0x0

    invoke-static {v1, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    .line 1420
    invoke-virtual {v0, p1, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method public static synthetic selectSource$default(Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/AddChannelListFragment$SourceType;ZILjava/lang/Object;)V
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 174
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: selectSource"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final setupAllEditTextsFocusScroll(Landroid/view/ViewGroup;)V
    .locals 4

    .line 1424
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 1425
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1426
    instance-of v3, v2, Landroid/widget/EditText;

    if-eqz v3, :cond_0

    .line 1427
    check-cast v2, Landroid/widget/EditText;

    new-instance v3, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static {v2, v3}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvInputFocus(Landroid/widget/EditText;Lkotlin/jvm/functions/Function1;)V

    goto :goto_1

    .line 1434
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 1435
    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Lcom/gunes/tv/AddChannelListFragment;->setupAllEditTextsFocusScroll(Landroid/view/ViewGroup;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static final setupAllEditTextsFocusScroll$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)Lkotlin/Unit;
    .locals 2

    const-string/jumbo v0, "v"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1428
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    const-wide/16 p0, 0xb4

    invoke-virtual {v0, v1, p0, p1}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1433
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupAllEditTextsFocusScroll$lambda$0$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 1

    .line 1429
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1430
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->scrollToFocusedView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final setupButtons()V
    .locals 7

    .line 595
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupExtras()V

    .line 596
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons()V

    .line 599
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnExtractXtreamFromM3u:Landroid/widget/Button;

    const-string v1, "btnExtractXtreamFromM3u"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 600
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatM3u:Landroid/widget/TextView;

    const-string v5, "chipFormatM3u"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda32;

    invoke-direct {v5, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda32;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda34;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static {v0, v5, v6}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvChipFocus(Landroid/widget/TextView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 604
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    const-string v5, "chipFormatJson"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda35;

    invoke-direct {v5, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda35;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda36;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static {v0, v5, v6}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvChipFocus(Landroid/widget/TextView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 608
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatHtml:Landroid/widget/TextView;

    const-string v5, "chipFormatHtml"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda37;

    invoke-direct {v5, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda37;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda38;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static {v0, v5, v6}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvChipFocus(Landroid/widget/TextView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 612
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnToggleOptionalHeaders:Landroid/widget/LinearLayout;

    const-string v5, "btnToggleOptionalHeaders"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    const v5, 0x3f828f5c    # 1.02f

    const/4 v6, 0x2

    invoke-static {v0, v5, v2, v6, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 613
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddXtream:Landroid/widget/Button;

    const-string v5, "btnAddXtream"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 614
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddM3u8:Landroid/widget/Button;

    const-string v5, "btnAddM3u8"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 615
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddJson:Landroid/widget/Button;

    const-string v5, "btnAddJson"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 616
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddHtml:Landroid/widget/Button;

    const-string v5, "btnAddHtml"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 617
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddMac:Landroid/widget/Button;

    const-string v5, "btnAddMac"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 618
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddMediaHub:Landroid/widget/Button;

    const-string v5, "btnAddMediaHub"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 619
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnBulkAdd:Landroid/widget/Button;

    const-string v5, "btnBulkAdd"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 620
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnPlayDirectMedia:Landroid/widget/Button;

    const-string v5, "btnPlayDirectMedia"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 621
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnSelectDirectMediaFile:Landroid/widget/Button;

    const-string v5, "btnSelectDirectMediaFile"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 622
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnSelectM3u8File:Landroid/widget/Button;

    const-string v5, "btnSelectM3u8File"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 623
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnSelectJsonFile:Landroid/widget/Button;

    const-string v5, "btnSelectJsonFile"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 624
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnPickEpgFile:Landroid/widget/Button;

    if-eqz v0, :cond_0

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 625
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnClearEpg:Landroid/widget/Button;

    if-eqz v0, :cond_1

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private static final setupButtons$lambda$0(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 601
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v0, "m3u"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final setupButtons$lambda$1(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 1

    .line 602
    const-string v0, "m3u"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupButtons$lambda$2(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 605
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v0, "json"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final setupButtons$lambda$3(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 1

    .line 606
    const-string v0, "json"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupButtons$lambda$4(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 609
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v0, "html"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final setupButtons$lambda$5(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 1

    .line 610
    const-string v0, "html"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupExtras()V
    .locals 2

    .line 630
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnExtractXtreamFromM3u:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 654
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatM3u:Landroid/widget/TextView;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 655
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 656
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatHtml:Landroid/widget/TextView;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 659
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnToggleOptionalHeaders:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupExtras$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 5

    .line 631
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Landroid/content/ClipboardManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Landroid/content/ClipboardManager;

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 632
    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v1

    .line 633
    :goto_1
    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_4

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const-string/jumbo v3, "username="

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    invoke-static {v2, v3, v0, v4, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "get.php"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v0, v4, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 634
    :cond_3
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->extractXtreamFromUrl(Ljava/lang/String;)V

    return-void

    .line 636
    :cond_4
    :goto_2
    new-instance p1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 637
    const-string v0, "http://server:port/get.php?username=...&password=..."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 638
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 640
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 641
    sget v2, Lcom/gunes/tv/R$string;->add_dialog_extract_xtream_title:I

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 642
    sget v2, Lcom/gunes/tv/R$string;->add_dialog_extract_xtream_message:I

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 643
    move-object v2, p1

    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 644
    sget v2, Lcom/gunes/tv/R$string;->add_dialog_extract_xtream_action:I

    new-instance v3, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda24;

    invoke-direct {v3, p1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda24;-><init>(Landroid/widget/EditText;Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 648
    sget p1, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 649
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final setupExtras$lambda$0$1(Landroid/widget/EditText;Lcom/gunes/tv/AddChannelListFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 645
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 646
    move-object p2, p0

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_0

    invoke-direct {p1, p0}, Lcom/gunes/tv/AddChannelListFragment;->extractXtreamFromUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static final setupExtras$lambda$1(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    .line 654
    const-string p1, "m3u"

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    return-void
.end method

.method private static final setupExtras$lambda$2(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    .line 655
    const-string p1, "json"

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    return-void
.end method

.method private static final setupExtras$lambda$3(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    .line 656
    const-string p1, "html"

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    return-void
.end method

.method private static final setupExtras$lambda$4(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 2

    .line 660
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->optionalHeadersBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 661
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->optionalHeadersBox:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 662
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->headersChevron:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    sget p1, Lcom/gunes/tv/R$string;->add_chevron_show:I

    goto :goto_1

    :cond_2
    sget p1, Lcom/gunes/tv/R$string;->add_chevron_hide:I

    :goto_1
    invoke-virtual {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final setupKeyboardAndScrollHandling()V
    .locals 4

    .line 1379
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 1380
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setScrollContainer(Z)V

    const/4 v1, 0x0

    .line 1381
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 1383
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    .line 1385
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    new-instance v3, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda40;

    invoke-direct {v3, v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda40;-><init>(ILcom/gunes/tv/AddChannelListFragment;)V

    invoke-static {v2, v3}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 1409
    check-cast v0, Landroid/view/ViewGroup;

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->setupAllEditTextsFocusScroll(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private static final setupKeyboardAndScrollHandling$lambda$0(ILcom/gunes/tv/AddChannelListFragment;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 5

    const-string/jumbo v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "insets"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1386
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {p3, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    const-string v1, "getInsets(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1387
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->navigationBars()I

    move-result v2

    invoke-virtual {p3, v2}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1388
    iget v1, v0, Landroidx/core/graphics/Insets;->bottom:I

    if-lez v1, :cond_0

    iget v1, v0, Landroidx/core/graphics/Insets;->bottom:I

    goto :goto_0

    :cond_0
    iget v1, v2, Landroidx/core/graphics/Insets;->bottom:I

    .line 1391
    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    .line 1392
    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 1393
    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    add-int/2addr p0, v1

    .line 1390
    invoke-virtual {p2, v2, v3, v4, p0}, Landroid/view/View;->setPadding(IIII)V

    .line 1397
    iget p0, v0, Landroidx/core/graphics/Insets;->bottom:I

    if-lez p0, :cond_1

    .line 1398
    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1399
    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda39;

    invoke-direct {v0, p1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda39;-><init>(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V

    const-wide/16 p0, 0x78

    invoke-virtual {p2, v0, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-object p3
.end method

.method private static final setupKeyboardAndScrollHandling$lambda$0$0$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 1

    .line 1400
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1401
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->scrollToFocusedView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final setupSourceCards()V
    .locals 9

    .line 368
    sget v0, Lcom/gunes/tv/R$attr;->appAccentColor:I

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v3

    .line 369
    sget v0, Lcom/gunes/tv/R$attr;->appBorderColor:I

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v4

    .line 371
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceXtream"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda41;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda41;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 377
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceM3u"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda42;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda43;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda43;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 383
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceMac"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda44;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda45;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda45;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 389
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceMediahub"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda46;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda46;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 395
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceBulk"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 401
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceDirect"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda22;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 408
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnClipboardDetect:Landroid/widget/Button;

    const-string v1, "btnClipboardDetect"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const v3, 0x3f866666    # 1.05f

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 409
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnClipboardDetect:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda33;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupSourceCards$lambda$0(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 372
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$1(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 2

    .line 375
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$10(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 402
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$11(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 2

    .line 405
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$12(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    .line 409
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->detectFromClipboard()V

    return-void
.end method

.method private static final setupSourceCards$lambda$2(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 378
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$3(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 2

    .line 381
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$4(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 384
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$5(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 2

    .line 387
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$6(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 390
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$7(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 2

    .line 393
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$8(Lcom/gunes/tv/AddChannelListFragment;)Z
    .locals 1

    .line 396
    iget-object p0, p0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$9(Lcom/gunes/tv/AddChannelListFragment;)Lkotlin/Unit;
    .locals 2

    .line 399
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupStandardButtons()V
    .locals 2

    .line 668
    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    .line 694
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnSelectDirectMediaFile:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 695
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnSelectM3u8File:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 696
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnSelectJsonFile:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 698
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnPickEpgFile:Landroid/widget/Button;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 723
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnClearEpg:Landroid/widget/Button;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 727
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnPlayDirectMedia:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 750
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddM3u8:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 874
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddXtream:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 913
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddMac:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 959
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnAddMediaHub:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 998
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnBulkAdd:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupStandardButtons$lambda$0(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 6

    .line 670
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentDirectMedia:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const-string v0, "direct"

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    .line 671
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentM3u:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v1, "json"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 672
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentM3u:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v1, "html"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 673
    :cond_2
    const-string v1, "m3u8"

    .line 669
    :goto_0
    iput-object v1, p0, Lcom/gunes/tv/AddChannelListFragment;->activeFilePicker:Ljava/lang/String;

    .line 675
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 676
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 677
    iget-object v2, p0, Lcom/gunes/tv/AddChannelListFragment;->activeFilePicker:Ljava/lang/String;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string/jumbo v3, "video/*"

    const-string v4, "*/*"

    if-eqz v2, :cond_3

    move-object v2, v3

    goto :goto_1

    :cond_3
    move-object v2, v4

    :goto_1
    invoke-virtual {p1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x1

    .line 678
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v5, 0x40

    .line 679
    invoke-virtual {p1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 681
    :try_start_0
    iget-object v5, p0, Lcom/gunes/tv/AddChannelListFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v5, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 683
    :catch_0
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v5, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 684
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 685
    iget-object v1, p0, Lcom/gunes/tv/AddChannelListFragment;->activeFilePicker:Ljava/lang/String;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    move-object v3, v4

    :goto_2
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 686
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 688
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 690
    :catch_1
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_file_picker_error:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_3
    return-void
.end method

.method private static final setupStandardButtons$lambda$1(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 9

    .line 699
    const-string p1, "epg"

    iput-object p1, p0, Lcom/gunes/tv/AddChannelListFragment;->activeFilePicker:Ljava/lang/String;

    .line 700
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 701
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 702
    const-string v1, "*/*"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 703
    const-string/jumbo v2, "text/xml"

    const-string v3, "application/xml"

    const-string v4, "application/gzip"

    const-string v5, "application/x-gzip"

    filled-new-array {v2, v3, v4, v5, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "android.intent.extra.MIME_TYPES"

    invoke-virtual {p1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const/4 v6, 0x1

    .line 704
    invoke-virtual {p1, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v8, 0x40

    .line 705
    invoke-virtual {p1, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 708
    :try_start_0
    iget-object v8, p0, Lcom/gunes/tv/AddChannelListFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v8, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 711
    :catch_0
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v8, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 712
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 713
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 714
    filled-new-array {v2, v3, v4, v5, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 715
    invoke-virtual {p1, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 717
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 719
    :catch_1
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_file_picker_error:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private static final setupStandardButtons$lambda$2(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 0

    .line 724
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etEpgSource:Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz p0, :cond_0

    const-string p1, ""

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private static final setupStandardButtons$lambda$3(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 24

    move-object/from16 v0, p0

    .line 728
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 729
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    .line 730
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_enter_media_url_or_select_video:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 733
    :cond_0
    invoke-direct {v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->normalizeDirectMediaUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 735
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etDirectMediaName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_1

    .line 736
    sget v1, Lcom/gunes/tv/R$string;->ui_tek_link_oynatma:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "getString(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 735
    :cond_1
    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 738
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v1

    .line 739
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v4}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_2

    goto :goto_0

    :cond_2
    move-object v4, v6

    :goto_0
    if-eqz v4, :cond_3

    const-string v5, "User-Agent"

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 740
    :cond_3
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v4}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_4

    goto :goto_1

    :cond_4
    move-object v4, v6

    :goto_1
    if-eqz v4, :cond_5

    const-string v5, "Referer"

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 741
    :cond_5
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v4}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_6

    goto :goto_2

    :cond_6
    move-object v4, v6

    :goto_2
    if-eqz v4, :cond_7

    const-string v5, "Origin"

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 738
    :cond_7
    invoke-static {v1}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    .line 743
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 744
    sget v1, Lcom/gunes/tv/R$id;->main_content:I

    move v5, v1

    sget-object v1, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    const v19, 0xfff8

    const/16 v20, 0x0

    move v7, v5

    const/4 v5, 0x0

    move-object v9, v6

    move v8, v7

    const-wide/16 v6, 0x0

    move v10, v8

    const/4 v8, 0x0

    move-object v11, v9

    const/4 v9, 0x0

    move v12, v10

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    move v14, v12

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    move/from16 v16, v14

    const/4 v14, 0x0

    move-object/from16 v17, v15

    const/4 v15, 0x0

    move/from16 v18, v16

    const/16 v16, 0x0

    move-object/from16 v21, v17

    const/16 v17, 0x0

    move/from16 v22, v18

    const/16 v18, 0x0

    move/from16 v23, v22

    invoke-static/range {v1 .. v20}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstanceForDirectMedia$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    move/from16 v14, v23

    invoke-virtual {v0, v14, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const/4 v15, 0x0

    .line 745
    invoke-virtual {v0, v15}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 746
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private static final setupStandardButtons$lambda$4(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 20

    move-object/from16 v7, p0

    .line 751
    invoke-direct {v7}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 752
    invoke-direct {v7}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 753
    invoke-direct {v7}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    :cond_0
    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .line 754
    invoke-direct {v7}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x0

    :cond_1
    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    .line 755
    invoke-direct {v7}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_2

    const/4 v0, 0x0

    :cond_2
    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 756
    invoke-direct {v7}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_3

    const/4 v0, 0x0

    :cond_3
    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    .line 757
    invoke-direct {v7}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etEpgSource:Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_4

    const/4 v0, 0x0

    :cond_4
    check-cast v0, Ljava/lang/String;

    move-object v13, v9

    move-object v9, v0

    goto :goto_0

    :cond_5
    move-object v13, v9

    const/4 v9, 0x0

    .line 759
    :goto_0
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v14, 0x0

    if-nez v0, :cond_6

    goto :goto_1

    :cond_6
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 760
    :goto_1
    invoke-virtual {v7}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_missing_information:I

    invoke-virtual {v7, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 764
    :cond_7
    invoke-virtual {v7}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v2, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v2, :cond_8

    check-cast v0, Lcom/gunes/tv/MainActivity;

    move-object v15, v0

    goto :goto_2

    :cond_8
    const/4 v15, 0x0

    :goto_2
    if-nez v15, :cond_9

    return-void

    .line 766
    :cond_9
    iget-object v0, v7, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    .line 767
    const-string v2, "json"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "_"

    const-string v5, "parse(...)"

    const-string v6, "content://"

    if-eqz v2, :cond_e

    const/4 v0, 0x1

    .line 768
    invoke-static {v3, v6, v0}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 770
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v3, v2

    .line 771
    const-string v2, " "

    move-object/from16 v16, v3

    const-string v3, "_"

    move-object/from16 v17, v4

    const/4 v4, 0x0

    move-object/from16 v8, v16

    move-object/from16 v0, v17

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 769
    invoke-static {v15, v8, v0}, Lcom/gunes/tv/MainActivityChannelFetchKt;->copyUriToInternalStorage(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 773
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    .line 774
    :cond_a
    invoke-virtual {v7}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_file_copy_failed:I

    invoke-virtual {v7, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_b
    :goto_3
    move-object v2, v3

    .line 802
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v0, "http://"

    const/4 v3, 0x1

    invoke-static {v2, v0, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "https://"

    invoke-static {v2, v0, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    .line 803
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_c

    move-object v8, v0

    goto :goto_4

    :cond_c
    const/4 v8, 0x0

    :goto_4
    if-eqz v8, :cond_d

    .line 808
    :try_start_0
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v8, v0}, Lkotlin/io/FilesKt;->readText(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v14

    .line 809
    invoke-static {v14}, Lcom/gunes/tv/IptvnatorParserKt;->isIptvnatorBackup(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 810
    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    move-object v4, v10

    move-object v5, v11

    move-object v8, v12

    move-object v3, v13

    move-object v6, v15

    :try_start_1
    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object v13, v3

    move-object v10, v5

    move-object v7, v6

    move-object v6, v9

    move-object v9, v4

    :try_start_2
    check-cast v0, Lkotlin/jvm/functions/Function0;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v3, v1

    move-object v4, v2

    move-object v5, v8

    move-object v2, v14

    move-object/from16 v1, p0

    move-object v8, v0

    :try_start_3
    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/AddChannelListFragment;->handleIptvnatorJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/functions/Function0;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object v1, v3

    move-object v2, v4

    move-object v8, v5

    goto :goto_5

    :catch_1
    move-exception v0

    goto :goto_5

    :catch_2
    move-exception v0

    move-object v13, v3

    move-object v10, v5

    move-object v7, v6

    move-object v6, v9

    move-object v9, v4

    goto :goto_5

    :catch_3
    move-exception v0

    move-object v6, v9

    move-object v9, v10

    move-object v10, v11

    move-object v8, v12

    move-object v7, v15

    .line 814
    :goto_5
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Yerel JSON dosyas\u0131 kontrol edilirken hata: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "AddChannelList"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v4, v9

    move-object v5, v10

    move-object v3, v13

    move-object v9, v6

    move-object v6, v7

    move-object/from16 v7, p0

    goto :goto_6

    :cond_d
    move-object v6, v9

    move-object v9, v10

    move-object/from16 v7, p0

    move-object v4, v9

    move-object v5, v11

    move-object v8, v12

    move-object v3, v13

    move-object v9, v6

    move-object v6, v15

    .line 817
    :goto_6
    invoke-static/range {v1 .. v9}, Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons$lambda$4$saveAsNormalJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    move-object v2, v11

    move-object v11, v7

    move-object v7, v2

    move-object v2, v0

    move-object v0, v4

    move-object v4, v10

    move-object v8, v12

    move-object v12, v15

    move-object v10, v9

    .line 820
    const-string v9, "html"

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v15, -0x1

    const/4 v9, 0x2

    move-object/from16 v16, v4

    const-string/jumbo v4, "toString(...)"

    if-eqz v2, :cond_12

    move-object v2, v1

    .line 821
    new-instance v1, Lcom/gunes/tv/HtmlProvider;

    const/4 v0, 0x0

    .line 824
    invoke-static {v3, v6, v14, v9, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    .line 828
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v5

    iget v6, v11, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/Provider;

    if-eqz v5, :cond_f

    invoke-virtual {v5}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_10

    :cond_f
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_10
    move v4, v0

    move-object v9, v8

    move-object/from16 v6, v16

    move-object v8, v5

    move-object v5, v13

    .line 821
    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/HtmlProvider;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    move-object v1, v2

    .line 832
    new-instance v2, Lcom/gunes/tv/Provider$Html;

    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lcom/gunes/tv/Provider$Html;-><init>(Lcom/gunes/tv/HtmlProvider;Ljava/lang/String;)V

    .line 833
    iget v0, v11, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    if-eq v0, v15, :cond_11

    .line 834
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    iget v3, v11, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v0, v3, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 835
    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v11, v2, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_7

    .line 837
    :cond_11
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 838
    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v11, v2, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 840
    :goto_7
    invoke-static {v12}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 841
    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void

    .line 845
    :cond_12
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v2

    iget v15, v11, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {v2, v15}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/Provider;

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    goto :goto_8

    :cond_13
    const/4 v15, 0x0

    :goto_8
    const/4 v2, 0x0

    .line 846
    invoke-static {v3, v6, v14, v9, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16

    .line 847
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-static {v9, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v3, v2

    const-string v2, " "

    move-object/from16 v18, v3

    const-string v3, "_"

    move-object/from16 v19, v4

    const/4 v4, 0x0

    move-object/from16 v14, v19

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".m3u8"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v9, v0}, Lcom/gunes/tv/MainActivityChannelFetchKt;->copyUriToInternalStorage(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_15

    move-object v2, v1

    .line 849
    new-instance v1, Lcom/gunes/tv/M3u8Provider;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v0, "getAbsolutePath(...)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v15, :cond_14

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_14
    const/4 v4, 0x1

    move-object v9, v8

    move-object v5, v13

    move-object v8, v15

    move-object/from16 v6, v16

    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/M3u8Provider;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_15
    move-object v2, v1

    move-object/from16 v8, v18

    goto :goto_a

    :cond_16
    move-object v2, v1

    move-object v14, v4

    move-object/from16 v4, v16

    .line 852
    new-instance v1, Lcom/gunes/tv/M3u8Provider;

    if-nez v15, :cond_17

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_17
    move-object v6, v4

    const/4 v4, 0x0

    move-object v9, v8

    move-object v5, v13

    move-object v8, v15

    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/M3u8Provider;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_9
    move-object v8, v1

    :goto_a
    if-eqz v8, :cond_19

    .line 856
    new-instance v0, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v8, v1}, Lcom/gunes/tv/Provider$M3u8;-><init>(Lcom/gunes/tv/M3u8Provider;Ljava/lang/String;)V

    .line 857
    iget v1, v11, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_18

    .line 858
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    iget v3, v11, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v1, v3, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 859
    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v11, v1, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_b

    :cond_18
    const/4 v3, 0x0

    .line 861
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 862
    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v11, v1, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 864
    :goto_b
    invoke-static {v12}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 865
    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void

    :cond_19
    const/4 v3, 0x0

    .line 867
    invoke-virtual {v11}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_error_occurred:I

    invoke-virtual {v11, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupStandardButtons$lambda$4$saveAsNormalJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    move-object/from16 v0, p6

    .line 780
    new-instance v1, Lcom/gunes/tv/ServiceProvider;

    .line 782
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 786
    invoke-virtual {p5}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v2

    iget v3, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/Provider;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object v7, v2

    move-object v2, p0

    .line 780
    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/ServiceProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 790
    new-instance p1, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Lcom/gunes/tv/Provider$Service;-><init>(Lcom/gunes/tv/ServiceProvider;Ljava/lang/String;)V

    .line 791
    iget p2, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 p3, -0x1

    const/4 p4, 0x0

    if-eq p2, p3, :cond_2

    .line 792
    invoke-virtual {p5}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p2

    iget p3, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {p2, p3, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 793
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 795
    :cond_2
    invoke-virtual {p5}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 796
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 798
    :goto_0
    invoke-static {p5}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 799
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private static final setupStandardButtons$lambda$5(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 13

    .line 875
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 876
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 877
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamUsername:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 878
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamPassword:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 879
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v11, 0x0

    if-lez v0, :cond_c

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_c

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_c

    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_c

    .line 880
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v2, v0, Lcom/gunes/tv/MainActivity;

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    move-object v12, v0

    goto :goto_0

    :cond_0
    move-object v12, v5

    :goto_0
    if-nez v12, :cond_1

    return-void

    .line 881
    :cond_1
    const-string v0, "http"

    const/4 v2, 0x2

    invoke-static {p1, v0, v11, v2, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "http://"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    move-object v2, p1

    .line 882
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_3

    move-object p1, v5

    :cond_3
    move-object v9, p1

    check-cast v9, Ljava/lang/String;

    .line 883
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etEpgSource:Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_4

    move-object p1, v5

    :cond_4
    check-cast p1, Ljava/lang/String;

    move-object v10, p1

    goto :goto_1

    :cond_5
    move-object v10, v5

    .line 889
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_6

    move-object p1, v5

    :cond_6
    check-cast p1, Ljava/lang/String;

    .line 890
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_7

    move-object v0, v5

    :cond_7
    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    .line 891
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_8

    goto :goto_2

    :cond_8
    move-object v5, v0

    :goto_2
    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    .line 892
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    iget v5, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Provider;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    :cond_9
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v5, "toString(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_a
    move-object v8, v0

    .line 884
    new-instance v0, Lcom/gunes/tv/XtreamProvider;

    move-object v5, p1

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/XtreamProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 896
    new-instance p1, Lcom/gunes/tv/Provider$Xtream;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v0, v2}, Lcom/gunes/tv/Provider$Xtream;-><init>(Lcom/gunes/tv/XtreamProvider;Ljava/lang/String;)V

    .line 898
    iget v0, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_b

    .line 899
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v0, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 900
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_3

    .line 902
    :cond_b
    invoke-virtual {v12}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 903
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 905
    :goto_3
    invoke-static {v12}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 906
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void

    .line 908
    :cond_c
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_missing_information:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupStandardButtons$lambda$6(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 22

    move-object/from16 v0, p0

    .line 914
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 915
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacPortalUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 916
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacAddress:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 917
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacUsername:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v4}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_0

    move-object v4, v6

    :cond_0
    check-cast v4, Ljava/lang/String;

    .line 918
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v5

    iget-object v5, v5, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacPassword:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_1

    move-object v5, v6

    :cond_1
    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    .line 919
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v5

    iget-object v5, v5, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_2

    move-object v5, v6

    :cond_2
    move-object v8, v5

    check-cast v8, Ljava/lang/String;

    .line 920
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v5

    iget-object v5, v5, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_3

    move-object v5, v6

    :cond_3
    move-object v9, v5

    check-cast v9, Ljava/lang/String;

    .line 921
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v5

    iget-object v5, v5, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-nez v10, :cond_4

    move-object v5, v6

    :cond_4
    move-object v10, v5

    check-cast v10, Ljava/lang/String;

    .line 923
    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v14, 0x0

    if-lez v5, :cond_e

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_e

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_e

    .line 924
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    instance-of v11, v5, Lcom/gunes/tv/MainActivity;

    if-eqz v11, :cond_5

    check-cast v5, Lcom/gunes/tv/MainActivity;

    move-object v15, v5

    goto :goto_0

    :cond_5
    move-object v15, v6

    :goto_0
    if-nez v15, :cond_6

    return-void

    .line 925
    :cond_6
    const-string v5, "http"

    const/4 v11, 0x2

    invoke-static {v1, v5, v14, v11, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v11, "http://"

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 926
    :cond_7
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v5, "toUpperCase(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v20, 0x4

    const/16 v21, 0x0

    const-string v17, "-"

    const-string v18, ":"

    const/16 v19, 0x0

    move-object/from16 v16, v2

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 927
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-nez v11, :cond_8

    move-object v2, v6

    :cond_8
    move-object v12, v2

    check-cast v12, Ljava/lang/String;

    .line 928
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etEpgSource:Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-nez v11, :cond_9

    goto :goto_1

    :cond_9
    move-object v6, v2

    :goto_1
    check-cast v6, Ljava/lang/String;

    :cond_a
    move-object v13, v6

    .line 929
    new-instance v2, Lcom/gunes/tv/MacProvider;

    .line 938
    invoke-virtual {v15}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v6

    iget v11, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {v6, v11}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/Provider;

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_c

    :cond_b
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v11, "toString(...)"

    invoke-static {v6, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_c
    move-object v11, v6

    move-object v6, v4

    move-object v4, v1

    .line 929
    invoke-direct/range {v2 .. v13}, Lcom/gunes/tv/MacProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 942
    new-instance v1, Lcom/gunes/tv/Provider$Mac;

    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Lcom/gunes/tv/Provider$Mac;-><init>(Lcom/gunes/tv/MacProvider;Ljava/lang/String;)V

    .line 944
    iget v2, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 v4, -0x1

    if-eq v2, v4, :cond_d

    .line 945
    invoke-virtual {v15}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v2

    iget v4, v0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v2, v4, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 946
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    .line 948
    :cond_d
    invoke-virtual {v15}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 949
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 951
    :goto_2
    invoke-static {v15}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 952
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void

    .line 954
    :cond_e
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_required_name_portal_mac:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v1, v0, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupStandardButtons$lambda$7(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 12

    .line 960
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMediaHubName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 961
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMediaHubUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 962
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v10, 0x0

    if-lez v0, :cond_b

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 963
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v2, v0, Lcom/gunes/tv/MainActivity;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    move-object v11, v0

    goto :goto_0

    :cond_0
    move-object v11, v3

    :goto_0
    if-nez v11, :cond_1

    return-void

    .line 964
    :cond_1
    sget-object v0, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 965
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_2

    move-object p1, v3

    :cond_2
    move-object v8, p1

    check-cast v8, Ljava/lang/String;

    .line 966
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etEpgSource:Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_3

    move-object p1, v3

    :cond_3
    check-cast p1, Ljava/lang/String;

    move-object v9, p1

    goto :goto_1

    :cond_4
    move-object v9, v3

    .line 967
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_5

    move-object p1, v3

    :cond_5
    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    .line 968
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_6

    move-object p1, v3

    :cond_6
    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    .line 969
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    move-object v3, p1

    :goto_2
    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    .line 970
    new-instance v0, Lcom/gunes/tv/MediaHubProvider;

    .line 977
    invoke-virtual {v11}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p1

    iget v3, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/Provider;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_9

    :cond_8
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "toString(...)"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_9
    move-object v7, p1

    .line 970
    const-string v3, "iptv"

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/MediaHubProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 981
    new-instance p1, Lcom/gunes/tv/Provider$MediaHub;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getTargetSource()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v0, v2}, Lcom/gunes/tv/Provider$MediaHub;-><init>(Lcom/gunes/tv/MediaHubProvider;Ljava/lang/String;)V

    .line 983
    iget v0, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_a

    .line 984
    invoke-virtual {v11}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    invoke-interface {v0, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 985
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_3

    .line 987
    :cond_a
    invoke-virtual {v11}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 988
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 990
    :goto_3
    invoke-static {v11}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 991
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void

    .line 993
    :cond_b
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_missing_information:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupStandardButtons$lambda$8(Lcom/gunes/tv/AddChannelListFragment;Landroid/view/View;)V
    .locals 1

    .line 999
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etBulkUser:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1000
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1001
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->fetchAndShowSelectionDialog(Ljava/lang/String;)V

    return-void

    .line 1003
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_enter_valid_github_username:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final showCustomSelectionDialog(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/GithubListInfo;",
            ">;)V"
        }
    .end annotation

    .line 1068
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 1070
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v3, Lcom/gunes/tv/R$layout;->dialog_github_selection:I

    invoke-virtual {v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1072
    sget v2, Lcom/gunes/tv/R$id;->rvGithubLists:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    .line 1073
    sget v3, Lcom/gunes/tv/R$id;->btnCancel:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 1074
    sget v4, Lcom/gunes/tv/R$id;->btnAddSelected:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 1076
    new-instance v5, Lcom/gunes/tv/GithubListAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v0

    new-instance v6, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda29;

    invoke-direct {v6}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda29;-><init>()V

    invoke-direct {v5, p1, v0, v6}, Lcom/gunes/tv/GithubListAdapter;-><init>(Ljava/util/List;Ljava/util/List;Lkotlin/jvm/functions/Function2;)V

    .line 1079
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v0, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1080
    move-object v0, v5

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1082
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1083
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1084
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    const-string v1, "create(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1086
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_2

    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 1088
    :cond_2
    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda30;

    invoke-direct {v1, v0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda30;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1090
    new-instance v1, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0, p1, v5, v0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/util/List;Lcom/gunes/tv/GithubListAdapter;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1095
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showCustomSelectionDialog$lambda$0(IZ)Lkotlin/Unit;
    .locals 0

    .line 1077
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCustomSelectionDialog$lambda$1(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1088
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private static final showCustomSelectionDialog$lambda$2(Lcom/gunes/tv/AddChannelListFragment;Ljava/util/List;Lcom/gunes/tv/GithubListAdapter;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1091
    invoke-virtual {p2}, Lcom/gunes/tv/GithubListAdapter;->getCheckedState()[Z

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment;->processSelectedLists(Ljava/util/List;[Z)V

    .line 1092
    invoke-virtual {p3}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private final updateCardDirectionalNavigation(Lcom/gunes/tv/AddChannelListFragment$SourceType;)V
    .locals 11

    .line 241
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    .line 242
    const-string v1, "json"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v0, Lcom/gunes/tv/R$id;->chipFormatJson:I

    goto :goto_0

    .line 243
    :cond_0
    const-string v1, "html"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Lcom/gunes/tv/R$id;->chipFormatHtml:I

    goto :goto_0

    .line 244
    :cond_1
    sget v0, Lcom/gunes/tv/R$id;->chipFormatM3u:I

    .line 246
    :goto_0
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment$SourceType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 252
    :pswitch_0
    sget v1, Lcom/gunes/tv/R$id;->etDirectMediaUrl:I

    goto :goto_1

    .line 251
    :pswitch_1
    sget v1, Lcom/gunes/tv/R$id;->etBulkUser:I

    goto :goto_1

    .line 250
    :pswitch_2
    sget v1, Lcom/gunes/tv/R$id;->etMediaHubName:I

    goto :goto_1

    .line 249
    :pswitch_3
    sget v1, Lcom/gunes/tv/R$id;->etMacName:I

    goto :goto_1

    :pswitch_4
    move v1, v0

    goto :goto_1

    .line 247
    :pswitch_5
    sget v1, Lcom/gunes/tv/R$id;->etXtreamName:I

    .line 254
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->gridSourceCards:Landroid/widget/GridLayout;

    invoke-virtual {v2}, Landroid/widget/GridLayout;->getColumnCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x6

    if-lt v2, v5, :cond_2

    move v2, v4

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x3

    if-eqz v2, :cond_4

    .line 258
    new-array v9, v5, [Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v10

    iget-object v10, v10, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    aput-object v10, v9, v3

    .line 259
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v4

    .line 260
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    const/4 v10, 0x2

    aput-object v3, v9, v10

    .line 261
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v8

    .line 262
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v7

    .line 263
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v6

    .line 257
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 265
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    const-string v10, "next(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Lcom/google/android/material/card/MaterialCardView;

    .line 266
    sget v10, Lcom/gunes/tv/R$id;->btn_clipboard_detect:I

    invoke-virtual {v9, v10}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 267
    invoke-virtual {v9, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    goto :goto_3

    .line 269
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 270
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_xtream:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 271
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mac:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 272
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 273
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 274
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mac:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 275
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 276
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 277
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_direct:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 278
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    goto/16 :goto_4

    .line 282
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->btn_clipboard_detect:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 283
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 284
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_m3u:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 286
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->btn_clipboard_detect:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 287
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_bulk:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 288
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_xtream:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 289
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mac:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 291
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->btn_clipboard_detect:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 292
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_direct:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 293
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_m3u:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 296
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_xtream:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 297
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v3, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 298
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_bulk:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 300
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_m3u:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 301
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v3, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 302
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 303
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_direct:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 305
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mac:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 306
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v3, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 307
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    :goto_4
    if-eqz v2, :cond_5

    .line 311
    sget v1, Lcom/gunes/tv/R$id;->card_source_m3u:I

    goto :goto_5

    :cond_5
    sget v1, Lcom/gunes/tv/R$id;->card_source_bulk:I

    .line 312
    :goto_5
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatM3u:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 313
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatM3u:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->etM3u8Name:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 314
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatM3u:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->chipFormatJson:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 316
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 317
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->etM3u8Name:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 318
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->chipFormatM3u:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 319
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->chipFormatHtml:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 321
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatHtml:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 322
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatHtml:Landroid/widget/TextView;

    sget v3, Lcom/gunes/tv/R$id;->etM3u8Name:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 323
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatHtml:Landroid/widget/TextView;

    sget v3, Lcom/gunes/tv/R$id;->chipFormatJson:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 325
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setNextFocusUpId(I)V

    .line 327
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->btnClipboardDetect:Landroid/widget/Button;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment$SourceType;->ordinal()I

    move-result v9

    aget v3, v3, v9

    packed-switch v3, :pswitch_data_1

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :pswitch_6
    if-eqz v2, :cond_6

    .line 333
    sget v3, Lcom/gunes/tv/R$id;->card_source_direct:I

    goto :goto_6

    :cond_6
    sget v3, Lcom/gunes/tv/R$id;->card_source_mac:I

    goto :goto_6

    :pswitch_7
    if-eqz v2, :cond_7

    .line 332
    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk:I

    goto :goto_6

    :cond_7
    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u:I

    goto :goto_6

    :pswitch_8
    if-eqz v2, :cond_8

    .line 331
    sget v3, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    goto :goto_6

    :cond_8
    sget v3, Lcom/gunes/tv/R$id;->card_source_xtream:I

    goto :goto_6

    .line 330
    :pswitch_9
    sget v3, Lcom/gunes/tv/R$id;->card_source_mac:I

    goto :goto_6

    .line 329
    :pswitch_a
    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u:I

    goto :goto_6

    .line 328
    :pswitch_b
    sget v3, Lcom/gunes/tv/R$id;->card_source_xtream:I

    .line 327
    :goto_6
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 336
    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment$SourceType;->ordinal()I

    move-result v3

    aget v1, v1, v3

    packed-switch v1, :pswitch_data_2

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 342
    :pswitch_c
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 341
    :pswitch_d
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etBulkUser:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 340
    :pswitch_e
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMediaHubName:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 339
    :pswitch_f
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacName:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 338
    :pswitch_10
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 337
    :pswitch_11
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    .line 336
    :goto_7
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 344
    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne p1, v3, :cond_9

    goto :goto_8

    :cond_9
    if-eqz v2, :cond_f

    .line 347
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment$SourceType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    if-eq p1, v4, :cond_e

    if-eq p1, v8, :cond_d

    if-eq p1, v7, :cond_c

    if-eq p1, v6, :cond_b

    if-eq p1, v5, :cond_a

    .line 353
    sget v0, Lcom/gunes/tv/R$id;->card_source_xtream:I

    goto :goto_8

    .line 352
    :cond_a
    sget v0, Lcom/gunes/tv/R$id;->card_source_direct:I

    goto :goto_8

    .line 351
    :cond_b
    sget v0, Lcom/gunes/tv/R$id;->card_source_bulk:I

    goto :goto_8

    .line 350
    :cond_c
    sget v0, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    goto :goto_8

    .line 349
    :cond_d
    sget v0, Lcom/gunes/tv/R$id;->card_source_mac:I

    goto :goto_8

    .line 348
    :cond_e
    sget v0, Lcom/gunes/tv/R$id;->card_source_xtream:I

    goto :goto_8

    .line 356
    :cond_f
    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment$SourceType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    if-eq p1, v4, :cond_14

    if-eq p1, v8, :cond_13

    if-eq p1, v7, :cond_12

    if-eq p1, v6, :cond_11

    if-eq p1, v5, :cond_10

    .line 362
    sget v0, Lcom/gunes/tv/R$id;->card_source_bulk:I

    goto :goto_8

    .line 359
    :cond_10
    sget v0, Lcom/gunes/tv/R$id;->card_source_direct:I

    goto :goto_8

    .line 358
    :cond_11
    sget v0, Lcom/gunes/tv/R$id;->card_source_bulk:I

    goto :goto_8

    .line 357
    :cond_12
    sget v0, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    goto :goto_8

    .line 361
    :cond_13
    sget v0, Lcom/gunes/tv/R$id;->card_source_direct:I

    goto :goto_8

    .line 360
    :cond_14
    sget v0, Lcom/gunes/tv/R$id;->card_source_mediahub:I

    .line 344
    :goto_8
    invoke-virtual {v1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setNextFocusUpId(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch
.end method

.method private final updateM3uFormatChips(Ljava/lang/String;)V
    .locals 8

    .line 479
    iput-object p1, p0, Lcom/gunes/tv/AddChannelListFragment;->activeM3uFormat:Ljava/lang/String;

    .line 480
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$drawable;->bg_chip_inactive:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 481
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$drawable;->bg_chip_active:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 482
    sget v2, Lcom/gunes/tv/R$attr;->appAccentContrastColor:I

    invoke-direct {p0, v2}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v2

    .line 483
    sget v3, Lcom/gunes/tv/R$attr;->appTextColor:I

    invoke-direct {p0, v3}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v3

    .line 485
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatM3u:Landroid/widget/TextView;

    const-string v5, "m3u"

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v6, v1

    goto :goto_0

    :cond_0
    move-object v6, v0

    :goto_0
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 486
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatM3u:Landroid/widget/TextView;

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v5, v2

    goto :goto_1

    :cond_1
    move v5, v3

    :goto_1
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 488
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    const-string v5, "json"

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v6, v1

    goto :goto_2

    :cond_2
    move-object v6, v0

    :goto_2
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 489
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatJson:Landroid/widget/TextView;

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    move v6, v2

    goto :goto_3

    :cond_3
    move v6, v3

    :goto_3
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 491
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatHtml:Landroid/widget/TextView;

    const-string v6, "html"

    invoke-static {p1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    move-object v0, v1

    :cond_4
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 492
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->chipFormatHtml:Landroid/widget/TextView;

    invoke-static {p1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move v2, v3

    :goto_4
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 494
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    .line 496
    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget p1, Lcom/gunes/tv/R$string;->add_hint_json_url_or_path:I

    goto :goto_5

    .line 497
    :cond_6
    invoke-static {p1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    sget p1, Lcom/gunes/tv/R$string;->add_hint_html_url_or_path:I

    goto :goto_5

    .line 498
    :cond_7
    sget p1, Lcom/gunes/tv/R$string;->add_hint_m3u_url_or_path:I

    .line 494
    :goto_5
    invoke-virtual {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lcom/google/android/material/textfield/TextInputEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 501
    sget-object p1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelListFragment;->updateCardDirectionalNavigation(Lcom/gunes/tv/AddChannelListFragment$SourceType;)V

    return-void
.end method


# virtual methods
.method public final getTargetSource()Ljava/lang/String;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->isRadioMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Radio"

    return-object v0

    :cond_0
    const-string v0, "TV"

    return-object v0
.end method

.method public isRadioMode()Z
    .locals 3

    .line 51
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "is_radio_mode"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 118
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 119
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 120
    const-string v0, "edit_index"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 128
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/AddChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    .line 129
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 3

    .line 1371
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 1372
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1373
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v2, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v2, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getBottomNavigation$app_release()Lcom/gunes/tv/CustomBottomNavBar;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/gunes/tv/CustomBottomNavBar;->setVisibility(I)V

    .line 1375
    :cond_1
    iput-object v1, p0, Lcom/gunes/tv/AddChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 1363
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 1364
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 1365
    :cond_0
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1366
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getBottomNavigation$app_release()Lcom/gunes/tv/CustomBottomNavBar;

    move-result-object v0

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gunes/tv/CustomBottomNavBar;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 135
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupSourceCards()V

    .line 136
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupButtons()V

    .line 137
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->setupKeyboardAndScrollHandling()V

    .line 138
    sget-object p1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    iget p2, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment;->selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V

    .line 140
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment;->isRadioMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 141
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvTopBannerTitle:Landroid/widget/TextView;

    .line 142
    iget p2, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    if-eq p2, v0, :cond_1

    sget p2, Lcom/gunes/tv/R$string;->add_radio_edit_banner_title:I

    goto :goto_1

    :cond_1
    sget p2, Lcom/gunes/tv/R$string;->add_radio_banner_title:I

    .line 141
    :goto_1
    invoke-virtual {p0, p2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvTopBannerSubtitle:Landroid/widget/TextView;

    sget p2, Lcom/gunes/tv/R$string;->add_radio_banner_subtitle:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 146
    :cond_2
    iget p1, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    if-eq p1, v0, :cond_3

    .line 147
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvTopBannerTitle:Landroid/widget/TextView;

    sget p2, Lcom/gunes/tv/R$string;->add_channel_edit_banner_title:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    :cond_3
    :goto_2
    iget p1, p0, Lcom/gunes/tv/AddChannelListFragment;->editIndex:I

    if-eq p1, v0, :cond_4

    .line 153
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->populateFieldsForEditing()V

    return-void

    .line 156
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    new-instance p2, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/AddChannelListFragment;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/material/card/MaterialCardView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final selectSource(Lcom/gunes/tv/AddChannelListFragment$SourceType;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string/jumbo v2, "type"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 175
    iput-object v1, v0, Lcom/gunes/tv/AddChannelListFragment;->currentSourceType:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    .line 177
    sget v2, Lcom/gunes/tv/R$attr;->appAccentColor:I

    invoke-direct {v0, v2}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v2

    .line 178
    sget v3, Lcom/gunes/tv/R$attr;->appBorderColor:I

    invoke-direct {v0, v3}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v3

    .line 179
    sget v4, Lcom/gunes/tv/R$attr;->appSurfaceColor:I

    invoke-direct {v0, v4}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v4

    .line 180
    sget v5, Lcom/gunes/tv/R$attr;->appSurfaceAltColor:I

    invoke-direct {v0, v5}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v5

    .line 181
    sget v6, Lcom/gunes/tv/R$attr;->appTextMutedColor:I

    invoke-direct {v0, v6}, Lcom/gunes/tv/AddChannelListFragment;->getThemeColor(I)I

    move-result v6

    .line 183
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x40200000    # 2.5f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    .line 184
    invoke-virtual {v0}, Lcom/gunes/tv/AddChannelListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x3f800000    # 1.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    const/4 v9, 0x6

    .line 187
    new-array v9, v9, [Lkotlin/Triple;

    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v11

    iget-object v11, v11, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceXtream:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v12

    iget-object v12, v12, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvStatusXtream:Landroid/widget/TextView;

    sget-object v13, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-direct {v10, v11, v12, v13}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v11, 0x0

    aput-object v10, v9, v11

    .line 188
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v12

    iget-object v12, v12, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceM3u:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvStatusM3u:Landroid/widget/TextView;

    sget-object v14, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-direct {v10, v12, v13, v14}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v12, 0x1

    aput-object v10, v9, v12

    .line 189
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMac:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvStatusMac:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x2

    aput-object v10, v9, v13

    .line 190
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceMediahub:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvStatusMediahub:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x3

    aput-object v10, v9, v13

    .line 191
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceBulk:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvStatusBulk:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddChannelListFragment$SourceType;->BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x4

    aput-object v10, v9, v13

    .line 192
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->cardSourceDirect:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->tvStatusDirect:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddChannelListFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x5

    aput-object v10, v9, v13

    .line 186
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 195
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lkotlin/Triple;

    invoke-virtual {v10}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v13

    const-string v14, "component1(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v10}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v14

    const-string v15, "component2(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Landroid/widget/TextView;

    invoke-virtual {v10}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne v10, v1, :cond_0

    move v10, v12

    goto :goto_1

    :cond_0
    move v10, v11

    .line 197
    :goto_1
    invoke-virtual {v13}, Lcom/google/android/material/card/MaterialCardView;->hasFocus()Z

    move-result v15

    if-nez v15, :cond_3

    if-eqz v10, :cond_1

    move v15, v7

    goto :goto_2

    :cond_1
    move v15, v8

    .line 198
    :goto_2
    invoke-virtual {v13, v15}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    if-eqz v10, :cond_2

    move v15, v2

    goto :goto_3

    :cond_2
    move v15, v3

    .line 199
    :goto_3
    invoke-virtual {v13, v15}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    :cond_3
    if-eqz v10, :cond_4

    move v15, v5

    goto :goto_4

    :cond_4
    move v15, v4

    .line 201
    :goto_4
    invoke-virtual {v13, v15}, Lcom/google/android/material/card/MaterialCardView;->setCardBackgroundColor(I)V

    const/4 v13, 0x0

    if-eqz v10, :cond_5

    .line 204
    sget v10, Lcom/gunes/tv/R$string;->add_card_status_active:I

    invoke-virtual {v0, v10}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    invoke-virtual {v14, v13, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 208
    :cond_5
    sget v10, Lcom/gunes/tv/R$string;->add_card_status_open:I

    invoke-virtual {v0, v10}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 210
    invoke-virtual {v14, v13, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 215
    :cond_6
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentXtream:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const/16 v4, 0x8

    if-ne v1, v3, :cond_7

    move v3, v11

    goto :goto_5

    :cond_7
    move v3, v4

    :goto_5
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 216
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentM3u:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne v1, v3, :cond_8

    move v3, v11

    goto :goto_6

    :cond_8
    move v3, v4

    :goto_6
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 217
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentMac:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne v1, v3, :cond_9

    move v3, v11

    goto :goto_7

    :cond_9
    move v3, v4

    :goto_7
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 218
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentMediaHub:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne v1, v3, :cond_a

    move v3, v11

    goto :goto_8

    :cond_a
    move v3, v4

    :goto_8
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 219
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentBulk:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne v1, v3, :cond_b

    move v3, v11

    goto :goto_9

    :cond_b
    move v3, v4

    :goto_9
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 220
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->contentDirectMedia:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne v1, v3, :cond_c

    move v3, v11

    goto :goto_a

    :cond_c
    move v3, v4

    :goto_a
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 223
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->layoutOptionalHeaders:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    if-ne v1, v3, :cond_d

    move v11, v4

    :cond_d
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 225
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/AddChannelListFragment;->updateCardDirectionalNavigation(Lcom/gunes/tv/AddChannelListFragment$SourceType;)V

    if-eqz p2, :cond_e

    .line 229
    sget-object v2, Lcom/gunes/tv/AddChannelListFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/gunes/tv/AddChannelListFragment$SourceType;->ordinal()I

    move-result v1

    aget v1, v2, v1

    packed-switch v1, :pswitch_data_0

    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    .line 235
    :pswitch_0
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 234
    :pswitch_1
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etBulkUser:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 233
    :pswitch_2
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMediaHubName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 232
    :pswitch_3
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etMacName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 231
    :pswitch_4
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 230
    :pswitch_5
    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    :cond_e
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
