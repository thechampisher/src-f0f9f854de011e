.class public final Lcom/gunes/tv/AddChannelToUserListFragment;
.super Landroidx/fragment/app/Fragment;
.source "AddChannelToUserListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AddChannelToUserListFragment$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAddChannelToUserListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddChannelToUserListFragment.kt\ncom/gunes/tv/AddChannelToUserListFragment\n+ 2 TextView.kt\nandroidx/core/widget/TextViewKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,476:1\n48#2,19:477\n84#2,3:496\n1563#3:499\n1634#3,3:500\n1878#3,3:503\n*S KotlinDebug\n*F\n+ 1 AddChannelToUserListFragment.kt\ncom/gunes/tv/AddChannelToUserListFragment\n*L\n91#1:477,19\n91#1:496,3\n159#1:499\n159#1:500,3\n232#1:503,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000x\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0007\u0018\u0000 P2\u00020\u0001:\u0001PB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J$\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020+2\u0008\u0010,\u001a\u0004\u0018\u00010-2\u0008\u0010.\u001a\u0004\u0018\u00010/H\u0016J\u001a\u00100\u001a\u0002012\u0006\u00102\u001a\u00020)2\u0008\u0010.\u001a\u0004\u0018\u00010/H\u0016J\u0008\u00103\u001a\u000201H\u0016J\u0008\u00104\u001a\u000201H\u0002J\u0008\u00105\u001a\u000201H\u0002J\u0008\u00106\u001a\u000201H\u0002J\u0008\u00107\u001a\u000201H\u0002J\u0010\u00108\u001a\u0002012\u0006\u00109\u001a\u00020\rH\u0002J\u0008\u0010:\u001a\u000201H\u0002J\u0008\u0010;\u001a\u000201H\u0002J2\u0010<\u001a\u0002012\u0006\u0010=\u001a\u00020\r2\u000c\u0010>\u001a\u0008\u0012\u0004\u0012\u00020\r0\n2\u0012\u0010?\u001a\u000e\u0012\u0004\u0012\u00020A\u0012\u0004\u0012\u0002010@H\u0002J\u0008\u0010B\u001a\u000201H\u0002J\u0012\u0010C\u001a\u0002012\u0008\u0008\u0002\u0010D\u001a\u00020\u0013H\u0002J\u0008\u0010E\u001a\u000201H\u0002J\u0008\u0010F\u001a\u000201H\u0002J\u0008\u0010G\u001a\u000201H\u0002J\u001e\u0010H\u001a\u0002012\u0006\u0010I\u001a\u00020)2\u000c\u0010J\u001a\u0008\u0012\u0004\u0012\u00020\u00130KH\u0002J\u0010\u0010L\u001a\u0002012\u0006\u0010I\u001a\u00020)H\u0002J\u0008\u0010M\u001a\u000201H\u0002J\u0008\u0010N\u001a\u000201H\u0002J\n\u0010O\u001a\u0004\u0018\u00010\u0018H\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\r0\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0017\u001a\u00020\u00188BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001b\u0010\u001c\u001a\u0004\u0008\u0019\u0010\u001aR\u001b\u0010\u001d\u001a\u00020\r8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008 \u0010\u001c\u001a\u0004\u0008\u001e\u0010\u001fR\u001d\u0010!\u001a\u0004\u0018\u00010\r8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008#\u0010\u001c\u001a\u0004\u0008\"\u0010\u001fR\u0016\u0010$\u001a\u0004\u0018\u00010%8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008&\u0010\'\u00a8\u0006Q"
    }
    d2 = {
        "Lcom/gunes/tv/AddChannelToUserListFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;",
        "availableLists",
        "",
        "Lcom/gunes/tv/ManagedUserM3uListSummary;",
        "availableCategories",
        "",
        "selectedList",
        "selectedCategory",
        "channelNameKeyListener",
        "Landroid/text/method/KeyListener;",
        "isCreatingNewList",
        "",
        "isCreatingNewCategory",
        "listNameKeyListener",
        "categoryNameKeyListener",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "getChannel",
        "()Lcom/gunes/tv/Channel;",
        "channel$delegate",
        "Lkotlin/Lazy;",
        "contentType",
        "getContentType",
        "()Ljava/lang/String;",
        "contentType$delegate",
        "sourceProviderId",
        "getSourceProviderId",
        "sourceProviderId$delegate",
        "mainActivity",
        "Lcom/gunes/tv/MainActivity;",
        "getMainActivity",
        "()Lcom/gunes/tv/MainActivity;",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onViewCreated",
        "",
        "view",
        "onDestroyView",
        "bindChannelPreview",
        "setupListeners",
        "setupTvNavigation",
        "loadLists",
        "loadCategoriesForSelectedList",
        "filePath",
        "showListSelectionDialog",
        "showCategorySelectionDialog",
        "showSelectionDialog",
        "title",
        "options",
        "onSelected",
        "Lkotlin/Function1;",
        "",
        "switchToNewListMode",
        "switchToNewCategoryMode",
        "preserveExistingText",
        "refreshListInput",
        "refreshChannelNameInput",
        "refreshCategoryInput",
        "configureTvInputKeyboard",
        "input",
        "isEditable",
        "Lkotlin/Function0;",
        "showKeyboardForInput",
        "commitTextInputs",
        "saveSelection",
        "readChannelArg",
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

.field private static final ARG_CHANNEL:Ljava/lang/String; = "arg_channel"

.field private static final ARG_CONTENT_TYPE:Ljava/lang/String; = "arg_content_type"

.field private static final ARG_SOURCE_PROVIDER_ID:Ljava/lang/String; = "arg_source_provider_id"

.field public static final Companion:Lcom/gunes/tv/AddChannelToUserListFragment$Companion;


# instance fields
.field private _binding:Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

.field private availableCategories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private availableLists:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/ManagedUserM3uListSummary;",
            ">;"
        }
    .end annotation
.end field

.field private categoryNameKeyListener:Landroid/text/method/KeyListener;

.field private final channel$delegate:Lkotlin/Lazy;

.field private channelNameKeyListener:Landroid/text/method/KeyListener;

.field private final contentType$delegate:Lkotlin/Lazy;

.field private isCreatingNewCategory:Z

.field private isCreatingNewList:Z

.field private listNameKeyListener:Landroid/text/method/KeyListener;

.field private selectedCategory:Ljava/lang/String;

.field private selectedList:Lcom/gunes/tv/ManagedUserM3uListSummary;

.field private final sourceProviderId$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$-1JWqy92ulii33sPP7WKGzkQ5Xg(Lcom/gunes/tv/AddChannelToUserListFragment;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->showListSelectionDialog$lambda$1(Lcom/gunes/tv/AddChannelToUserListFragment;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$98MEJJwARDiX6q3hRmtq733M2F4(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->sourceProviderId_delegate$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CUcMAQxZn5tpL7WwCXQnBAV2YlI(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/AddChannelToUserListFragment;->configureTvInputKeyboard$lambda$1(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$HB0zMYeifEkFwahNajZ-JdE6OtQ(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupListeners$lambda$2(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$J8NoL5nrGWF-5zbNjDCLDX9ZAJs(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupListeners$lambda$1(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JX3BsrbZYCyy9GpnJJ3a6iuAVkE(Lcom/gunes/tv/AddChannelToUserListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupTvNavigation$lambda$3(Lcom/gunes/tv/AddChannelToUserListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$QewrMIL7CWZPE_258bj6W2_1Ljc(Lcom/gunes/tv/AddChannelToUserListFragment;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->showCategorySelectionDialog$lambda$1(Lcom/gunes/tv/AddChannelToUserListFragment;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$R85gwlMIGJkB9GMxKK1RZ2A6pP4(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/Channel;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->channel_delegate$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/Channel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RUz-NY_Gyqa_jMHwCiAgBo0IdVE(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupListeners$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TE00Zg6RGyXyt0-9k0vcyJEWrIQ(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/AddChannelToUserListFragment;->configureTvInputKeyboard$lambda$0(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TOJ-nGe6Fdsy8ckISCSKyWPPyDE(Lkotlin/jvm/functions/Function1;ILandroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/AddChannelToUserListFragment;->showSelectionDialog$lambda$1$0$0(Lkotlin/jvm/functions/Function1;ILandroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TwuIHUfFEoup3WHXn5skaR3hFOE(Lcom/gunes/tv/AddChannelToUserListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupTvNavigation$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XIcB_y8nbA0iLj8Jm_JRKFK3LKY(Lcom/gunes/tv/AddChannelToUserListFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupTvNavigation$lambda$2(Lcom/gunes/tv/AddChannelToUserListFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$YboS6McPFfXZgVLGCbsGePYQ8lk(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupListeners$lambda$3(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d12ShXHc8ZcDiiqxdfH0tBbUdcI(Landroid/widget/LinearLayout;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->showSelectionDialog$lambda$3(Landroid/widget/LinearLayout;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d7oZPzJruv4DJOhJZW-Cyh4kSH4(Landroid/view/inputmethod/InputMethodManager;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->showKeyboardForInput$lambda$0(Landroid/view/inputmethod/InputMethodManager;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nrFNCTkYN9wnfBvIKYzYnVMyau8()Z
    .locals 1

    invoke-static {}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupTvNavigation$lambda$1()Z

    move-result v0

    return v0
.end method

.method public static synthetic $r8$lambda$vSDP2a7F-jNGOREDQ_-DJuuLDlY(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->contentType_delegate$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wWBpSTGaEW5dLWxarMJ25ARcq4s(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->showSelectionDialog$lambda$2$0(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AddChannelToUserListFragment;->Companion:Lcom/gunes/tv/AddChannelToUserListFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/AddChannelToUserListFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 33
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableLists:Ljava/util/List;

    .line 34
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableCategories:Ljava/util/List;

    .line 45
    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->channel$delegate:Lkotlin/Lazy;

    .line 46
    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->contentType$delegate:Lkotlin/Lazy;

    .line 49
    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->sourceProviderId$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getAvailableCategories$p(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/util/List;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableCategories:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getAvailableLists$p(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/util/List;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableLists:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getBinding(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getChannel(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/Channel;
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContentType(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getContentType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSelectedList$p(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/ManagedUserM3uListSummary;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedList:Lcom/gunes/tv/ManagedUserM3uListSummary;

    return-object p0
.end method

.method public static final synthetic access$getSourceProviderId(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getSourceProviderId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setAvailableCategories$p(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/util/List;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableCategories:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setAvailableLists$p(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/util/List;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableLists:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$switchToNewListMode(Lcom/gunes/tv/AddChannelToUserListFragment;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewListMode()V

    return-void
.end method

.method private final bindChannelPreview()V
    .locals 3

    .line 84
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->tvChannelName:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->tvChannelMeta:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getContentType()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "radio"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 86
    sget v1, Lcom/gunes/tv/R$string;->ui_radyo:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_0

    .line 88
    :cond_0
    sget v1, Lcom/gunes/tv/R$string;->ui_canl_tv:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 85
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 91
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    const-string v1, "etChannelName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    .line 495
    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$bindChannelPreview$$inlined$doAfterTextChanged$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$bindChannelPreview$$inlined$doAfterTextChanged$1;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    .line 496
    check-cast v1, Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 95
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 96
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 98
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 99
    sget v2, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/request/RequestOptions;

    .line 100
    sget v2, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    .line 97
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 102
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->ivChannelLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    return-void
.end method

.method private static final channel_delegate$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/Channel;
    .locals 1

    .line 45
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->readChannelArg()Lcom/gunes/tv/Channel;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final commitTextInputs()V
    .locals 3

    .line 377
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ScrollView;->requestFocus()Z

    .line 378
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->clearFocus()V

    .line 379
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->clearFocus()V

    .line 380
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->clearFocus()V

    .line 381
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 382
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private final configureTvInputKeyboard(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 347
    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda17;

    invoke-direct {v0, p2, p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda17;-><init>(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;

    invoke-direct {v0, p2, p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;-><init>(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final configureTvInputKeyboard$lambda$0(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 348
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 349
    invoke-direct {p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment;->showKeyboardForInput(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private static final configureTvInputKeyboard$lambda$1(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 353
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    const/4 p5, 0x0

    if-nez p3, :cond_2

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p0, 0x17

    if-eq p4, p0, :cond_1

    const/16 p0, 0x42

    if-eq p4, p0, :cond_1

    const/16 p0, 0xa0

    if-eq p4, p0, :cond_1

    return p5

    .line 360
    :cond_1
    invoke-direct {p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment;->showKeyboardForInput(Landroid/view/View;)V

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return p5
.end method

.method private static final contentType_delegate$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "arg_content_type"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lcom/gunes/tv/UserChannelListsDatabaseKt;->normalizeLiveContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getChannel()Lcom/gunes/tv/Channel;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->channel$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method private final getContentType()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->contentType$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final getMainActivity()Lcom/gunes/tv/MainActivity;
    .locals 2

    .line 53
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private final getSourceProviderId()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->sourceProviderId$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final loadCategoriesForSelectedList(Ljava/lang/String;)V
    .locals 7

    .line 143
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final loadLists()V
    .locals 8

    .line 128
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 129
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$loadLists$1;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v0, v3}, Lcom/gunes/tv/AddChannelToUserListFragment$loadLists$1;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final readChannelArg()Lcom/gunes/tv/Channel;
    .locals 4

    .line 450
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 451
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const-string v3, "arg_channel"

    if-lt v1, v2, :cond_1

    .line 452
    const-class v1, Lcom/gunes/tv/Channel;

    invoke-static {v0, v3, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    return-object v0

    .line 454
    :cond_1
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method private final refreshCategoryInput()V
    .locals 2

    .line 321
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setEnabled(Z)V

    .line 322
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setFocusable(Z)V

    .line 323
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setFocusableInTouchMode(Z)V

    .line 324
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setClickable(Z)V

    .line 325
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setCursorVisible(Z)V

    .line 326
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setLongClickable(Z)V

    .line 327
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    if-eqz v1, :cond_0

    .line 328
    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->categoryNameKeyListener:Landroid/text/method/KeyListener;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 327
    :goto_0
    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 332
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const v1, 0x3f59999a    # 0.85f

    :goto_1
    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setAlpha(F)V

    .line 333
    iget-boolean v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    if-eqz v0, :cond_4

    .line 334
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 335
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 337
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    sget v1, Lcom/gunes/tv/R$string;->ui_custom_category_name_hint:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setHint(Ljava/lang/CharSequence;)V

    return-void

    .line 339
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedCategory:Ljava/lang/String;

    if-nez v1, :cond_5

    const-string v1, ""

    :cond_5
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final refreshChannelNameInput()V
    .locals 2

    .line 306
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setEnabled(Z)V

    .line 307
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setFocusable(Z)V

    .line 308
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setFocusableInTouchMode(Z)V

    .line 309
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setClickable(Z)V

    .line 310
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setCursorVisible(Z)V

    .line 311
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setLongClickable(Z)V

    .line 312
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->channelNameKeyListener:Landroid/text/method/KeyListener;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 313
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setAlpha(F)V

    .line 314
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 315
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 317
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    sget v1, Lcom/gunes/tv/R$string;->ui_custom_channel_name_hint:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final refreshListInput()V
    .locals 4

    .line 283
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setEnabled(Z)V

    .line 284
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setFocusable(Z)V

    .line 285
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setFocusableInTouchMode(Z)V

    .line 286
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setClickable(Z)V

    .line 287
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setCursorVisible(Z)V

    .line 288
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setLongClickable(Z)V

    .line 289
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 290
    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->listNameKeyListener:Landroid/text/method/KeyListener;

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 289
    :goto_0
    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 294
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const v1, 0x3f59999a    # 0.85f

    :goto_1
    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setAlpha(F)V

    .line 295
    iget-boolean v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    const-string v1, ""

    if-eqz v0, :cond_4

    .line 296
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 297
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 299
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    sget v1, Lcom/gunes/tv/R$string;->ui_custom_list_name_hint:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setHint(Ljava/lang/CharSequence;)V

    return-void

    .line 301
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-object v3, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedList:Lcom/gunes/tv/ManagedUserM3uListSummary;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lcom/gunes/tv/ManagedUserM3uListSummary;->getName()Ljava/lang/String;

    move-result-object v2

    :cond_5
    if-nez v2, :cond_6

    goto :goto_2

    :cond_6
    move-object v1, v2

    :goto_2
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final saveSelection()V
    .locals 12

    .line 386
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object v3

    if-nez v3, :cond_0

    return-void

    .line 387
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->commitTextInputs()V

    .line 388
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    const-string v2, ""

    if-nez v0, :cond_2

    move-object v0, v2

    .line 389
    :cond_2
    iget-boolean v4, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    if-eqz v4, :cond_4

    .line 390
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v4}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_3
    move-object v4, v1

    :goto_1
    if-nez v4, :cond_6

    goto :goto_3

    .line 392
    :cond_4
    iget-object v4, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedList:Lcom/gunes/tv/ManagedUserM3uListSummary;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/gunes/tv/ManagedUserM3uListSummary;->getName()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_5
    move-object v4, v1

    :goto_2
    if-nez v4, :cond_6

    :goto_3
    move-object v4, v2

    .line 394
    :cond_6
    iget-boolean v5, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    if-eqz v5, :cond_8

    .line 395
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v5

    iget-object v5, v5, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_7
    if-nez v1, :cond_9

    goto :goto_4

    .line 397
    :cond_8
    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedCategory:Ljava/lang/String;

    if-nez v1, :cond_9

    :goto_4
    move-object v5, v2

    goto :goto_5

    :cond_9
    move-object v5, v1

    .line 400
    :goto_5
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    .line 401
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_enter_custom_channel_name:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 404
    :cond_a
    move-object v1, v4

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 405
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_enter_custom_list_name:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 408
    :cond_b
    move-object v1, v5

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 409
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_enter_custom_category_name:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 413
    :cond_c
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSave:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 414
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    move-object v2, v0

    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;

    const/4 v6, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    move-object v6, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final setupListeners()V
    .locals 2

    .line 106
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSelectList:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSelectCategory:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSave:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnCancel:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupListeners$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    .line 106
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->showListSelectionDialog()V

    return-void
.end method

.method private static final setupListeners$lambda$1(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->showCategorySelectionDialog()V

    return-void
.end method

.method private static final setupListeners$lambda$2(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    .line 108
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->saveSelection()V

    return-void
.end method

.method private static final setupListeners$lambda$3(Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private final setupTvNavigation()V
    .locals 2

    .line 115
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    sget-object v1, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 118
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSelectList:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->post(Ljava/lang/Runnable;)Z

    .line 122
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    const-string v1, "etChannelName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda12;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->configureTvInputKeyboard(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 123
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    const-string v1, "etListName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->configureTvInputKeyboard(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 124
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    const-string v1, "etCategoryName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->configureTvInputKeyboard(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final setupTvNavigation$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)V
    .locals 0

    .line 119
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSelectList:Landroid/widget/Button;

    invoke-virtual {p0}, Landroid/widget/Button;->requestFocus()Z

    return-void
.end method

.method private static final setupTvNavigation$lambda$1()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method private static final setupTvNavigation$lambda$2(Lcom/gunes/tv/AddChannelToUserListFragment;)Z
    .locals 0

    .line 123
    iget-boolean p0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    return p0
.end method

.method private static final setupTvNavigation$lambda$3(Lcom/gunes/tv/AddChannelToUserListFragment;)Z
    .locals 0

    .line 124
    iget-boolean p0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    return p0
.end method

.method private final showCategorySelectionDialog()V
    .locals 3

    .line 182
    iget-boolean v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v2, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedList:Lcom/gunes/tv/ManagedUserM3uListSummary;

    if-nez v2, :cond_0

    .line 183
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->toast_select_list_first:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 188
    invoke-static {p0, v1, v0, v2}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewCategoryMode$default(Lcom/gunes/tv/AddChannelToUserListFragment;ZILjava/lang/Object;)V

    return-void

    .line 192
    :cond_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    .line 193
    sget v1, Lcom/gunes/tv/R$string;->channel_action_create_new_category:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableCategories:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 192
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 197
    sget v1, Lcom/gunes/tv/R$string;->ui_select_category:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    new-instance v2, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-direct {p0, v1, v0, v2}, Lcom/gunes/tv/AddChannelToUserListFragment;->showSelectionDialog(Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final showCategorySelectionDialog$lambda$1(Lcom/gunes/tv/AddChannelToUserListFragment;I)Lkotlin/Unit;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 201
    invoke-static {p0, v0, v1, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewCategoryMode$default(Lcom/gunes/tv/AddChannelToUserListFragment;ZILjava/lang/Object;)V

    .line 202
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 205
    :cond_0
    iget-object v2, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableCategories:Ljava/util/List;

    sub-int/2addr p1, v1

    invoke-static {v2, p1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedCategory:Ljava/lang/String;

    .line 206
    iput-boolean v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    .line 207
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->refreshCategoryInput()V

    .line 208
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showKeyboardForInput(Landroid/view/View;)V
    .locals 2

    .line 369
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 370
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 371
    new-instance v1, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda16;

    invoke-direct {v1, v0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda16;-><init>(Landroid/view/inputmethod/InputMethodManager;Landroid/view/View;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final showKeyboardForInput$lambda$0(Landroid/view/inputmethod/InputMethodManager;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    .line 372
    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method private final showListSelectionDialog()V
    .locals 5

    .line 157
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    .line 158
    sget v1, Lcom/gunes/tv/R$string;->channel_action_create_new_list:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableLists:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 499
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 500
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 501
    check-cast v4, Lcom/gunes/tv/ManagedUserM3uListSummary;

    .line 159
    invoke-virtual {v4}, Lcom/gunes/tv/ManagedUserM3uListSummary;->getName()Ljava/lang/String;

    move-result-object v4

    .line 501
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 502
    :cond_0
    check-cast v3, Ljava/util/List;

    .line 499
    check-cast v3, Ljava/util/Collection;

    .line 159
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 157
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 162
    sget v1, Lcom/gunes/tv/R$string;->ui_select_list:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    new-instance v2, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;)V

    invoke-direct {p0, v1, v0, v2}, Lcom/gunes/tv/AddChannelToUserListFragment;->showSelectionDialog(Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final showListSelectionDialog$lambda$1(Lcom/gunes/tv/AddChannelToUserListFragment;I)Lkotlin/Unit;
    .locals 2

    if-nez p1, :cond_0

    .line 166
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewListMode()V

    .line 167
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableLists:Ljava/util/List;

    add-int/lit8 p1, p1, -0x1

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ManagedUserM3uListSummary;

    if-nez p1, :cond_1

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 171
    :cond_1
    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedList:Lcom/gunes/tv/ManagedUserM3uListSummary;

    const/4 v0, 0x0

    .line 172
    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedCategory:Ljava/lang/String;

    const/4 v0, 0x0

    .line 173
    iput-boolean v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    .line 174
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->availableCategories:Ljava/util/List;

    .line 175
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->refreshListInput()V

    .line 176
    invoke-direct {p0, v0}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewCategoryMode(Z)V

    .line 177
    invoke-virtual {p1}, Lcom/gunes/tv/ManagedUserM3uListSummary;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->loadCategoriesForSelectedList(Ljava/lang/String;)V

    .line 178
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showSelectionDialog(Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 216
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 217
    :cond_0
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 218
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 219
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    const-string v1, "create(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 222
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 223
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x18

    int-to-float v3, v3

    mul-float/2addr v3, v1

    float-to-int v3, v3

    const/16 v4, 0xc

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v1, v4

    .line 224
    invoke-virtual {v2, v3, v1, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 232
    check-cast p2, Ljava/lang/Iterable;

    .line 504
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    move v3, v1

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    if-eqz v4, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v6, v3, 0x1

    if-gez v3, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    check-cast v4, Ljava/lang/String;

    .line 234
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 235
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 236
    sget v4, Lcom/gunes/tv/R$drawable;->channel_card_selector:I

    invoke-virtual {v0, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 237
    invoke-virtual {v7, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 238
    invoke-virtual {v7, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 239
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v0}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 240
    new-instance v4, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda19;

    invoke-direct {v4, p3, v3, p1}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda19;-><init>(Lkotlin/jvm/functions/Function1;ILandroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    check-cast v7, Landroid/view/View;

    .line 233
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v3, v6

    goto :goto_0

    .line 249
    :cond_2
    new-instance p2, Landroid/widget/Button;

    invoke-direct {p2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 250
    sget p3, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p0, p3}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I)Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 251
    sget p3, Lcom/gunes/tv/R$drawable;->channel_card_selector:I

    invoke-virtual {v0, p3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 252
    invoke-virtual {p2, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 253
    invoke-virtual {p2, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 254
    sget-object p3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p3, v0}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 255
    new-instance p3, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda1;

    invoke-direct {p3, p1}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda1;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    check-cast p2, Landroid/view/View;

    .line 248
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    move-object p2, v2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 260
    new-instance p2, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda2;

    invoke-direct {p2, v2}, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda2;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 263
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showSelectionDialog$lambda$1$0$0(Lkotlin/jvm/functions/Function1;ILandroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 241
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private static final showSelectionDialog$lambda$2$0(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 255
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private static final showSelectionDialog$lambda$3(Landroid/widget/LinearLayout;Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 261
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final sourceProviderId_delegate$lambda$0(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "arg_source_provider_id"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private final switchToNewCategoryMode(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 274
    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedCategory:Ljava/lang/String;

    const/4 v0, 0x1

    .line 275
    iput-boolean v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewCategory:Z

    if-nez p1, :cond_0

    .line 277
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 279
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->refreshCategoryInput()V

    return-void
.end method

.method static synthetic switchToNewCategoryMode$default(Lcom/gunes/tv/AddChannelToUserListFragment;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 273
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewCategoryMode(Z)V

    return-void
.end method

.method private final switchToNewListMode()V
    .locals 3

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->selectedList:Lcom/gunes/tv/ManagedUserM3uListSummary;

    const/4 v1, 0x1

    .line 268
    iput-boolean v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->isCreatingNewList:Z

    .line 269
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->refreshListInput()V

    const/4 v2, 0x0

    .line 270
    invoke-static {p0, v2, v1, v0}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewCategoryMode$default(Lcom/gunes/tv/AddChannelToUserListFragment;ZILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 60
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    .line 61
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 79
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 66
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getKeyListener()Landroid/text/method/KeyListener;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->channelNameKeyListener:Landroid/text/method/KeyListener;

    .line 67
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getKeyListener()Landroid/text/method/KeyListener;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->listNameKeyListener:Landroid/text/method/KeyListener;

    .line 68
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getKeyListener()Landroid/text/method/KeyListener;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment;->categoryNameKeyListener:Landroid/text/method/KeyListener;

    .line 69
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->bindChannelPreview()V

    .line 70
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupListeners()V

    .line 71
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->refreshChannelNameInput()V

    .line 72
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->refreshListInput()V

    .line 73
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->refreshCategoryInput()V

    .line 74
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->loadLists()V

    .line 75
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment;->setupTvNavigation()V

    return-void
.end method
