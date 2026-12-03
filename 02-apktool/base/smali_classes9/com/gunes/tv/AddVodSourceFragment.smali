.class public final Lcom/gunes/tv/AddVodSourceFragment;
.super Landroidx/fragment/app/Fragment;
.source "AddVodSourceFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AddVodSourceFragment$Companion;,
        Lcom/gunes/tv/AddVodSourceFragment$SourceType;,
        Lcom/gunes/tv/AddVodSourceFragment$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAddVodSourceFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddVodSourceFragment.kt\ncom/gunes/tv/AddVodSourceFragment\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,996:1\n1#2:997\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u008a\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0018\n\u0002\u0008\u0005\u0008\u0007\u0018\u0000 Q2\u00020\u0001:\u0002PQB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010 \u001a\u00020!2\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0016J$\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020\'2\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0016J\u001a\u0010*\u001a\u00020!2\u0006\u0010+\u001a\u00020%2\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0016J\u0010\u0010,\u001a\u00020\u00152\u0006\u0010-\u001a\u00020\u0015H\u0002J\u0018\u0010.\u001a\u00020!2\u0006\u0010/\u001a\u00020\u001a2\u0008\u0008\u0002\u00100\u001a\u000201J\u0010\u00102\u001a\u00020!2\u0006\u00103\u001a\u00020\u0017H\u0002J\u0010\u00104\u001a\u00020!2\u0006\u0010/\u001a\u00020\u001aH\u0002J\u0008\u00105\u001a\u00020!H\u0002J\u0008\u00106\u001a\u00020!H\u0002J\u0008\u00107\u001a\u00020!H\u0002J\u0008\u00108\u001a\u00020!H\u0002J\u0008\u00109\u001a\u00020!H\u0002J\u0010\u0010:\u001a\u00020!2\u0006\u0010;\u001a\u00020%H\u0002J\u0010\u0010<\u001a\u00020!2\u0006\u0010=\u001a\u00020)H\u0002J\u0010\u0010>\u001a\u00020\u00172\u0006\u0010?\u001a\u00020\u0017H\u0002J\u001a\u0010@\u001a\u00020!2\u0006\u0010A\u001a\u00020B2\u0008\u0008\u0002\u0010C\u001a\u000201H\u0002J\u0010\u0010D\u001a\u00020!2\u0006\u0010E\u001a\u00020\u0017H\u0002J$\u0010F\u001a\u00020!2\u000c\u0010G\u001a\u0008\u0012\u0004\u0012\u00020I0H2\u000c\u0010J\u001a\u0008\u0012\u0004\u0012\u00020B0HH\u0002J,\u0010K\u001a\u00020!2\u000c\u0010G\u001a\u0008\u0012\u0004\u0012\u00020I0H2\u0006\u0010L\u001a\u00020M2\u000c\u0010J\u001a\u0008\u0012\u0004\u0012\u00020B0HH\u0002J\u0008\u0010N\u001a\u00020!H\u0016J\u0008\u0010O\u001a\u00020!H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u001d\u0010\t\u001a\u0004\u0018\u00010\n8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\r\u0010\u000e\u001a\u0004\u0008\u000b\u0010\u000cR\u001d\u0010\u000f\u001a\u0004\u0018\u00010\u00108BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0013\u0010\u000e\u001a\u0004\u0008\u0011\u0010\u0012R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0017X\u0082D\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u001c\u001a\u0010\u0012\u000c\u0012\n \u001f*\u0004\u0018\u00010\u001e0\u001e0\u001dX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006R"
    }
    d2 = {
        "Lcom/gunes/tv/AddVodSourceFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;",
        "mainActivity",
        "Lcom/gunes/tv/MainActivity;",
        "getMainActivity",
        "()Lcom/gunes/tv/MainActivity;",
        "mainActivity$delegate",
        "Lkotlin/Lazy;",
        "vodDao",
        "Lcom/gunes/tv/VodDao;",
        "getVodDao",
        "()Lcom/gunes/tv/VodDao;",
        "vodDao$delegate",
        "editId",
        "",
        "activeFilePicker",
        "",
        "activeM3uFormat",
        "currentSourceType",
        "Lcom/gunes/tv/AddVodSourceFragment$SourceType;",
        "TAG",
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
        "",
        "updateM3uFormatChips",
        "format",
        "updateCardDirectionalNavigation",
        "setupSourceCards",
        "detectFromClipboardVod",
        "populateFieldsForEditing",
        "setupButtons",
        "setupKeyboardAndScrollHandling",
        "scrollToFocusedView",
        "focusedView",
        "setupAllEditTextsFocusScroll",
        "viewGroup",
        "normalizeDirectMediaUrl",
        "rawUrl",
        "saveSource",
        "source",
        "Lcom/gunes/tv/VodSource;",
        "showToast",
        "fetchAndShowSelectionDialog",
        "username",
        "showCustomSelectionDialog",
        "githubLists",
        "",
        "Lcom/gunes/tv/GithubListInfo;",
        "existingSources",
        "processSelectedLists",
        "checkedState",
        "",
        "onResume",
        "onDestroyView",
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

.field private static final ARG_EDIT_ID:Ljava/lang/String; = "edit_id"

.field public static final Companion:Lcom/gunes/tv/AddVodSourceFragment$Companion;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private _binding:Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

.field private activeFilePicker:Ljava/lang/String;

.field private activeM3uFormat:Ljava/lang/String;

.field private currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

.field private editId:I

.field private final mainActivity$delegate:Lkotlin/Lazy;

.field private final pickFile:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private final vodDao$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$379cVBVH3ZHcHGXkJk1YIbht56s(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$1(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3CokzKQDDqY0XTfFZJtGI58cl-w(IZ)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->showCustomSelectionDialog$lambda$0(IZ)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3_lipIT0WjjwstBgPtSQAzLvmPc(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$11(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$4P7zELSgTEuH1kLijfnt-7Em3aY(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$9(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5GBZGV33Ug78byNhJdzDkQ2xv6Q(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$16(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6Vl26miCk1cHoVTnq1PYsC1bxaw(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/MainActivity;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->mainActivity_delegate$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7j00qf3vaU6S_1KVB_79U3J8-8U(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$10(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7rcZfoMMtJ0J5JDuFq1olnJGX6M(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$8(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$9uglD4BZXQqeM6CU5zcDPyDUYBA(Lcom/gunes/tv/AddVodSourceFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AI1S_pMh98tNB-yMN1tVtXjq7QI(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$7(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GLbnU9mLMmk929wInKaSd8ByumY(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$5(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$I2T2RtjbEvdpBbulHirnNwnuJK0(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$12(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$J2do8svtB49rHyTnTLURftS6a0Q(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$12(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KhG0_guSRxmFC0rG3VQxLPjdMz4(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupAllEditTextsFocusScroll$lambda$0$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NTDJkxSDKconRe46gmRLLyCOjos(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupKeyboardAndScrollHandling$lambda$0$0$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OI9Atp0KdM6q5L_IVKhjOtt9QDg(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$10(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$QLAEOyiGYpXJn4p3nbGj8Lo41z8(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$6(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Qn4VHg6ydBUqwPHXhiruSvo9RyE(ILcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/AddVodSourceFragment;->setupKeyboardAndScrollHandling$lambda$0(ILcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RCy2Fg-Hn2BBvXKeDCQxHF9xmGw(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$4(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$TaSM9mgmHW2rKeyfWx_a4-M2zTM(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$UgnTON07L43sMLd4Mxl-rRZHAKw(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$2(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$UsnVBCjvioSroFHuhIdZGWyiukI(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$3(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WDip7gQQdii4FGOTjNCoe9nb4VQ(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$3(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WUwZ4oNqNBnsY1SogG6la-iK26Q(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$4(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bMGxeir0p_Gjlk_oHZIZ71gX7J4(Lcom/gunes/tv/AddVodSourceFragment;Landroidx/activity/result/ActivityResult;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->pickFile$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ciBlyVN6ZJDPPC_xrUmom2m5aI0(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->vodDao_delegate$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$euUT1vQwB8jUqQsfQvjQR26nOQM(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->showCustomSelectionDialog$lambda$1(Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$f8ji6r-AGz9YK8bwMPZz3pkBD2o(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$11(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gAlOWTGXhcHnJlazjIsGeYJku50(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$6(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hnkVxWEjZxIf0bHN46GIyrQ3Oy4(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$2(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$n5_mNgf5ib-E0t4gb81v01XQTfA(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$14(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pTX709CWx7YWy2nt7_sSovZn3ek(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$5(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qVQM-o45X_TnwjguP3s8wSr1ykw(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$9(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s2znH4g7jKWBnyre3lP50IN9Uuw(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$13(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$tulAO0Ppkp3ZS_aU9cWtVbiwlow(Lcom/gunes/tv/AddVodSourceFragment;Ljava/util/List;Lcom/gunes/tv/VodGithubListAdapter;Ljava/util/List;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/AddVodSourceFragment;->showCustomSelectionDialog$lambda$2(Lcom/gunes/tv/AddVodSourceFragment;Ljava/util/List;Lcom/gunes/tv/VodGithubListAdapter;Ljava/util/List;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$um6W52DvIoEztIm5zk-7GM5Xizs(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards$lambda$1(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vFhgzrvx6yNq7nBuhYju3w1ItXU(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupAllEditTextsFocusScroll$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ywuVmNX2BRCl6tOlcNMIsX_QwHI(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$15(Lcom/gunes/tv/AddVodSourceFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$zq_SqXk8kXTEHKgTiDr4IO7s9uA(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AddVodSourceFragment;->Companion:Lcom/gunes/tv/AddVodSourceFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/AddVodSourceFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 51
    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda29;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->mainActivity$delegate:Lkotlin/Lazy;

    .line 52
    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->vodDao$delegate:Lkotlin/Lazy;

    const/4 v0, -0x1

    .line 54
    iput v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    .line 55
    const-string v0, "m3u8"

    iput-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeFilePicker:Ljava/lang/String;

    .line 56
    const-string v0, "m3u"

    iput-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    .line 57
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    iput-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    .line 58
    const-string v0, "VOD_SAVE_DEBUG"

    iput-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->TAG:Ljava/lang/String;

    .line 60
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string/jumbo v1, "registerForActivityResult(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getEditId$p(Lcom/gunes/tv/AddVodSourceFragment;)I
    .locals 0

    .line 41
    iget p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    return p0
.end method

.method public static final synthetic access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$showCustomSelectionDialog(Lcom/gunes/tv/AddVodSourceFragment;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment;->showCustomSelectionDialog(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$updateM3uFormatChips(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    return-void
.end method

.method private final detectFromClipboardVod()V
    .locals 8

    .line 394
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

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

    .line 395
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

    .line 396
    :goto_1
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_a

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_5

    .line 402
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

    .line 403
    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {p0, v3, v1, v6, v2}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 404
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    const-string v4, "?"

    invoke-static {v0, v4, v2, v6, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "/get.php"

    invoke-static {v0, v4, v2, v6, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 405
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_xtream_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 407
    :cond_3
    const-string v4, ".m3u"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_9

    const-string v4, ".m3u8"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_9

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_4

    .line 412
    :cond_4
    const-string v4, "portal.php"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_8

    const-string v4, ":8080/c"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_3

    .line 417
    :cond_5
    const-string v4, "http://"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "https://"

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_2

    .line 423
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/gunes/tv/R$string;->add_toast_clipboard_text_format:I

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 418
    :cond_7
    :goto_2
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {p0, v0, v1, v6, v2}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 419
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 420
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_video_stream_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 413
    :cond_8
    :goto_3
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MAC:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {p0, v0, v1, v6, v2}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 414
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodPortalUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 415
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_mac_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 408
    :cond_9
    :goto_4
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {p0, v0, v1, v6, v2}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 409
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v3}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 410
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_m3u_vod_detected:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 397
    :cond_a
    :goto_5
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->add_toast_clipboard_empty:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final fetchAndShowSelectionDialog(Ljava/lang/String;)V
    .locals 7

    .line 853
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://raw.githubusercontent.com/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/gunestv/refs/heads/main/vod2.json"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 855
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/AddVodSourceFragment$fetchAndShowSelectionDialog$1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getMainActivity()Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->mainActivity$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    return-object v0
.end method

.method private final getThemeColor(I)I
    .locals 3

    .line 123
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 124
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 125
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1
.end method

.method private final getVodDao()Lcom/gunes/tv/VodDao;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->vodDao$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VodDao;

    return-object v0
.end method

.method private static final mainActivity_delegate$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 51
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private final normalizeDirectMediaUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 813
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 815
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

    .line 816
    const-string v1, "content:"

    invoke-static {v0, v1, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 817
    const-string v1, "file:"

    invoke-static {v0, v1, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 818
    const-string v0, "/"

    invoke-static {p1, v0, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 820
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {p0}, Lcom/google/android/material/card/MaterialCardView;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final pickFile$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;Landroidx/activity/result/ActivityResult;)V
    .locals 4

    const-string/jumbo v0, "result"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getResultCode()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_4

    .line 62
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getData()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 65
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 67
    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "URI i\u00e7in kal\u0131c\u0131 izin al\u0131namad\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    :goto_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeFilePicker:Ljava/lang/String;

    .line 71
    const-string v1, "direct"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 73
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 74
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, ".json"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 76
    const-string p1, "json"

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    goto :goto_2

    .line 77
    :cond_1
    const-string v0, ".html"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, ".htm"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 80
    :cond_2
    const-string p1, "m3u"

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    goto :goto_2

    .line 78
    :cond_3
    :goto_1
    const-string p1, "html"

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private final populateFieldsForEditing()V
    .locals 7

    .line 429
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final processSelectedLists(Ljava/util/List;[ZLjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/GithubListInfo;",
            ">;[Z",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSource;",
            ">;)V"
        }
    .end annotation

    .line 908
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;

    const/4 v8, 0x0

    move-object v7, p0

    move-object v5, p1

    move-object v4, p2

    move-object v6, p3

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;-><init>([ZLjava/util/List;Ljava/util/List;Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final saveSource(Lcom/gunes/tv/VodSource;Z)V
    .locals 7

    .line 827
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZLkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method static synthetic saveSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    .line 826
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment;->saveSource(Lcom/gunes/tv/VodSource;Z)V

    return-void
.end method

.method private final scrollToFocusedView(Landroid/view/View;)V
    .locals 3

    .line 785
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 786
    :cond_1
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 787
    invoke-virtual {p1, v1}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 788
    invoke-virtual {v0, p1, v1}, Landroid/widget/ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    const/16 p1, 0x48

    int-to-float p1, p1

    .line 790
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v2

    float-to-int p1, p1

    .line 791
    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p1

    const/4 p1, 0x0

    invoke-static {v1, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    .line 792
    invoke-virtual {v0, p1, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method public static synthetic selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 132
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    return-void
.end method

.method private final setupAllEditTextsFocusScroll(Landroid/view/ViewGroup;)V
    .locals 4

    .line 796
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 797
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 798
    instance-of v3, v2, Landroid/widget/EditText;

    if-eqz v3, :cond_0

    .line 799
    check-cast v2, Landroid/widget/EditText;

    new-instance v3, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static {v2, v3}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvInputFocus(Landroid/widget/EditText;Lkotlin/jvm/functions/Function1;)V

    goto :goto_1

    .line 806
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 807
    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->setupAllEditTextsFocusScroll(Landroid/view/ViewGroup;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static final setupAllEditTextsFocusScroll$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)Lkotlin/Unit;
    .locals 2

    const-string/jumbo v0, "v"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 800
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda33;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    const-wide/16 p0, 0xb4

    invoke-virtual {v0, v1, p0, p1}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 805
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupAllEditTextsFocusScroll$lambda$0$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 1

    .line 801
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 802
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->scrollToFocusedView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final setupButtons()V
    .locals 6

    .line 494
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnToggleOptionalHeaders:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 501
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddXtream:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 539
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddM3u8:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 597
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddMacVod:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 631
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddMediaHubVod:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 660
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnBulkAddVod:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 670
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnPlayDirectMedia:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 718
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnSelectM3u8FileVod:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 719
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnSelectDirectMediaFile:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 722
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatM3uVod:Landroid/widget/TextView;

    const-string v1, "chipFormatM3uVod"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda35;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda35;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvChipFocus(Landroid/widget/TextView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 726
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatJsonVod:Landroid/widget/TextView;

    const-string v1, "chipFormatJsonVod"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda37;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvChipFocus(Landroid/widget/TextView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 730
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatHtmlVod:Landroid/widget/TextView;

    const-string v1, "chipFormatHtmlVod"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvChipFocus(Landroid/widget/TextView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 736
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnClipboardDetectVod:Landroid/widget/Button;

    const-string v1, "btnClipboardDetectVod"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    const v1, 0x3f866666    # 1.05f

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 737
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnToggleOptionalHeaders:Landroid/widget/LinearLayout;

    const-string v1, "btnToggleOptionalHeaders"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    const v1, 0x3f828f5c    # 1.02f

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 738
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddXtream:Landroid/widget/Button;

    const-string v1, "btnAddXtream"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    const/4 v3, 0x3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 739
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddM3u8:Landroid/widget/Button;

    const-string v5, "btnAddM3u8"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 740
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnSelectM3u8FileVod:Landroid/widget/Button;

    const-string v5, "btnSelectM3u8FileVod"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 741
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddMacVod:Landroid/widget/Button;

    const-string v5, "btnAddMacVod"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 742
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddMediaHubVod:Landroid/widget/Button;

    const-string v5, "btnAddMediaHubVod"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 743
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnBulkAddVod:Landroid/widget/Button;

    const-string v5, "btnBulkAddVod"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 744
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnSelectDirectMediaFile:Landroid/widget/Button;

    const-string v5, "btnSelectDirectMediaFile"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 745
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnPlayDirectMedia:Landroid/widget/Button;

    const-string v5, "btnPlayDirectMedia"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 746
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddDizipal:Landroid/widget/Button;

    const-string v5, "btnAddDizipal"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 747
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnSelectDizipalFile:Landroid/widget/Button;

    const-string v5, "btnSelectDizipalFile"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    return-void
.end method

.method private static final setupButtons$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 2

    .line 495
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->optionalHeadersBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 496
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->optionalHeadersBox:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 497
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->headersChevron:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    sget p1, Lcom/gunes/tv/R$string;->add_chevron_show:I

    goto :goto_1

    :cond_2
    sget p1, Lcom/gunes/tv/R$string;->add_chevron_hide:I

    :goto_1
    invoke-virtual {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static final setupButtons$lambda$1(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 20

    move-object/from16 v0, p0

    .line 502
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 503
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 504
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamUsername:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    .line 505
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamPassword:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 507
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_0

    move-object v2, v5

    :cond_0
    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    .line 508
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_1

    move-object v2, v5

    :cond_1
    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .line 509
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_2

    move-object v2, v5

    :cond_2
    move-object v9, v2

    check-cast v9, Ljava/lang/String;

    .line 510
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_3

    move-object v2, v5

    :cond_3
    move-object v14, v2

    check-cast v14, Ljava/lang/String;

    .line 512
    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_6

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_6

    move-object v2, v10

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_6

    move-object v2, v11

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_6

    .line 513
    const-string v2, "http://"

    const/4 v6, 0x2

    invoke-static {v1, v2, v3, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    const-string v12, "https://"

    invoke-static {v1, v12, v3, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 514
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 519
    :cond_4
    iget v2, v0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    const/4 v12, -0x1

    if-eq v2, v12, :cond_5

    goto :goto_0

    :cond_5
    move v2, v3

    :goto_0
    move-object v12, v5

    .line 523
    sget-object v5, Lcom/gunes/tv/VodSource$SourceType;->XTREAM:Lcom/gunes/tv/VodSource$SourceType;

    move v13, v3

    move v3, v2

    .line 520
    new-instance v2, Lcom/gunes/tv/VodSource;

    const/16 v15, 0x600

    const/16 v16, 0x0

    move-object/from16 v17, v12

    const/4 v12, 0x0

    move/from16 v18, v13

    const/4 v13, 0x0

    move/from16 v19, v6

    move-object v6, v1

    move/from16 v1, v19

    invoke-direct/range {v2 .. v16}, Lcom/gunes/tv/VodSource;-><init>(ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 532
    invoke-static {v0, v2, v13, v1, v12}, Lcom/gunes/tv/AddVodSourceFragment;->saveSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZILjava/lang/Object;)V

    return-void

    :cond_6
    move v13, v3

    .line 534
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_fill_all_xtream_fields:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v1, v0, v13}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupButtons$lambda$10(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    .line 719
    const-string p1, "direct"

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$launchFilePicker(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;)V

    return-void
.end method

.method private static final setupButtons$lambda$11(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 723
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v0, "m3u"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final setupButtons$lambda$12(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 1

    .line 724
    const-string v0, "m3u"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupButtons$lambda$13(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 727
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v0, "json"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final setupButtons$lambda$14(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 1

    .line 728
    const-string v0, "json"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupButtons$lambda$15(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 731
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v0, "html"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final setupButtons$lambda$16(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 1

    .line 732
    const-string v0, "html"

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->updateM3uFormatChips(Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupButtons$lambda$2(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 22

    move-object/from16 v0, p0

    .line 540
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 541
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 543
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v3}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v8, 0x0

    if-nez v4, :cond_0

    move-object v3, v8

    :cond_0
    move-object v9, v3

    check-cast v9, Ljava/lang/String;

    .line 544
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v3}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_1

    move-object v3, v8

    :cond_1
    move-object v10, v3

    check-cast v10, Ljava/lang/String;

    .line 545
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v3}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_2

    move-object v3, v8

    :cond_2
    move-object v11, v3

    check-cast v11, Ljava/lang/String;

    .line 546
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v3}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_3

    move-object v3, v8

    :cond_3
    move-object v14, v3

    check-cast v14, Ljava/lang/String;

    .line 548
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v12, 0x0

    if-lez v3, :cond_11

    move-object v13, v1

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_11

    .line 549
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    instance-of v4, v3, Lcom/gunes/tv/MainActivity;

    if-eqz v4, :cond_4

    check-cast v3, Lcom/gunes/tv/MainActivity;

    move-object v15, v3

    goto :goto_0

    :cond_4
    move-object v15, v8

    :goto_0
    if-nez v15, :cond_5

    return-void

    .line 551
    :cond_5
    const-string v3, "content://"

    const/4 v4, 0x2

    invoke-static {v1, v3, v12, v4, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    const-string v16, ".json?"

    const-string v5, ".json"

    const-string v6, "json"

    const/4 v7, 0x1

    if-eqz v3, :cond_d

    .line 552
    iget-object v3, v0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 553
    invoke-static {v1, v5, v7}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 554
    move-object/from16 v3, v16

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v13, v3, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_1

    :cond_6
    move v3, v12

    goto :goto_2

    :cond_7
    :goto_1
    move v3, v7

    .line 555
    :goto_2
    iget-object v4, v0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    const-string v8, "html"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 556
    const-string v4, ".html"

    invoke-static {v1, v4, v7}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_9

    .line 557
    const-string v4, ".html?"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v13, v4, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_3

    :cond_8
    move v4, v12

    goto :goto_4

    :cond_9
    :goto_3
    move v4, v7

    :goto_4
    if-eqz v3, :cond_a

    move-object v3, v6

    move-object v8, v3

    goto :goto_6

    :cond_a
    if-eqz v4, :cond_b

    goto :goto_5

    .line 558
    :cond_b
    const-string v8, "m3u8"

    :goto_5
    move-object v3, v6

    :goto_6
    const/4 v6, 0x4

    move v4, v7

    const/4 v7, 0x0

    move-object/from16 v17, v3

    .line 559
    const-string v3, " "

    move/from16 v18, v4

    const-string v4, "_"

    move-object/from16 v19, v5

    const/4 v5, 0x0

    move-object/from16 v21, v17

    move-object/from16 v20, v19

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 560
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "parse(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v15, v4, v3}, Lcom/gunes/tv/MainActivityChannelFetchKt;->copyUriToInternalStorage(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 562
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getAbsolutePath(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v3

    goto :goto_7

    .line 564
    :cond_c
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_file_copy_failed:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v1, v0, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_d
    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-object v6, v1

    .line 571
    :goto_7
    iget-object v3, v0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    move-object/from16 v4, v21

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    move-object/from16 v3, v20

    const/4 v4, 0x1

    .line 572
    invoke-static {v6, v3, v4}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_f

    .line 573
    move-object v5, v6

    check-cast v5, Ljava/lang/CharSequence;

    move-object/from16 v7, v16

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_f

    .line 574
    invoke-static {v1, v3, v4}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_f

    .line 575
    move-object/from16 v1, v16

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v13, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_9

    .line 576
    :cond_e
    sget-object v1, Lcom/gunes/tv/VodSource$SourceType;->M3U8:Lcom/gunes/tv/VodSource$SourceType;

    :goto_8
    move-object v5, v1

    goto :goto_a

    :cond_f
    :goto_9
    sget-object v1, Lcom/gunes/tv/VodSource$SourceType;->DIZIPAL:Lcom/gunes/tv/VodSource$SourceType;

    goto :goto_8

    .line 578
    :goto_a
    iget v1, v0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_10

    move v3, v1

    goto :goto_b

    :cond_10
    move v3, v12

    :goto_b
    move-object v4, v2

    .line 579
    new-instance v2, Lcom/gunes/tv/VodSource;

    const/16 v15, 0x600

    const/16 v16, 0x0

    move-object v8, v10

    const/4 v10, 0x0

    move-object v7, v9

    move-object v9, v11

    const/4 v11, 0x0

    move v1, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v2 .. v16}, Lcom/gunes/tv/VodSource;-><init>(ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 590
    invoke-static {v0, v2, v1, v3, v4}, Lcom/gunes/tv/AddVodSourceFragment;->saveSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZILjava/lang/Object;)V

    return-void

    :cond_11
    move v1, v12

    .line 592
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/gunes/tv/R$string;->toast_fill_all_m3u8_fields:I

    invoke-virtual {v0, v3}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupButtons$lambda$3(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 20

    move-object/from16 v0, p0

    .line 598
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 599
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodPortalUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 600
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodAddress:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v2, "toUpperCase(...)"

    invoke-static {v12, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 601
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_0

    move-object v2, v5

    :cond_0
    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    .line 602
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_1

    move-object v2, v5

    :cond_1
    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .line 603
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_2

    move-object v2, v5

    :cond_2
    move-object v9, v2

    check-cast v9, Ljava/lang/String;

    .line 604
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_3

    move-object v2, v5

    :cond_3
    move-object v14, v2

    check-cast v14, Ljava/lang/String;

    .line 606
    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_4

    goto :goto_0

    :cond_4
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_5

    goto :goto_0

    :cond_5
    move-object v2, v12

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_6

    .line 607
    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_required_list_name_portal_mac:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 611
    :cond_6
    const-string v2, "http://"

    const/4 v6, 0x2

    invoke-static {v1, v2, v3, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    const-string v10, "https://"

    invoke-static {v1, v10, v3, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 612
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 615
    :cond_7
    iget v2, v0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    const/4 v10, -0x1

    if-eq v2, v10, :cond_8

    goto :goto_1

    :cond_8
    move v2, v3

    :goto_1
    move-object v10, v5

    .line 619
    sget-object v5, Lcom/gunes/tv/VodSource$SourceType;->MAC:Lcom/gunes/tv/VodSource$SourceType;

    move v11, v3

    move v3, v2

    .line 616
    new-instance v2, Lcom/gunes/tv/VodSource;

    const/16 v15, 0x580

    const/16 v16, 0x0

    move-object v13, v10

    const/4 v10, 0x0

    move/from16 v17, v11

    const/4 v11, 0x0

    move-object/from16 v18, v13

    const/4 v13, 0x0

    move/from16 v19, v6

    move-object v6, v1

    move/from16 v1, v19

    invoke-direct/range {v2 .. v16}, Lcom/gunes/tv/VodSource;-><init>(ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 627
    invoke-static {v0, v2, v11, v1, v10}, Lcom/gunes/tv/AddVodSourceFragment;->saveSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZILjava/lang/Object;)V

    return-void
.end method

.method private static final setupButtons$lambda$4(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 19

    move-object/from16 v0, p0

    .line 632
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMediaHubVodName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 633
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMediaHubVodUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 634
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_0

    move-object v2, v5

    :cond_0
    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    .line 635
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_1

    move-object v2, v5

    :cond_1
    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .line 636
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_2

    move-object v2, v5

    :cond_2
    move-object v9, v2

    check-cast v9, Ljava/lang/String;

    .line 637
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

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

    move-result v3

    if-nez v3, :cond_3

    move-object v2, v5

    :cond_3
    move-object v14, v2

    check-cast v14, Ljava/lang/String;

    .line 639
    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_4

    goto :goto_0

    :cond_4
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_5

    .line 640
    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_missing_information:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 644
    :cond_5
    sget-object v2, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 645
    iget v1, v0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_6

    goto :goto_1

    :cond_6
    move v1, v3

    .line 646
    :goto_1
    new-instance v2, Lcom/gunes/tv/VodSource;

    move-object v10, v5

    .line 649
    sget-object v5, Lcom/gunes/tv/VodSource$SourceType;->MEDIAHUB:Lcom/gunes/tv/VodSource$SourceType;

    const/16 v15, 0x780

    const/16 v16, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v12, v11

    const/4 v11, 0x0

    move-object v13, v12

    const/4 v12, 0x0

    move-object/from16 v17, v13

    const/4 v13, 0x0

    move/from16 v18, v3

    move v3, v1

    move/from16 v1, v18

    .line 646
    invoke-direct/range {v2 .. v16}, Lcom/gunes/tv/VodSource;-><init>(ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x2

    const/4 v10, 0x0

    .line 656
    invoke-static {v0, v2, v1, v3, v10}, Lcom/gunes/tv/AddVodSourceFragment;->saveSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZILjava/lang/Object;)V

    return-void
.end method

.method private static final setupButtons$lambda$5(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 1

    .line 661
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etBulkUserVod:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 662
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 663
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->fetchAndShowSelectionDialog(Ljava/lang/String;)V

    return-void

    .line 665
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_enter_valid_github_username:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupButtons$lambda$6(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 24

    move-object/from16 v0, p0

    .line 671
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 672
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    .line 673
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_enter_media_url_or_select_video:I

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 677
    :cond_0
    invoke-direct {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->normalizeDirectMediaUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 678
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etDirectMediaName:Lcom/google/android/material/textfield/TextInputEditText;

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

    .line 679
    sget v1, Lcom/gunes/tv/R$string;->ui_tek_link_oynatma:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "getString(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 678
    :cond_1
    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 681
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v1

    .line 682
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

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

    .line 683
    :cond_3
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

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

    .line 684
    :cond_5
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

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

    .line 681
    :cond_7
    invoke-static {v1}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    .line 686
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 687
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

    .line 688
    invoke-virtual {v0, v15}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 689
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private static final setupButtons$lambda$9(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    .line 718
    const-string p1, "m3u8"

    invoke-static {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons$launchFilePicker(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;)V

    return-void
.end method

.method private static final setupButtons$launchFilePicker(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;)V
    .locals 8

    .line 694
    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeFilePicker:Ljava/lang/String;

    .line 695
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 696
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 697
    const-string v2, "direct"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string/jumbo v4, "video/*"

    const-string v5, "*/*"

    if-eqz v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    invoke-virtual {v0, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, 0x1

    .line 698
    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v6, 0x40

    .line 699
    invoke-virtual {v0, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 702
    :try_start_0
    iget-object v6, p0, Lcom/gunes/tv/AddVodSourceFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v6, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 704
    const-string v6, "ACTION_OPEN_DOCUMENT ba\u015far\u0131s\u0131z, ACTION_GET_CONTENT deneniyor"

    check-cast v0, Ljava/lang/Throwable;

    const-string v7, "AddVodSourceFragment"

    invoke-static {v7, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 705
    new-instance v0, Landroid/content/Intent;

    const-string v6, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 706
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 707
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move-object v4, v5

    :goto_1
    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 708
    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 711
    :try_start_1
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment;->pickFile:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 713
    :catch_1
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_file_picker_could_not_open:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_2
    return-void
.end method

.method private final setupKeyboardAndScrollHandling()V
    .locals 4

    .line 751
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->getRoot()Landroid/widget/ScrollView;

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

    .line 752
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setScrollContainer(Z)V

    const/4 v1, 0x0

    .line 753
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 755
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    .line 757
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    new-instance v3, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda0;-><init>(ILcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static {v2, v3}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 781
    check-cast v0, Landroid/view/ViewGroup;

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->setupAllEditTextsFocusScroll(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private static final setupKeyboardAndScrollHandling$lambda$0(ILcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 5

    const-string/jumbo v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "insets"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 758
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {p3, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    const-string v1, "getInsets(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 759
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->navigationBars()I

    move-result v2

    invoke-virtual {p3, v2}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 760
    iget v1, v0, Landroidx/core/graphics/Insets;->bottom:I

    if-lez v1, :cond_0

    iget v1, v0, Landroidx/core/graphics/Insets;->bottom:I

    goto :goto_0

    :cond_0
    iget v1, v2, Landroidx/core/graphics/Insets;->bottom:I

    .line 763
    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    .line 764
    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 765
    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    add-int/2addr p0, v1

    .line 762
    invoke-virtual {p2, v2, v3, v4, p0}, Landroid/view/View;->setPadding(IIII)V

    .line 769
    iget p0, v0, Landroidx/core/graphics/Insets;->bottom:I

    if-lez p0, :cond_1

    .line 770
    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 771
    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda28;

    invoke-direct {v0, p1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V

    const-wide/16 p0, 0x78

    invoke-virtual {p2, v0, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-object p3
.end method

.method private static final setupKeyboardAndScrollHandling$lambda$0$0$0(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 1

    .line 772
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 773
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->scrollToFocusedView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final setupSourceCards()V
    .locals 9

    .line 349
    sget v0, Lcom/gunes/tv/R$attr;->appAccentColor:I

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v3

    .line 350
    sget v0, Lcom/gunes/tv/R$attr;->appBorderColor:I

    invoke-direct {p0, v0}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v4

    .line 352
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceXtreamVod"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v6, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda17;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 358
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceM3uVod"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v6, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda19;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 364
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceMacVod"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v6, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda21;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 370
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceMediahubVod"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v6, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda24;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 376
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceBulkVod"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v6, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda26;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 382
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v1, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    const-string v0, "cardSourceDirectVod"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    new-instance v6, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda15;

    invoke-direct {v6, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvSourceCardFocus$default(Lcom/google/android/material/card/MaterialCardView;Lkotlin/jvm/functions/Function0;IIILkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 389
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnClipboardDetectVod:Landroid/widget/Button;

    const-string v1, "btnClipboardDetectVod"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const v3, 0x3f866666    # 1.05f

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lcom/gunes/tv/ViewExtensionsKt;->setupTvButtonFocus$default(Landroid/view/View;FIILjava/lang/Object;)V

    .line 390
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnClipboardDetectVod:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupSourceCards$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 353
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$1(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 2

    .line 356
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$10(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 383
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$11(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 2

    .line 386
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$12(Lcom/gunes/tv/AddVodSourceFragment;Landroid/view/View;)V
    .locals 0

    .line 390
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->detectFromClipboardVod()V

    return-void
.end method

.method private static final setupSourceCards$lambda$2(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 359
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$3(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 2

    .line 362
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$4(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 365
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MAC:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$5(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 2

    .line 368
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MAC:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$6(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 371
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$7(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 2

    .line 374
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupSourceCards$lambda$8(Lcom/gunes/tv/AddVodSourceFragment;)Z
    .locals 1

    .line 377
    iget-object p0, p0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->BULK:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupSourceCards$lambda$9(Lcom/gunes/tv/AddVodSourceFragment;)Lkotlin/Unit;
    .locals 2

    .line 380
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->BULK:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showCustomSelectionDialog(Ljava/util/List;Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/GithubListInfo;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSource;",
            ">;)V"
        }
    .end annotation

    .line 884
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$layout;->dialog_github_selection:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 885
    sget v1, Lcom/gunes/tv/R$id;->rvGithubLists:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    .line 886
    sget v2, Lcom/gunes/tv/R$id;->btnCancel:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 887
    sget v3, Lcom/gunes/tv/R$id;->btnAddSelected:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 888
    sget v4, Lcom/gunes/tv/R$id;->tvDialogTitle:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 889
    sget v5, Lcom/gunes/tv/R$string;->dialog_select_vod_lists:I

    invoke-virtual {p0, v5}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 891
    new-instance v9, Lcom/gunes/tv/VodGithubListAdapter;

    new-instance v4, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda11;

    invoke-direct {v4}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda11;-><init>()V

    invoke-direct {v9, p1, p2, v4}, Lcom/gunes/tv/VodGithubListAdapter;-><init>(Ljava/util/List;Ljava/util/List;Lkotlin/jvm/functions/Function2;)V

    .line 892
    new-instance v4, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 893
    move-object v4, v9

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 895
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 896
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 897
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v11

    .line 898
    invoke-virtual {v11}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 899
    :cond_0
    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda22;

    invoke-direct {v0, v11}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda22;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 900
    new-instance v6, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda32;

    move-object v7, p0

    move-object v8, p1

    move-object v10, p2

    invoke-direct/range {v6 .. v11}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda32;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Ljava/util/List;Lcom/gunes/tv/VodGithubListAdapter;Ljava/util/List;Landroid/app/AlertDialog;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 904
    invoke-virtual {v11}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showCustomSelectionDialog$lambda$0(IZ)Lkotlin/Unit;
    .locals 0

    .line 891
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCustomSelectionDialog$lambda$1(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 899
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private static final showCustomSelectionDialog$lambda$2(Lcom/gunes/tv/AddVodSourceFragment;Ljava/util/List;Lcom/gunes/tv/VodGithubListAdapter;Ljava/util/List;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 901
    invoke-virtual {p2}, Lcom/gunes/tv/VodGithubListAdapter;->getCheckedState()[Z

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/AddVodSourceFragment;->processSelectedLists(Ljava/util/List;[ZLjava/util/List;)V

    .line 902
    invoke-virtual {p4}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private final updateCardDirectionalNavigation(Lcom/gunes/tv/AddVodSourceFragment$SourceType;)V
    .locals 11

    .line 222
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    .line 223
    const-string v1, "json"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v0, Lcom/gunes/tv/R$id;->chipFormatJsonVod:I

    goto :goto_0

    .line 224
    :cond_0
    const-string v1, "html"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Lcom/gunes/tv/R$id;->chipFormatHtmlVod:I

    goto :goto_0

    .line 225
    :cond_1
    sget v0, Lcom/gunes/tv/R$id;->chipFormatM3uVod:I

    .line 227
    :goto_0
    sget-object v1, Lcom/gunes/tv/AddVodSourceFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 233
    :pswitch_0
    sget v1, Lcom/gunes/tv/R$id;->etDirectMediaUrl:I

    goto :goto_1

    .line 232
    :pswitch_1
    sget v1, Lcom/gunes/tv/R$id;->etBulkUserVod:I

    goto :goto_1

    .line 231
    :pswitch_2
    sget v1, Lcom/gunes/tv/R$id;->etMediaHubVodName:I

    goto :goto_1

    .line 230
    :pswitch_3
    sget v1, Lcom/gunes/tv/R$id;->etMacVodName:I

    goto :goto_1

    :pswitch_4
    move v1, v0

    goto :goto_1

    .line 228
    :pswitch_5
    sget v1, Lcom/gunes/tv/R$id;->etXtreamName:I

    .line 235
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->gridSourceCardsVod:Landroid/widget/GridLayout;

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

    .line 239
    new-array v9, v5, [Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v10

    iget-object v10, v10, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    aput-object v10, v9, v3

    .line 240
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v4

    .line 241
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    const/4 v10, 0x2

    aput-object v3, v9, v10

    .line 242
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v8

    .line 243
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v7

    .line 244
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    aput-object v3, v9, v6

    .line 238
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 246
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

    .line 247
    sget v10, Lcom/gunes/tv/R$id;->btn_clipboard_detect_vod:I

    invoke-virtual {v9, v10}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 248
    invoke-virtual {v9, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    goto :goto_3

    .line 250
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 251
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_xtream_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 252
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mac_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 253
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 254
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 255
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mac_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 256
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 257
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 258
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_direct_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 259
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    goto/16 :goto_4

    .line 263
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->btn_clipboard_detect_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 264
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 265
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 267
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->btn_clipboard_detect_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 268
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 269
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_xtream_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 270
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mac_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 272
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->btn_clipboard_detect_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 273
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_direct_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 274
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 277
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_xtream_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 278
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v3, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 279
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 281
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 282
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v3, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 283
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    .line 284
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_direct_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusRightId(I)V

    .line 286
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    sget v9, Lcom/gunes/tv/R$id;->card_source_mac_vod:I

    invoke-virtual {v3, v9}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusUpId(I)V

    .line 287
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v3, v1}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusDownId(I)V

    .line 288
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    invoke-virtual {v1, v3}, Lcom/google/android/material/card/MaterialCardView;->setNextFocusLeftId(I)V

    :goto_4
    if-eqz v2, :cond_5

    .line 292
    sget v1, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    goto :goto_5

    :cond_5
    sget v1, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    .line 293
    :goto_5
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatM3uVod:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 294
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatM3uVod:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->etM3u8Name:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 295
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatM3uVod:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->chipFormatJsonVod:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 297
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatJsonVod:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 298
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatJsonVod:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->etM3u8Name:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 299
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatJsonVod:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->chipFormatM3uVod:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 300
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatJsonVod:Landroid/widget/TextView;

    sget v9, Lcom/gunes/tv/R$id;->chipFormatHtmlVod:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 302
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatHtmlVod:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 303
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatHtmlVod:Landroid/widget/TextView;

    sget v3, Lcom/gunes/tv/R$id;->etM3u8Name:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 304
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatHtmlVod:Landroid/widget/TextView;

    sget v3, Lcom/gunes/tv/R$id;->chipFormatJsonVod:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 306
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setNextFocusUpId(I)V

    .line 308
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnClipboardDetectVod:Landroid/widget/Button;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->ordinal()I

    move-result v9

    aget v3, v3, v9

    packed-switch v3, :pswitch_data_1

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :pswitch_6
    if-eqz v2, :cond_6

    .line 314
    sget v3, Lcom/gunes/tv/R$id;->card_source_direct_vod:I

    goto :goto_6

    :cond_6
    sget v3, Lcom/gunes/tv/R$id;->card_source_mac_vod:I

    goto :goto_6

    :pswitch_7
    if-eqz v2, :cond_7

    .line 313
    sget v3, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    goto :goto_6

    :cond_7
    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    goto :goto_6

    :pswitch_8
    if-eqz v2, :cond_8

    .line 312
    sget v3, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    goto :goto_6

    :cond_8
    sget v3, Lcom/gunes/tv/R$id;->card_source_xtream_vod:I

    goto :goto_6

    .line 311
    :pswitch_9
    sget v3, Lcom/gunes/tv/R$id;->card_source_mac_vod:I

    goto :goto_6

    .line 310
    :pswitch_a
    sget v3, Lcom/gunes/tv/R$id;->card_source_m3u_vod:I

    goto :goto_6

    .line 309
    :pswitch_b
    sget v3, Lcom/gunes/tv/R$id;->card_source_xtream_vod:I

    .line 308
    :goto_6
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 317
    sget-object v1, Lcom/gunes/tv/AddVodSourceFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->ordinal()I

    move-result v3

    aget v1, v1, v3

    packed-switch v1, :pswitch_data_2

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 323
    :pswitch_c
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 322
    :pswitch_d
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etBulkUserVod:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 321
    :pswitch_e
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMediaHubVodName:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 320
    :pswitch_f
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodName:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 319
    :pswitch_10
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    goto :goto_7

    .line 318
    :pswitch_11
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    .line 317
    :goto_7
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 325
    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne p1, v3, :cond_9

    goto :goto_8

    :cond_9
    if-eqz v2, :cond_f

    .line 328
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    if-eq p1, v4, :cond_e

    if-eq p1, v8, :cond_d

    if-eq p1, v7, :cond_c

    if-eq p1, v6, :cond_b

    if-eq p1, v5, :cond_a

    .line 334
    sget v0, Lcom/gunes/tv/R$id;->card_source_xtream_vod:I

    goto :goto_8

    .line 333
    :cond_a
    sget v0, Lcom/gunes/tv/R$id;->card_source_direct_vod:I

    goto :goto_8

    .line 332
    :cond_b
    sget v0, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    goto :goto_8

    .line 331
    :cond_c
    sget v0, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    goto :goto_8

    .line 330
    :cond_d
    sget v0, Lcom/gunes/tv/R$id;->card_source_mac_vod:I

    goto :goto_8

    .line 329
    :cond_e
    sget v0, Lcom/gunes/tv/R$id;->card_source_xtream_vod:I

    goto :goto_8

    .line 337
    :cond_f
    sget-object v0, Lcom/gunes/tv/AddVodSourceFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    if-eq p1, v4, :cond_14

    if-eq p1, v8, :cond_13

    if-eq p1, v7, :cond_12

    if-eq p1, v6, :cond_11

    if-eq p1, v5, :cond_10

    .line 343
    sget v0, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    goto :goto_8

    .line 340
    :cond_10
    sget v0, Lcom/gunes/tv/R$id;->card_source_direct_vod:I

    goto :goto_8

    .line 339
    :cond_11
    sget v0, Lcom/gunes/tv/R$id;->card_source_bulk_vod:I

    goto :goto_8

    .line 338
    :cond_12
    sget v0, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    goto :goto_8

    .line 342
    :cond_13
    sget v0, Lcom/gunes/tv/R$id;->card_source_direct_vod:I

    goto :goto_8

    .line 341
    :cond_14
    sget v0, Lcom/gunes/tv/R$id;->card_source_mediahub_vod:I

    .line 325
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

    .line 196
    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment;->activeM3uFormat:Ljava/lang/String;

    .line 197
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$drawable;->bg_chip_inactive:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 198
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$drawable;->bg_chip_active:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 199
    sget v2, Lcom/gunes/tv/R$attr;->appAccentContrastColor:I

    invoke-direct {p0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v2

    .line 200
    sget v3, Lcom/gunes/tv/R$attr;->appTextColor:I

    invoke-direct {p0, v3}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v3

    .line 202
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatM3uVod:Landroid/widget/TextView;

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

    .line 203
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatM3uVod:Landroid/widget/TextView;

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v5, v2

    goto :goto_1

    :cond_1
    move v5, v3

    :goto_1
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatJsonVod:Landroid/widget/TextView;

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

    .line 206
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatJsonVod:Landroid/widget/TextView;

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    move v6, v2

    goto :goto_3

    :cond_3
    move v6, v3

    :goto_3
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 208
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatHtmlVod:Landroid/widget/TextView;

    const-string v6, "html"

    invoke-static {p1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    move-object v0, v1

    :cond_4
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 209
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->chipFormatHtmlVod:Landroid/widget/TextView;

    invoke-static {p1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move v2, v3

    :goto_4
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 211
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    .line 213
    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget p1, Lcom/gunes/tv/R$string;->add_hint_json_url_or_path:I

    goto :goto_5

    .line 214
    :cond_6
    invoke-static {p1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    sget p1, Lcom/gunes/tv/R$string;->add_hint_html_url_or_path:I

    goto :goto_5

    .line 215
    :cond_7
    sget p1, Lcom/gunes/tv/R$string;->add_hint_m3u_url_or_path:I

    .line 211
    :goto_5
    invoke-virtual {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lcom/google/android/material/textfield/TextInputEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 218
    sget-object p1, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddVodSourceFragment;->updateCardDirectionalNavigation(Lcom/gunes/tv/AddVodSourceFragment$SourceType;)V

    return-void
.end method

.method private static final vodDao_delegate$lambda$0(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 89
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 90
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 91
    const-string v0, "edit_id"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 99
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    .line 100
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 3

    .line 980
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 981
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 982
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    .line 984
    :cond_1
    iput-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 972
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 973
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 974
    :cond_0
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 975
    invoke-virtual {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    .line 104
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 105
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupSourceCards()V

    .line 106
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupButtons()V

    .line 107
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->setupKeyboardAndScrollHandling()V

    .line 108
    sget-object p1, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    iget p2, p0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V

    .line 110
    iget p1, p0, Lcom/gunes/tv/AddVodSourceFragment;->editId:I

    if-eq p1, v0, :cond_1

    .line 111
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->populateFieldsForEditing()V

    return-void

    .line 114
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    new-instance p2, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda27;

    invoke-direct {p2, p0}, Lcom/gunes/tv/AddVodSourceFragment$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/AddVodSourceFragment;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/material/card/MaterialCardView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final selectSource(Lcom/gunes/tv/AddVodSourceFragment$SourceType;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string/jumbo v2, "type"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    iput-object v1, v0, Lcom/gunes/tv/AddVodSourceFragment;->currentSourceType:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    .line 135
    sget v2, Lcom/gunes/tv/R$attr;->appAccentColor:I

    invoke-direct {v0, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v2

    .line 136
    sget v3, Lcom/gunes/tv/R$attr;->appBorderColor:I

    invoke-direct {v0, v3}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v3

    .line 137
    sget v4, Lcom/gunes/tv/R$attr;->appSurfaceColor:I

    invoke-direct {v0, v4}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v4

    .line 138
    sget v5, Lcom/gunes/tv/R$attr;->appSurfaceAltColor:I

    invoke-direct {v0, v5}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v5

    .line 139
    sget v6, Lcom/gunes/tv/R$attr;->appTextMutedColor:I

    invoke-direct {v0, v6}, Lcom/gunes/tv/AddVodSourceFragment;->getThemeColor(I)I

    move-result v6

    .line 141
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x40200000    # 2.5f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    .line 142
    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x3f800000    # 1.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    const/4 v9, 0x6

    .line 145
    new-array v9, v9, [Lkotlin/Triple;

    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v11

    iget-object v11, v11, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceXtreamVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v12

    iget-object v12, v12, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->tvStatusXtreamVod:Landroid/widget/TextView;

    sget-object v13, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-direct {v10, v11, v12, v13}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v11, 0x0

    aput-object v10, v9, v11

    .line 146
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v12

    iget-object v12, v12, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceM3uVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->tvStatusM3uVod:Landroid/widget/TextView;

    sget-object v14, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-direct {v10, v12, v13, v14}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v12, 0x1

    aput-object v10, v9, v12

    .line 147
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMacVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->tvStatusMacVod:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MAC:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x2

    aput-object v10, v9, v13

    .line 148
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceMediahubVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->tvStatusMediahubVod:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x3

    aput-object v10, v9, v13

    .line 149
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->tvStatusBulkVod:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->BULK:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x4

    aput-object v10, v9, v13

    .line 150
    new-instance v10, Lkotlin/Triple;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v13

    iget-object v13, v13, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v14

    iget-object v14, v14, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->tvStatusDirectVod:Landroid/widget/TextView;

    sget-object v15, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-direct {v10, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x5

    aput-object v10, v9, v13

    .line 144
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 153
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

    check-cast v10, Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne v10, v1, :cond_0

    move v10, v12

    goto :goto_1

    :cond_0
    move v10, v11

    .line 155
    :goto_1
    invoke-virtual {v13}, Lcom/google/android/material/card/MaterialCardView;->hasFocus()Z

    move-result v15

    if-nez v15, :cond_3

    if-eqz v10, :cond_1

    move v15, v7

    goto :goto_2

    :cond_1
    move v15, v8

    .line 156
    :goto_2
    invoke-virtual {v13, v15}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    if-eqz v10, :cond_2

    move v15, v2

    goto :goto_3

    :cond_2
    move v15, v3

    .line 157
    :goto_3
    invoke-virtual {v13, v15}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    :cond_3
    if-eqz v10, :cond_4

    move v15, v5

    goto :goto_4

    :cond_4
    move v15, v4

    .line 159
    :goto_4
    invoke-virtual {v13, v15}, Lcom/google/android/material/card/MaterialCardView;->setCardBackgroundColor(I)V

    const/4 v13, 0x0

    if-eqz v10, :cond_5

    .line 162
    sget v10, Lcom/gunes/tv/R$string;->add_card_status_active:I

    invoke-virtual {v0, v10}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    invoke-virtual {v14, v13, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 166
    :cond_5
    sget v10, Lcom/gunes/tv/R$string;->add_card_status_open:I

    invoke-virtual {v0, v10}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    invoke-virtual {v14, v13, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 172
    :cond_6
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->contentXtream:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    const/16 v4, 0x8

    if-ne v1, v3, :cond_7

    move v3, v11

    goto :goto_5

    :cond_7
    move v3, v4

    :goto_5
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 173
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->contentM3u:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne v1, v3, :cond_8

    move v3, v11

    goto :goto_6

    :cond_8
    move v3, v4

    :goto_6
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 174
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->contentMacVod:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MAC:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne v1, v3, :cond_9

    move v3, v11

    goto :goto_7

    :cond_9
    move v3, v4

    :goto_7
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 175
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->contentMediaHubVod:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne v1, v3, :cond_a

    move v3, v11

    goto :goto_8

    :cond_a
    move v3, v4

    :goto_8
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 176
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->contentBulkVod:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->BULK:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne v1, v3, :cond_b

    move v3, v11

    goto :goto_9

    :cond_b
    move v3, v4

    :goto_9
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 177
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->contentDirectMedia:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne v1, v3, :cond_c

    move v3, v11

    goto :goto_a

    :cond_c
    move v3, v4

    :goto_a
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 179
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->layoutOptionalHeaders:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->BULK:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    if-ne v1, v3, :cond_d

    move v11, v4

    :cond_d
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 181
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/AddVodSourceFragment;->updateCardDirectionalNavigation(Lcom/gunes/tv/AddVodSourceFragment$SourceType;)V

    if-eqz p2, :cond_e

    .line 184
    sget-object v2, Lcom/gunes/tv/AddVodSourceFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->ordinal()I

    move-result v1

    aget v1, v2, v1

    packed-switch v1, :pswitch_data_0

    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    .line 190
    :pswitch_0
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etDirectMediaUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 189
    :pswitch_1
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etBulkUserVod:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 188
    :pswitch_2
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMediaHubVodName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 187
    :pswitch_3
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 186
    :pswitch_4
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputEditText;->requestFocus()Z

    return-void

    .line 185
    :pswitch_5
    invoke-direct {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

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
