.class public final Lcom/gunes/tv/VodSearchFragment;
.super Landroidx/fragment/app/Fragment;
.source "VodSearchFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodSearchFragment$Companion;,
        Lcom/gunes/tv/VodSearchFragment$GridSpacingItemDecoration;,
        Lcom/gunes/tv/VodSearchFragment$KeyModel;,
        Lcom/gunes/tv/VodSearchFragment$KeyType;,
        Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;,
        Lcom/gunes/tv/VodSearchFragment$KeyboardMode;,
        Lcom/gunes/tv/VodSearchFragment$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodSearchFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodSearchFragment.kt\ncom/gunes/tv/VodSearchFragment\n+ 2 TextView.kt\nandroidx/core/widget/TextViewKt\n+ 3 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1490:1\n48#2,19:1491\n84#2,3:1510\n1179#3,2:1513\n1179#3,2:1515\n1179#3,2:1517\n1179#3,2:1519\n1869#4,2:1521\n1869#4,2:1523\n360#4,7:1525\n360#4,7:1533\n1878#4,3:1540\n360#4,7:1543\n1#5:1532\n*S KotlinDebug\n*F\n+ 1 VodSearchFragment.kt\ncom/gunes/tv/VodSearchFragment\n*L\n219#1:1491,19\n219#1:1510,3\n636#1:1513,2\n647#1:1515,2\n658#1:1517,2\n669#1:1519,2\n671#1:1521,2\n673#1:1523,2\n695#1:1525,7\n901#1:1533,7\n1283#1:1540,3\n536#1:1543,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00c8\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u001d\u0008\u0007\u0018\u0000 ~2\u00020\u0001:\u0006yz{|}~B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u00109\u001a\u00020:2\u0008\u0010;\u001a\u0004\u0018\u00010<H\u0016J$\u0010=\u001a\u00020>2\u0006\u0010?\u001a\u00020@2\u0008\u0010A\u001a\u0004\u0018\u00010B2\u0008\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u001a\u0010C\u001a\u00020:2\u0006\u0010D\u001a\u00020>2\u0008\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u0010\u0010E\u001a\u00020:2\u0006\u0010F\u001a\u00020GH\u0016J\u0008\u0010H\u001a\u00020:H\u0002J\u0008\u0010I\u001a\u00020:H\u0002J\u0008\u0010J\u001a\u00020:H\u0016J\u0008\u0010K\u001a\u00020:H\u0002J\u0008\u0010L\u001a\u00020:H\u0002J\u0008\u0010M\u001a\u00020:H\u0002J\u0008\u0010N\u001a\u00020:H\u0002J\u0010\u0010O\u001a\u00020:2\u0006\u0010P\u001a\u00020,H\u0002J\u0008\u0010Q\u001a\u00020:H\u0002J\u0018\u0010R\u001a\u00020,2\u0006\u0010S\u001a\u00020\u000c2\u0006\u0010T\u001a\u00020UH\u0002J\u0008\u0010V\u001a\u00020:H\u0002J\u0010\u0010W\u001a\u00020:2\u0006\u0010X\u001a\u00020/H\u0002J\u0008\u0010Y\u001a\u00020:H\u0002J\u0008\u0010Z\u001a\u00020:H\u0002J\u0010\u0010[\u001a\u00020:2\u0006\u0010\\\u001a\u00020/H\u0002J\u0008\u0010]\u001a\u00020:H\u0002J\u0008\u0010^\u001a\u00020:H\u0002J\u0008\u0010_\u001a\u00020:H\u0002J\u0018\u0010`\u001a\u00020\u000c2\u0006\u0010a\u001a\u00020b2\u0006\u0010c\u001a\u00020\u000cH\u0002J\u0010\u0010d\u001a\u00020:2\u0006\u0010e\u001a\u000204H\u0002J\u0018\u0010f\u001a\u00020:2\u0006\u0010g\u001a\u00020/2\u0006\u0010h\u001a\u00020,H\u0002J\u0008\u0010i\u001a\u00020:H\u0002J\u0008\u0010j\u001a\u00020:H\u0002J\u0010\u0010k\u001a\u00020:2\u0006\u0010l\u001a\u00020,H\u0002J\u0008\u0010m\u001a\u00020:H\u0002J\u0018\u0010n\u001a\u00020:2\u0006\u0010g\u001a\u00020/2\u0006\u0010h\u001a\u00020,H\u0002J\u0010\u0010o\u001a\u00020:2\u0006\u0010p\u001a\u00020(H\u0002J\u0010\u0010q\u001a\u00020:2\u0006\u0010p\u001a\u00020(H\u0002J\u0018\u0010r\u001a\u00020:2\u0006\u0010e\u001a\u0002042\u0006\u0010s\u001a\u00020>H\u0002J\u0008\u0010t\u001a\u00020:H\u0002J\u0018\u0010u\u001a\u00020:2\u0006\u0010s\u001a\u00020>2\u0006\u0010v\u001a\u00020/H\u0002J\u0018\u0010w\u001a\u00020:2\u0006\u0010e\u001a\u0002042\u0006\u0010x\u001a\u00020>H\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001d\u0010\r\u001a\u0004\u0018\u00010\u000e8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000f\u0010\u0010R\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\u0012\u001a\u0004\u0008\u0015\u0010\u0016R\u001b\u0010\u0018\u001a\u00020\u00198BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001c\u0010\u0012\u001a\u0004\u0008\u001a\u0010\u001bR\u000e\u0010\u001d\u001a\u00020\u001eX\u0082.\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001f\u001a\u00060 R\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000R\u0012\u0010!\u001a\u00060\"j\u0002`#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010&\u001a\n\u0012\u0004\u0012\u00020(\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010-\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020/0.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u00102\u001a\u0012\u0012\u0004\u0012\u00020403j\u0008\u0012\u0004\u0012\u000204`5X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u00106\u001a\u0010\u0012\u000c\u0012\n 8*\u0004\u0018\u00010/0/07X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u007f"
    }
    d2 = {
        "Lcom/gunes/tv/VodSearchFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentVodSearchBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;",
        "keyPreviewPopup",
        "Landroid/widget/PopupWindow;",
        "sourceId",
        "",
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
        "historyManager",
        "Lcom/gunes/tv/SearchHistoryManager;",
        "getHistoryManager",
        "()Lcom/gunes/tv/SearchHistoryManager;",
        "historyManager$delegate",
        "searchAdapter",
        "Lcom/gunes/tv/VodGridAdapter;",
        "keyboardAdapter",
        "Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;",
        "currentQuery",
        "Ljava/lang/StringBuilder;",
        "Lkotlin/text/StringBuilder;",
        "searchJob",
        "Lkotlinx/coroutines/Job;",
        "vodSearchCache",
        "",
        "Lcom/gunes/tv/VodListSummary;",
        "voiceRecognizer",
        "Lcom/gunes/tv/VoiceSearchRecognizer;",
        "isVoiceListening",
        "",
        "sourceNamesMap",
        "",
        "",
        "keyboardMode",
        "Lcom/gunes/tv/VodSearchFragment$KeyboardMode;",
        "keyboardKeys",
        "Ljava/util/ArrayList;",
        "Lcom/gunes/tv/VodSearchFragment$KeyModel;",
        "Lkotlin/collections/ArrayList;",
        "voicePermissionLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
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
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "applyInitialFocus",
        "focusFirstKeyboardKey",
        "onDestroyView",
        "setupUI",
        "loadSourceNames",
        "setupSearchInput",
        "setupToggleKeyboardButton",
        "applyKeyboardTypeMode",
        "initialSetup",
        "setupHardwareKeyListener",
        "handleHardwareKey",
        "keyCode",
        "event",
        "Landroid/view/KeyEvent;",
        "setupHistoryChips",
        "showHistoryOptionsDialog",
        "selectedQuery",
        "setupBackButton",
        "refreshKeyboardKeys",
        "addKeyboardActionKeys",
        "modeLabel",
        "switchKeyboardMode",
        "setupKeyboardRecyclerView",
        "setupResultsRecyclerView",
        "calculateBestSpanCount",
        "context",
        "Landroid/content/Context;",
        "columnWidthDp",
        "handleKeyClick",
        "key",
        "replaceQuery",
        "query",
        "saveToHistory",
        "startVoiceSearch",
        "launchVoiceSearch",
        "setVoiceListening",
        "listening",
        "updateSearchDisplay",
        "performSearch",
        "handleVodLongClick",
        "item",
        "addToWatchlist",
        "handleKeyLongClick",
        "anchorView",
        "pulseSearchQueryView",
        "showKeyPreviewBubble",
        "charText",
        "showAlternateCharPicker",
        "anchor",
        "KeyModel",
        "KeyType",
        "KeyboardMode",
        "GridSpacingItemDecoration",
        "KeyboardAdapter",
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

.field public static final Companion:Lcom/gunes/tv/VodSearchFragment$Companion;

.field private static final TAG:Ljava/lang/String; = "VodSearchFragment"


# instance fields
.field private _binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

.field private currentQuery:Ljava/lang/StringBuilder;

.field private final historyManager$delegate:Lkotlin/Lazy;

.field private isVoiceListening:Z

.field private keyPreviewPopup:Landroid/widget/PopupWindow;

.field private keyboardAdapter:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

.field private final keyboardKeys:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/gunes/tv/VodSearchFragment$KeyModel;",
            ">;"
        }
    .end annotation
.end field

.field private keyboardMode:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

.field private final mainActivity$delegate:Lkotlin/Lazy;

.field private searchAdapter:Lcom/gunes/tv/VodGridAdapter;

.field private searchJob:Lkotlinx/coroutines/Job;

.field private sourceId:I

.field private sourceNamesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final vodDao$delegate:Lkotlin/Lazy;

.field private vodSearchCache:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;"
        }
    .end annotation
.end field

.field private final voicePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;


# direct methods
.method public static synthetic $r8$lambda$-FC5XfRFQgzajJ9qlwFGqu1ntWU(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->showKeyPreviewBubble$lambda$4(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0ziBESQZQg7CHUzXcXvOyyQVSko(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->setupToggleKeyboardButton$lambda$1(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ACN0eiMt9qPdoLy9KkGffM2hdgU(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->setupBackButton$lambda$2(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$AZz8eSwimSo542iwjKS-vbBDbLQ(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->launchVoiceSearch$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Bb_WbFMO9NK6nWc4nOO9FOnUn20(Lcom/gunes/tv/VodSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->applyKeyboardTypeMode$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ED7VaSoMPEjH9ldJ95I27-VXVzY(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->setupToggleKeyboardButton$lambda$2(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$FgU36F9EUbQzoChTqDtwk-tdLdw(Lcom/gunes/tv/VodSearchFragment;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->launchVoiceSearch$lambda$2(Lcom/gunes/tv/VodSearchFragment;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Ids7hp6z-1YMJMT9vbi4DnhHzq4(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$M1nV-noqczST5LjxRxR3NVTNXfs(Landroid/content/Context;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->launchVoiceSearch$lambda$1(Landroid/content/Context;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MtCzKgJI-33cXH-AoZJzOVHzNo8(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->showKeyPreviewBubble$lambda$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NVxNyFagQ5j4feGOgTuI5t_Agy8(Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->showAlternateCharPicker$lambda$2$0$2(Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$PdJebNDdEwyu3o954CuGKN1PNCg(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->showKeyPreviewBubble$lambda$4$0(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    return-void
.end method

.method public static synthetic $r8$lambda$R74cXRZiq_lT4xhZcxyfXzL-iHk(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/SearchHistoryManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->historyManager_delegate$lambda$0(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/SearchHistoryManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RAeDwcKQIF2fqAAbPWcvkK6Dp8E(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey$lambda$0(Lcom/gunes/tv/VodSearchFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TDZHTuF_br5k6BD3Lmx1UNvckVY(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->showHistoryOptionsDialog$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$UcY_C7cmbyDDm9bDyAhxaRXCO2c(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->setupSearchInput$lambda$3(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$VZ8Szmf9Qz6aeAqQln2yra8D-ys(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->setupSearchInput$lambda$5(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$VuE-ARL6FkOJBzvXh0tdFHhKlG0(Landroid/widget/PopupWindow;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->showKeyPreviewBubble$lambda$4$0$0(Landroid/widget/PopupWindow;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xek7jCALj7Pp2qY2EuySIWxjIw4(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips$lambda$1(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Y3s5oJ18zSREw0V5uUipaLaIJwI(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->vodDao_delegate$lambda$0(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$aInaSChAMDVqMk8M48O6tzP3we0(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->handleVodLongClick$lambda$0(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$aQV62BBl8DFfk2ciWaUYBlEPtUk(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->setupBackButton$lambda$1(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$cRRhsvrOKPBkL5c4ukY30jZmAeM(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->setupToggleKeyboardButton$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dD56XBjJvQotFsgVffzthCR_q7s(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->setupSearchInput$lambda$4(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iCfS6G_Kw3HwuYnAim17xLAO7fU(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->pulseSearchQueryView$lambda$0(Lcom/gunes/tv/VodSearchFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iK5nlRMZ1B1cgehyxC7f_fqRo0w(Lcom/gunes/tv/VodSearchFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->setupSearchInput$lambda$1(Lcom/gunes/tv/VodSearchFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ixCUjOBGxILzLHZBlEh-wh0OEwY(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/Boolean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->voicePermissionLauncher$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$klmvQL_jCjVWfWVunJZlFqX4AZA(Lcom/gunes/tv/VodSearchFragment;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->switchKeyboardMode$lambda$1(Lcom/gunes/tv/VodSearchFragment;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$knuvTlPN-XGAOWVp3PDS860C-H8(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->setupResultsRecyclerView$lambda$0(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kofvymDYwRcvTrIkv7wtS9yK6IY(Landroid/widget/Button;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->showAlternateCharPicker$lambda$2$1(Landroid/widget/Button;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oXYpUZIMjQ7oVhAOnGJFQ247c40(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->setupSearchInput$lambda$6(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$os67hPB_Mfevo_yUr58Ottjc3qk(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips$lambda$3(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$pENJK4wtX7TPYFOil_vaRVtyOgw(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->showAlternateCharPicker$lambda$2$0$1(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pNwgp1ZWKk36MEIwEzri4Vu1wfg(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->setupKeyboardRecyclerView$lambda$1(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tNNsZoeClddJT1VHeVlGdImAbe0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->setupSearchInput$lambda$2(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ulMDs_Wbc5_K8_xKRgYKkKJ92_s(Lcom/google/android/material/chip/Chip;IILandroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips$lambda$2(Lcom/google/android/material/chip/Chip;IILandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$x3JmGxQ-ekhwkEZxdMqfjRkY1oA(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->applyInitialFocus$lambda$0(Lcom/gunes/tv/VodSearchFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xRSp5CWAWbseo86pHPiNw-F-FEE(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->setupHardwareKeyListener$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ySDZrdYnii5J6pY7nu657eMFSac(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->setupResultsRecyclerView$lambda$1(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yq4kr8VYL5W36GzYNthUptQzJSU(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/MainActivity;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment;->mainActivity_delegate$lambda$0(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zFnbbfxT9DXdxB7DEVuk9PpGRuY(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->setupBackButton$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zzLIfLyEU6zbnMWVutclLI-3RqU(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodSearchFragment$KeyModel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->setupKeyboardRecyclerView$lambda$0(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodSearchFragment$KeyModel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/VodSearchFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/VodSearchFragment;->Companion:Lcom/gunes/tv/VodSearchFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VodSearchFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, -0x1

    .line 62
    iput v0, p0, Lcom/gunes/tv/VodSearchFragment;->sourceId:I

    .line 63
    new-instance v0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->mainActivity$delegate:Lkotlin/Lazy;

    .line 64
    new-instance v0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->vodDao$delegate:Lkotlin/Lazy;

    .line 66
    new-instance v0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->historyManager$delegate:Lkotlin/Lazy;

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    .line 75
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->sourceNamesMap:Ljava/util/Map;

    .line 91
    sget-object v0, Lcom/gunes/tv/VodSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardMode:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    .line 95
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 94
    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/VodSearchFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string/jumbo v1, "registerForActivityResult(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->voicePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$focusFirstKeyboardKey(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method public static final synthetic access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getCurrentQuery$p(Lcom/gunes/tv/VodSearchFragment;)Ljava/lang/StringBuilder;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public static final synthetic access$getKeyboardKeys$p(Lcom/gunes/tv/VodSearchFragment;)Ljava/util/ArrayList;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static final synthetic access$getMainActivity(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/MainActivity;
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSearchAdapter$p(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodGridAdapter;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    return-object p0
.end method

.method public static final synthetic access$getSourceId$p(Lcom/gunes/tv/VodSearchFragment;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/gunes/tv/VodSearchFragment;->sourceId:I

    return p0
.end method

.method public static final synthetic access$getVodDao(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$isVoiceListening$p(Lcom/gunes/tv/VodSearchFragment;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/gunes/tv/VodSearchFragment;->isVoiceListening:Z

    return p0
.end method

.method public static final synthetic access$performSearch(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Z)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method public static final synthetic access$setSourceNamesMap$p(Lcom/gunes/tv/VodSearchFragment;Ljava/util/Map;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->sourceNamesMap:Ljava/util/Map;

    return-void
.end method

.method private final addKeyboardActionKeys(Ljava/lang/String;)V
    .locals 9

    .line 679
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v3, Lcom/gunes/tv/VodSearchFragment$KeyType;->MODE_SWITCH:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x3

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 680
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->CLEAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v6, 0xc

    const/4 v7, 0x0

    const-string v1, ""

    const/4 v3, 0x0

    const/4 v5, 0x3

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 681
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const-string v1, ""

    const/16 v5, 0x8

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 682
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_mic:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v6, 0x8

    const-string v1, ""

    const/4 v5, 0x2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 683
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->BACKSPACE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_backspace:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v1, ""

    const/4 v5, 0x4

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final addToWatchlist(Lcom/gunes/tv/VodListSummary;)V
    .locals 7

    .line 1100
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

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

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/VodSearchFragment$addToWatchlist$1;-><init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final applyInitialFocus()V
    .locals 3

    .line 143
    sget-object v0, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 145
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 152
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method private static final applyInitialFocus$lambda$0(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    if-nez v0, :cond_0

    goto :goto_1

    .line 147
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 148
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 149
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    check-cast p0, Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_2
    :goto_1
    return-void
.end method

.method private final applyKeyboardTypeMode(Z)V
    .locals 4

    .line 391
    sget-object v0, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result v0

    .line 392
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 395
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 396
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v2, Lcom/gunes/tv/R$drawable;->ic_keyboard_app:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 397
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v2, Lcom/gunes/tv/R$string;->keyboard_switch_to_app_desc:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/VodSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 399
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    .line 400
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 401
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 402
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setCursorVisible(Z)V

    if-nez p1, :cond_3

    .line 405
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/VodSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 412
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 413
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v3, Lcom/gunes/tv/R$drawable;->ic_keyboard:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 414
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v3, Lcom/gunes/tv/R$string;->keyboard_switch_to_system_desc:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/VodSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 416
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    if-eqz v1, :cond_2

    .line 417
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_2
    if-nez p1, :cond_3

    .line 420
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    :cond_3
    return-void
.end method

.method private static final applyKeyboardTypeMode$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    if-nez v0, :cond_0

    goto :goto_0

    .line 407
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    if-eqz p1, :cond_1

    .line 408
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    check-cast p0, Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private final calculateBestSpanCount(Landroid/content/Context;I)I
    .locals 2

    .line 792
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 793
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, p1

    .line 795
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const p1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, p1

    :cond_0
    int-to-float p1, p2

    div-float/2addr v0, p1

    float-to-int p1, v0

    if-ge p1, v1, :cond_1

    return v1

    :cond_1
    return p1
.end method

.method private final focusFirstKeyboardKey()V
    .locals 2

    .line 157
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final focusFirstKeyboardKey$lambda$0(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    if-nez v0, :cond_0

    return-void

    .line 159
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 160
    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 161
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    return-void

    .line 163
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    check-cast v1, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->historyManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/SearchHistoryManager;

    return-object v0
.end method

.method private final getMainActivity()Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->mainActivity$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    return-object v0
.end method

.method private final getVodDao()Lcom/gunes/tv/VodDao;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->vodDao$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VodDao;

    return-object v0
.end method

.method private final handleHardwareKey(ILandroid/view/KeyEvent;)Z
    .locals 8

    const/16 v0, 0x43

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    .line 440
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 441
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    sub-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 442
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    :cond_0
    return v1

    :cond_1
    const/16 v0, 0x3e

    if-ne p1, v0, :cond_2

    .line 447
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    return v1

    :cond_2
    const/16 v0, 0x13

    .line 452
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v0, 0x14

    .line 453
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v0, 0x15

    .line 454
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v0, 0x16

    .line 455
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0x17

    .line 456
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v0, 0x42

    .line 457
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Integer;

    move-result-object v0

    .line 451
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    return v0

    .line 462
    :cond_3
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result p1

    if-lez p1, :cond_4

    .line 463
    invoke-static {p1}, Ljava/lang/Character;->isISOControl(I)Z

    move-result p2

    if-nez p2, :cond_4

    .line 464
    iget-object p2, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    return v1

    :cond_4
    return v0
.end method

.method private final handleKeyClick(Lcom/gunes/tv/VodSearchFragment$KeyModel;)V
    .locals 2

    .line 824
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/VodSearchFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/VodSearchFragment$KeyType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :pswitch_0
    return-void

    .line 846
    :pswitch_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->startVoiceSearch()V

    return-void

    .line 845
    :pswitch_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->switchKeyboardMode()V

    return-void

    .line 842
    :pswitch_3
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p1}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 843
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    return-void

    .line 834
    :pswitch_4
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 835
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 836
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    return-void

    .line 838
    :cond_0
    const-string p1, ""

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void

    .line 830
    :pswitch_5
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 831
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    return-void

    .line 826
    :pswitch_6
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 827
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final handleKeyLongClick(Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)V
    .locals 3

    .line 1127
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/VodSearchFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/VodSearchFragment$KeyType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 1129
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_1

    .line 1130
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p1}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 1131
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    .line 1132
    const-string p1, ""

    invoke-direct {p0, p1, v1}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    .line 1133
    invoke-virtual {p2, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1134
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->keyboard_clear:I

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void

    .line 1138
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_0
    return-void

    .line 1139
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v2, :cond_4

    .line 1140
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1141
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1142
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    .line 1143
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/VodSearchFragment;->showKeyPreviewBubble(Landroid/view/View;Ljava/lang/String;)V

    .line 1144
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->pulseSearchQueryView()V

    return-void

    .line 1146
    :cond_4
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->showAlternateCharPicker(Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)V

    return-void
.end method

.method private final handleVodLongClick(Lcom/gunes/tv/VodListSummary;)V
    .locals 3

    .line 1090
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1091
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1092
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1093
    sget v1, Lcom/gunes/tv/R$string;->dialog_watchlist_add_action_pin:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1094
    sget v1, Lcom/gunes/tv/R$string;->common_add:I

    new-instance v2, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1095
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1096
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static final handleVodLongClick$lambda$0(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1094
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->addToWatchlist(Lcom/gunes/tv/VodListSummary;)V

    return-void
.end method

.method private static final historyManager_delegate$lambda$0(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/SearchHistoryManager;
    .locals 2

    .line 66
    new-instance v0, Lcom/gunes/tv/SearchHistoryManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v1, "vod_history"

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/SearchHistoryManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0
.end method

.method private final launchVoiceSearch()V
    .locals 7

    .line 875
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 876
    :cond_0
    sget-object v0, Lcom/gunes/tv/VoiceSearchIntentFactory;->INSTANCE:Lcom/gunes/tv/VoiceSearchIntentFactory;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VoiceSearchIntentFactory;->voiceLanguageTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Starting voice search with language="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "VodSearchFragment"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->destroy()V

    .line 879
    :cond_1
    new-instance v0, Lcom/gunes/tv/VoiceSearchRecognizer;

    .line 881
    sget v2, Lcom/gunes/tv/R$string;->voice_search_prompt:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/VodSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 894
    new-instance v4, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda29;

    invoke-direct {v4, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda29;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    new-instance v5, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda30;

    invoke-direct {v5, v1}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda30;-><init>(Landroid/content/Context;)V

    new-instance v6, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda31;

    invoke-direct {v6, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    .line 879
    const-string v3, "VodSearchFragment"

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/VoiceSearchRecognizer;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 894
    invoke-virtual {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->start()V

    .line 879
    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    return-void
.end method

.method private static final launchVoiceSearch$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Z)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 884
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    if-eqz v0, :cond_0

    .line 885
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->replaceQuery(Ljava/lang/String;Z)V

    .line 887
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final launchVoiceSearch$lambda$1(Landroid/content/Context;)Lkotlin/Unit;
    .locals 2

    .line 889
    sget v0, Lcom/gunes/tv/R$string;->toast_voice_search_unavailable:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 890
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final launchVoiceSearch$lambda$2(Lcom/gunes/tv/VodSearchFragment;Z)Lkotlin/Unit;
    .locals 0

    .line 892
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->setVoiceListening(Z)V

    .line 893
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final loadSourceNames()V
    .locals 7

    .line 205
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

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

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$loadSourceNames$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/gunes/tv/VodSearchFragment$loadSourceNames$1;-><init>(Lcom/gunes/tv/VodSearchFragment;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final mainActivity_delegate$lambda$0(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private final performSearch(Ljava/lang/String;Z)V
    .locals 8

    .line 919
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->searchJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 921
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 922
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gunes/tv/SearchHistoryManager;->saveSearch(Ljava/lang/String;)V

    .line 923
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips()V

    .line 926
    :cond_1
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 927
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_4

    .line 928
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez p1, :cond_2

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, p1

    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/gunes/tv/VodGridAdapter;->submitList(Ljava/util/List;)V

    .line 929
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvNoResults:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 930
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutOnlineSearchStatus:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_3

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_3
    return-void

    .line 934
    :cond_4
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1;

    invoke-direct {v0, p2, p1, p0, v1}, Lcom/gunes/tv/VodSearchFragment$performSearch$1;-><init>(ZLjava/lang/String;Lcom/gunes/tv/VodSearchFragment;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->searchJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final pulseSearchQueryView()V
    .locals 3

    .line 1154
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f8a3d71    # 1.08f

    .line 1155
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1156
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x78

    .line 1157
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1158
    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1165
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final pulseSearchQueryView$lambda$0(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 2

    .line 1159
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1160
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1161
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x78

    .line 1162
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1163
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private final refreshKeyboardKeys()V
    .locals 13

    .line 633
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 634
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardMode:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    sget-object v1, Lcom/gunes/tv/VodSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    .line 636
    const-string v0, "QWERTYUIOP"

    check-cast v0, Ljava/lang/CharSequence;

    move v1, v2

    .line 1513
    :goto_0
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v4, 0x49

    if-eq v3, v4, :cond_2

    const/16 v4, 0x4f

    if-eq v3, v4, :cond_1

    const/16 v4, 0x55

    if-eq v3, v4, :cond_0

    .line 641
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_1

    .line 638
    :cond_0
    const-string/jumbo v4, "\u00dc"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_1

    .line 640
    :cond_1
    const-string/jumbo v4, "\u00d6"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_1

    .line 639
    :cond_2
    const-string/jumbo v4, "\u0130"

    const-string/jumbo v5, "\u0131"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :goto_1
    move-object v9, v4

    .line 643
    iget-object v4, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v5, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/gunes/tv/VodSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x2

    invoke-direct/range {v5 .. v12}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 646
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v3, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v5, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v9, 0xc

    const/4 v10, 0x0

    const-string v4, ""

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 647
    const-string v0, "ASDFGHJKL"

    check-cast v0, Ljava/lang/CharSequence;

    move v1, v2

    .line 1515
    :goto_2
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v1, v3, :cond_6

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v4, 0x47

    if-eq v3, v4, :cond_5

    const/16 v4, 0x53

    if-eq v3, v4, :cond_4

    .line 651
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_3

    .line 650
    :cond_4
    const-string/jumbo v4, "\u015e"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_3

    .line 649
    :cond_5
    const-string/jumbo v4, "\u011e"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :goto_3
    move-object v9, v4

    .line 653
    iget-object v4, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v5, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/gunes/tv/VodSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x2

    invoke-direct/range {v5 .. v12}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 655
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v3, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v5, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v9, 0xc

    const/4 v10, 0x0

    const-string v4, ""

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 657
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v3, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v5, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const-string v4, ""

    const/4 v8, 0x3

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 658
    const-string v0, "ZXCVBNM"

    check-cast v0, Ljava/lang/CharSequence;

    .line 1517
    :goto_4
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v2, v1, :cond_8

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v3, 0x43

    if-ne v1, v3, :cond_7

    .line 660
    const-string/jumbo v3, "\u00c7"

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    goto :goto_5

    .line 661
    :cond_7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_5
    move-object v8, v3

    .line 663
    iget-object v3, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v4, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gunes/tv/VodSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x2

    invoke-direct/range {v4 .. v11}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 665
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v3, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v7, 0xc

    const/4 v8, 0x0

    const-string v2, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x3

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 667
    const-string v0, "123"

    invoke-direct {p0, v0}, Lcom/gunes/tv/VodSearchFragment;->addKeyboardActionKeys(Ljava/lang/String;)V

    return-void

    .line 669
    :cond_9
    const-string v0, "1234567890"

    check-cast v0, Ljava/lang/CharSequence;

    .line 1519
    :goto_6
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v2, v1, :cond_a

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 669
    iget-object v3, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v4, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gunes/tv/VodSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v10, 0xc

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x2

    invoke-direct/range {v4 .. v11}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 670
    :cond_a
    const-string v11, "/"

    const-string v12, "?"

    const-string v3, "@"

    const-string v4, "#"

    const-string v5, "&"

    const-string v6, "*"

    const-string v7, "("

    const-string v8, ")"

    const-string v9, "-"

    const-string v10, "+"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1521
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 671
    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v2, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v4, Lcom/gunes/tv/VodSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 672
    :cond_b
    const-string v11, "\'"

    const-string v12, "\""

    const-string v3, "."

    const-string v4, ","

    const-string v5, ":"

    const-string v6, ";"

    const-string v7, "!"

    const-string v8, "_"

    const-string v9, "$"

    const-string v10, "%"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1523
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 673
    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v2, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    sget-object v4, Lcom/gunes/tv/VodSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/VodSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 674
    :cond_c
    const-string v0, "ABC"

    invoke-direct {p0, v0}, Lcom/gunes/tv/VodSearchFragment;->addKeyboardActionKeys(Ljava/lang/String;)V

    return-void
.end method

.method private final replaceQuery(Ljava/lang/String;Z)V
    .locals 2

    .line 852
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {v0}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 853
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 854
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 855
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 856
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 858
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    const/16 p1, 0x8

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 859
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private final setVoiceListening(Z)V
    .locals 3

    .line 898
    iget-boolean v0, p0, Lcom/gunes/tv/VodSearchFragment;->isVoiceListening:Z

    if-ne v0, p1, :cond_0

    goto :goto_2

    .line 899
    :cond_0
    iput-boolean p1, p0, Lcom/gunes/tv/VodSearchFragment;->isVoiceListening:Z

    .line 900
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardAdapter:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    if-eqz p1, :cond_4

    .line 901
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast p1, Ljava/util/List;

    .line 1534
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1535
    check-cast v1, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    .line 901
    invoke-virtual {v1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v1

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-ne v1, v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    :goto_1
    if-ltz v0, :cond_4

    .line 903
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardAdapter:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    if-nez p1, :cond_3

    const-string p1, "keyboardAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_3
    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->notifyItemChanged(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method private final setupBackButton()V
    .locals 2

    .line 589
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnBack:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda32;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 593
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnBack:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 611
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnBack:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda35;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupBackButton$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V
    .locals 0

    .line 590
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private static final setupBackButton$lambda$1(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 4

    .line 594
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v0

    .line 595
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    .line 596
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Lcom/gunes/tv/AppColors;->accentContrast(Landroid/content/Context;)I

    move-result p0

    .line 598
    const-string v2, "null cannot be cast to non-null type android.widget.ImageButton"

    if-eqz p2, :cond_0

    .line 599
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 600
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageButton;

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    const p0, 0x3f8ccccd    # 1.1f

    .line 601
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setScaleX(F)V

    .line 602
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setScaleY(F)V

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 604
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 605
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageButton;

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 606
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setScaleX(F)V

    .line 607
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setScaleY(F)V

    return-void
.end method

.method private static final setupBackButton$lambda$2(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 612
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_7

    const/16 p1, 0x14

    const/4 v0, 0x1

    if-eq p2, p1, :cond_1

    const/16 p1, 0x16

    if-eq p2, p1, :cond_0

    goto/16 :goto_1

    .line 614
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return v0

    .line 617
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    .line 618
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_0

    .line 619
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p1}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_3

    .line 620
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0, p3}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 621
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez p1, :cond_4

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/VodGridAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_6

    .line 622
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 623
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_6
    :goto_0
    return v0

    :cond_7
    :goto_1
    return p3
.end method

.method private final setupHardwareKeyListener()V
    .locals 3

    .line 426
    new-instance v0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    .line 433
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 434
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 435
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupHardwareKeyListener$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 427
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    .line 428
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p2, p3}, Lcom/gunes/tv/VodSearchFragment;->handleHardwareKey(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private final setupHistoryChips()V
    .locals 10

    .line 472
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/SearchHistoryManager;->getHistory()Ljava/util/List;

    move-result-object v0

    .line 473
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$id;->chip_group_history:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/chip/ChipGroup;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 474
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v2

    sget v3, Lcom/gunes/tv/R$id;->tv_history_label:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 476
    invoke-virtual {v1}, Lcom/google/android/material/chip/ChipGroup;->removeAllViews()V

    .line 478
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v0, 0x8

    .line 479
    invoke-virtual {v1, v0}, Lcom/google/android/material/chip/ChipGroup;->setVisibility(I)V

    if-eqz v2, :cond_3

    .line 480
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_1
    const/4 v3, 0x0

    .line 484
    invoke-virtual {v1, v3}, Lcom/google/android/material/chip/ChipGroup;->setVisibility(I)V

    if-eqz v2, :cond_2

    .line 485
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 487
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-string/jumbo v4, "requireContext(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 488
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v2}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v4

    .line 489
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v5, v2}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v5

    .line 491
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 492
    new-instance v7, Lcom/google/android/material/chip/Chip;

    invoke-direct {v7, v2}, Lcom/google/android/material/chip/Chip;-><init>(Landroid/content/Context;)V

    .line 493
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setText(Ljava/lang/CharSequence;)V

    .line 494
    invoke-virtual {v7, v3}, Lcom/google/android/material/chip/Chip;->setCheckable(Z)V

    const/4 v8, 0x1

    .line 495
    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setClickable(Z)V

    .line 496
    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setFocusable(Z)V

    .line 498
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V

    .line 499
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v8, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setTextColor(I)V

    .line 500
    invoke-virtual {v7, v3}, Lcom/google/android/material/chip/Chip;->setEnsureMinTouchTargetSize(Z)V

    .line 503
    new-instance v8, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda41;

    invoke-direct {v8, p0, v6}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda41;-><init>(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 513
    move-object v8, v7

    check-cast v8, Landroid/view/View;

    new-instance v9, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda1;

    invoke-direct {v9, p0, v6}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;)V

    invoke-static {v8, v9}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    const/4 v6, 0x3

    const/4 v9, 0x0

    .line 517
    invoke-static {v8, v9, v9, v6, v9}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->enableRemoteLongClickFallback$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    .line 521
    new-instance v6, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda2;

    invoke-direct {v6, v7, v4, v5}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/material/chip/Chip;II)V

    invoke-virtual {v7, v6}, Lcom/google/android/material/chip/Chip;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 531
    new-instance v6, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v7, v6}, Lcom/google/android/material/chip/Chip;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 558
    invoke-virtual {v1, v8}, Lcom/google/android/material/chip/ChipGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private static final setupHistoryChips$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 504
    iget-object p2, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p2}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 505
    iget-object p2, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 507
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 508
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 p2, 0x1

    .line 509
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final setupHistoryChips$lambda$1(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 514
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->showHistoryOptionsDialog(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final setupHistoryChips$lambda$2(Lcom/google/android/material/chip/Chip;IILandroid/view/View;Z)V
    .locals 2

    const-wide/16 v0, 0x96

    if-eqz p4, :cond_0

    .line 523
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V

    .line 524
    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f8ccccd    # 1.1f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 526
    :cond_0
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V

    .line 527
    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final setupHistoryChips$lambda$3(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 532
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    return p3

    :cond_0
    const/16 p1, 0x13

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p2, p1, :cond_5

    const/16 p1, 0x14

    if-eq p2, p1, :cond_1

    return p3

    .line 546
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez p1, :cond_2

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/VodGridAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_4

    .line 547
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 548
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :goto_1
    return v1

    :cond_4
    return p3

    .line 535
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_c

    .line 536
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast p1, Ljava/util/List;

    .line 1544
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 1545
    check-cast p2, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    .line 536
    invoke-virtual {p2}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object p2

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-ne p2, v2, :cond_6

    goto :goto_3

    :cond_6
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_7
    const/4 p3, -0x1

    :goto_3
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-ltz p2, :cond_8

    goto :goto_4

    :cond_8
    move-object p1, v0

    :goto_4
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_5

    .line 537
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v1

    .line 538
    :goto_5
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p2

    if-eqz p2, :cond_a

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    :cond_a
    if-eqz v0, :cond_b

    .line 539
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    goto :goto_6

    :cond_b
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_6

    .line 541
    :cond_c
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    :goto_6
    return v1
.end method

.method private final setupKeyboardRecyclerView()V
    .locals 4

    .line 705
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->refreshKeyboardKeys()V

    .line 706
    new-instance v0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    .line 707
    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast v1, Ljava/util/List;

    .line 706
    new-instance v2, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    new-instance v3, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;-><init>(Lcom/gunes/tv/VodSearchFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardAdapter:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    .line 712
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 714
    new-instance v1, Lcom/gunes/tv/VodSearchFragment$setupKeyboardRecyclerView$3;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$setupKeyboardRecyclerView$3;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    check-cast v1, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V

    .line 720
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 721
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 722
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardAdapter:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    if-nez v0, :cond_0

    const-string v0, "keyboardAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v0, 0x1

    .line 723
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    const/4 v0, 0x0

    const/16 v2, 0x8

    .line 724
    invoke-virtual {v1, v0, v2, v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setPadding(IIII)V

    return-void
.end method

.method private static final setupKeyboardRecyclerView$lambda$0(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodSearchFragment$KeyModel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "keyModel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 708
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->handleKeyClick(Lcom/gunes/tv/VodSearchFragment$KeyModel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupKeyboardRecyclerView$lambda$1(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)Lkotlin/Unit;
    .locals 1

    const-string v0, "keyModel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "anchorView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 709
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment;->handleKeyLongClick(Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupResultsRecyclerView()V
    .locals 5

    .line 729
    new-instance v0, Lcom/gunes/tv/VodGridAdapter;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    new-instance v2, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/VodGridAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    .line 746
    iget v1, p0, Lcom/gunes/tv/VodSearchFragment;->sourceId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 747
    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->sourceNamesMap:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodGridAdapter;->setSourceNameMap(Ljava/util/Map;)V

    .line 750
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x8c

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodSearchFragment;->calculateBestSpanCount(Landroid/content/Context;I)I

    move-result v0

    .line 752
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 753
    new-instance v2, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 754
    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v2, :cond_1

    const-string/jumbo v2, "searchAdapter"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v2, 0x1

    .line 755
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 757
    :goto_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v3

    if-lez v3, :cond_2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_0

    .line 758
    :cond_2
    new-instance v3, Lcom/gunes/tv/VodSearchFragment$GridSpacingItemDecoration;

    const/4 v4, 0x2

    invoke-direct {v3, v0, v4, v2}, Lcom/gunes/tv/VodSearchFragment$GridSpacingItemDecoration;-><init>(IIZ)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 759
    new-instance v2, Lcom/gunes/tv/VodSearchFragment$setupResultsRecyclerView$3$1;

    invoke-direct {v2, v1, v0, p0}, Lcom/gunes/tv/VodSearchFragment$setupResultsRecyclerView$3$1;-><init>(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/VodSearchFragment;)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V

    return-void
.end method

.method private static final setupResultsRecyclerView$lambda$0(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 3

    const-string/jumbo v0, "vodItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 731
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 733
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    .line 734
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/gunes/tv/SearchHistoryManager;->saveSearch(Ljava/lang/String;)V

    .line 735
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips()V

    .line 738
    :cond_0
    sget-object v0, Lcom/gunes/tv/VodDetailFragment;->Companion:Lcom/gunes/tv/VodDetailFragment$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getSourceId()I

    move-result v1

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/VodDetailFragment$Companion;->newInstance(ILjava/lang/String;)Lcom/gunes/tv/VodDetailFragment;

    move-result-object p1

    .line 739
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 740
    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const/4 p1, 0x0

    .line 741
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 742
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 743
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupResultsRecyclerView$lambda$1(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 744
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodSearchFragment;->handleVodLongClick(Lcom/gunes/tv/VodListSummary;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupSearchInput()V
    .locals 2

    .line 219
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    const-string/jumbo v1, "tvSearchQuery"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    .line 1509
    new-instance v1, Lcom/gunes/tv/VodSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    .line 1510
    check-cast v1, Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 229
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 249
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda33;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 264
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 291
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda37;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 303
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 314
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda39;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupSearchInput$lambda$1(Lcom/gunes/tv/VodSearchFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 p1, 0x3

    const/4 v0, 0x0

    if-eq p2, p1, :cond_1

    const/4 p1, 0x6

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 232
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    .line 234
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "toString(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 235
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/4 p3, 0x1

    if-lez p2, :cond_2

    .line 236
    invoke-direct {p0, p1, p3}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    .line 238
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x0

    if-eqz p2, :cond_3

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    goto :goto_1

    :cond_3
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_4

    .line 239
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 240
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez p1, :cond_5

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v1, p1

    :goto_2
    invoke-virtual {v1}, Lcom/gunes/tv/VodGridAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_7

    .line 241
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_3

    .line 242
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_7
    :goto_3
    return p3
.end method

.method private static final setupSearchInput$lambda$2(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 4

    .line 250
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p1

    const-wide/16 v2, 0x96

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 252
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 253
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const p2, 0x3f828f5c    # 1.02f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 254
    sget-object p1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 255
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p2, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    :cond_0
    if-eqz v0, :cond_1

    .line 256
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    check-cast p0, Landroid/view/View;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    return-void

    .line 259
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 260
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final setupSearchInput$lambda$3(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 265
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_8

    const/16 p1, 0x15

    const/4 v0, 0x1

    if-ne p2, p1, :cond_0

    .line 266
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    if-nez p1, :cond_0

    .line 267
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnBack:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    return v0

    :cond_0
    const/16 p1, 0x16

    if-ne p2, p1, :cond_2

    .line 269
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    if-ne v1, p1, :cond_2

    .line 270
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p1}, Landroid/widget/ImageButton;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 271
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    goto :goto_0

    .line 273
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    :goto_0
    return v0

    :cond_2
    const/16 p1, 0x14

    if-ne p2, p1, :cond_8

    .line 277
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    .line 278
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_1

    .line 279
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p1}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_4

    .line 280
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0, p3}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 281
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez p1, :cond_5

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/VodGridAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_7

    .line 282
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 283
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_7
    :goto_1
    return v0

    :cond_8
    return p3
.end method

.method private static final setupSearchInput$lambda$4(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V
    .locals 2

    .line 292
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p1}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 293
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    const-string v0, ""

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 294
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 p1, 0x0

    .line 295
    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    .line 296
    sget-object p1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 297
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 299
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method private static final setupSearchInput$lambda$5(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 2

    .line 304
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p0

    const-wide/16 v0, 0x96

    if-eqz p2, :cond_0

    .line 306
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 307
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f8ccccd    # 1.1f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 309
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 310
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final setupSearchInput$lambda$6(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 315
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_4

    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    goto :goto_1

    .line 320
    :pswitch_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    return p1

    .line 317
    :pswitch_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return p1

    .line 323
    :pswitch_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_0

    .line 324
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_0

    .line 325
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez p2, :cond_1

    const-string/jumbo p2, "searchAdapter"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p2, 0x0

    :cond_1
    invoke-virtual {p2}, Lcom/gunes/tv/VodGridAdapter;->getItemCount()I

    move-result p2

    if-lez p2, :cond_3

    .line 326
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 327
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_3
    :goto_0
    return p1

    :cond_4
    :goto_1
    return p3

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final setupToggleKeyboardButton()V
    .locals 2

    .line 337
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 365
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupToggleKeyboardButton$lambda$0(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;)V
    .locals 4

    .line 338
    sget-object p1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/gunes/tv/SearchKeyboardPreference;->getKeyboardType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 339
    const-string/jumbo v0, "system"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 340
    const-string p1, "app"

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 344
    :goto_0
    sget-object v2, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3, p1}, Lcom/gunes/tv/SearchKeyboardPreference;->setKeyboardType(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 345
    invoke-direct {p0, v1}, Lcom/gunes/tv/VodSearchFragment;->applyKeyboardTypeMode(Z)V

    .line 346
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 347
    sget p1, Lcom/gunes/tv/R$string;->keyboard_switched_to_system:I

    goto :goto_1

    .line 349
    :cond_1
    sget p1, Lcom/gunes/tv/R$string;->keyboard_switched_to_app:I

    .line 351
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupToggleKeyboardButton$lambda$1(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 2

    .line 355
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p0

    const-wide/16 v0, 0x96

    if-eqz p2, :cond_0

    .line 357
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 358
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f8ccccd    # 1.1f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 360
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 361
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final setupToggleKeyboardButton$lambda$2(Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 366
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_8

    const/16 p1, 0x14

    const/4 v0, 0x1

    if-eq p2, p1, :cond_2

    const/16 p1, 0x15

    if-eq p2, p1, :cond_0

    goto/16 :goto_2

    .line 368
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p1}, Landroid/widget/ImageButton;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 369
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    goto :goto_0

    .line 371
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    :goto_0
    return v0

    .line 375
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    .line 376
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_1

    .line 377
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p1}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_4

    .line 378
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0, p3}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 379
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->searchAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez p1, :cond_5

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/VodGridAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_7

    .line 380
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 381
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_7
    :goto_1
    return v0

    :cond_8
    :goto_2
    return p3
.end method

.method private final setupUI()V
    .locals 3

    .line 187
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupKeyboardRecyclerView()V

    .line 188
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupResultsRecyclerView()V

    .line 189
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupBackButton()V

    .line 190
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupSearchInput()V

    .line 191
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupToggleKeyboardButton()V

    .line 192
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips()V

    .line 193
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->loadSourceNames()V

    .line 194
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupHardwareKeyListener()V

    const/4 v0, 0x1

    .line 195
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodSearchFragment;->applyKeyboardTypeMode(Z)V

    .line 197
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 198
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 199
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 200
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v2}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    :cond_1
    return-void
.end method

.method private final showAlternateCharPicker(Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)V
    .locals 12

    .line 1265
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1266
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1267
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0xc

    const/16 v4, 0x8

    .line 1268
    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1269
    sget v3, Lcom/gunes/tv/R$drawable;->bg_search_modern:I

    invoke-static {v0, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 1270
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1273
    new-instance v5, Landroid/widget/PopupWindow;

    .line 1274
    move-object v6, v1

    check-cast v6, Landroid/view/View;

    const/4 v7, -0x2

    const/4 v8, 0x1

    .line 1273
    invoke-direct {v5, v6, v7, v7, v8}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 1279
    invoke-virtual {v5, v8}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1280
    invoke-virtual {v5, v3}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1283
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1541
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v3, v2

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v3, 0x1

    if-gez v3, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    check-cast v6, Ljava/lang/String;

    .line 1284
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1285
    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41900000    # 18.0f

    .line 1286
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setTextSize(F)V

    const/4 v10, -0x1

    .line 1287
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 1288
    sget v10, Lcom/gunes/tv/R$drawable;->bg_keyboard_key_selector:I

    invoke-static {v0, v10}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x2c

    int-to-float v10, v10

    .line 1289
    invoke-virtual {v9}, Landroid/widget/Button;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    iget v11, v11, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v10, v11

    float-to-int v10, v10

    .line 1290
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setMinWidth(I)V

    .line 1291
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setMinHeight(I)V

    .line 1292
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v3, :cond_2

    move v10, v4

    goto :goto_1

    :cond_2
    move v10, v2

    .line 1293
    :goto_1
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1292
    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1295
    invoke-virtual {v9, v8}, Landroid/widget/Button;->setFocusable(Z)V

    .line 1296
    invoke-virtual {v9, v8}, Landroid/widget/Button;->setClickable(Z)V

    .line 1297
    new-instance v10, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda26;

    invoke-direct {v10, p0, v6, v5}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1302
    new-instance v6, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda27;

    invoke-direct {v6}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda27;-><init>()V

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1307
    move-object v6, v9

    check-cast v6, Landroid/view/View;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v3, :cond_3

    .line 1309
    new-instance v3, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda28;

    invoke-direct {v3, v9}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda28;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v9, v3}, Landroid/widget/Button;->post(Ljava/lang/Runnable;)Z

    :cond_3
    move v3, v7

    goto :goto_0

    .line 1313
    :cond_4
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p1

    neg-int p1, p1

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {v5, p2, v2, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method private static final showAlternateCharPicker$lambda$2$0$1(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 0

    .line 1298
    iget-object p3, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1299
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->updateSearchDisplay()V

    .line 1300
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method private static final showAlternateCharPicker$lambda$2$0$2(Landroid/view/View;Z)V
    .locals 3

    const v0, 0x3f8ccccd    # 1.1f

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 1303
    :goto_0
    invoke-virtual {p0, v2}, Landroid/view/View;->setScaleX(F)V

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 1304
    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method private static final showAlternateCharPicker$lambda$2$1(Landroid/widget/Button;)V
    .locals 0

    .line 1309
    invoke-virtual {p0}, Landroid/widget/Button;->requestFocus()Z

    return-void
.end method

.method private final showHistoryOptionsDialog(Ljava/lang/String;)V
    .locals 3

    .line 565
    sget v0, Lcom/gunes/tv/R$string;->dialog_history_delete_one_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/VodSearchFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 566
    sget v1, Lcom/gunes/tv/R$string;->dialog_history_delete_all:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 569
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 570
    sget v2, Lcom/gunes/tv/R$string;->dialog_history_options_title:I

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 571
    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 583
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 584
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static final showHistoryOptionsDialog$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p3, :cond_1

    const/4 p1, 0x1

    if-eq p3, p1, :cond_0

    return-void

    .line 578
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/SearchHistoryManager;->clearHistory()V

    .line 579
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips()V

    return-void

    .line 574
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/gunes/tv/SearchHistoryManager;->removeSearch(Ljava/lang/String;)V

    .line 575
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupHistoryChips()V

    return-void
.end method

.method private final showKeyPreviewBubble(Landroid/view/View;Ljava/lang/String;)V
    .locals 8

    .line 1169
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1171
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1174
    :catch_0
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/16 v2, 0x38

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-int v2, v2

    .line 1178
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1179
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1180
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x1

    .line 1181
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1182
    sget-object v6, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v6, v0}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, v1

    float-to-int v6, v6

    .line 1183
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1185
    check-cast v4, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0x14

    int-to-float v4, v4

    mul-float/2addr v4, v1

    .line 1186
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 1189
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1190
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41c00000    # 24.0f

    .line 1191
    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1192
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1193
    sget-object p2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p2, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p2, 0x11

    .line 1194
    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1195
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast p2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1200
    check-cast v6, Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1202
    new-instance p2, Landroid/widget/PopupWindow;

    .line 1203
    move-object v0, v3

    check-cast v0, Landroid/view/View;

    const/4 v6, 0x0

    .line 1202
    invoke-direct {p2, v0, v2, v2, v6}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 1208
    invoke-virtual {p2, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1209
    invoke-virtual {p2, v4}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1211
    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    .line 1213
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v0, v2

    const/16 v4, 0xa

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v4, v4

    add-int/2addr v0, v4

    neg-int v0, v0

    .line 1214
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    sub-int/2addr v4, v2

    div-int/lit8 v4, v4, 0x2

    .line 1216
    invoke-virtual {p1, v6}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1217
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const v5, 0x3f9c28f6    # 1.22f

    .line 1218
    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1219
    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v5, 0x82

    .line 1220
    invoke-virtual {v2, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1221
    new-instance v5, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda4;

    invoke-direct {v5, p1}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda4;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1224
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1227
    :try_start_1
    invoke-virtual {p2, p1, v4, v0}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    const/high16 p1, 0x3f000000    # 0.5f

    .line 1229
    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 1230
    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    const/4 p1, 0x0

    .line 1231
    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    const/16 v0, 0x10

    int-to-float v0, v0

    mul-float/2addr v0, v1

    .line 1232
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 1234
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v2, 0x3f933333    # 1.15f

    .line 1235
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1236
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1237
    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1238
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v4, 0x8c

    .line 1239
    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1240
    new-instance v0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, v3, v1, p2}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda5;-><init>(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1260
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void
.end method

.method private static final showKeyPreviewBubble$lambda$3(Landroid/view/View;)V
    .locals 2

    .line 1222
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x82

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final showKeyPreviewBubble$lambda$4(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V
    .locals 3

    .line 1241
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1242
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1243
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x50

    .line 1244
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1245
    new-instance v1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda40;-><init>(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1258
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final showKeyPreviewBubble$lambda$4$0(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V
    .locals 2

    .line 1246
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v0, 0x0

    .line 1247
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/16 v0, -0xc

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 1248
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xdc

    .line 1249
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x15e

    .line 1250
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1251
    new-instance p1, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda15;

    invoke-direct {p1, p2}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda15;-><init>(Landroid/widget/PopupWindow;)V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1256
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final showKeyPreviewBubble$lambda$4$0$0(Landroid/widget/PopupWindow;)V
    .locals 0

    .line 1253
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private final startVoiceSearch()V
    .locals 2

    .line 863
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 864
    :cond_0
    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 867
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->voicePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void

    .line 871
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->launchVoiceSearch()V

    return-void
.end method

.method private final switchKeyboardMode()V
    .locals 4

    .line 687
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardMode:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    sget-object v1, Lcom/gunes/tv/VodSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    if-ne v0, v1, :cond_0

    .line 688
    sget-object v0, Lcom/gunes/tv/VodSearchFragment$KeyboardMode;->SYMBOLS:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    goto :goto_0

    .line 690
    :cond_0
    sget-object v0, Lcom/gunes/tv/VodSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    .line 687
    :goto_0
    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardMode:Lcom/gunes/tv/VodSearchFragment$KeyboardMode;

    .line 692
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->refreshKeyboardKeys()V

    .line 693
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardAdapter:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    if-nez v0, :cond_1

    const-string v0, "keyboardAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-virtual {v0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->notifyDataSetChanged()V

    .line 695
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast v0, Ljava/util/List;

    .line 1526
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1527
    check-cast v2, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    .line 695
    invoke-virtual {v2}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v2

    sget-object v3, Lcom/gunes/tv/VodSearchFragment$KeyType;->MODE_SWITCH:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, -0x1

    .line 696
    :goto_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v1}, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/VodSearchFragment;I)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final switchKeyboardMode$lambda$1(Lcom/gunes/tv/VodSearchFragment;I)V
    .locals 1

    .line 697
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 699
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    .line 700
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method private final updateSearchDisplay()V
    .locals 4

    .line 909
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 910
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 911
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 912
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 914
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_2

    move v2, v3

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 915
    invoke-direct {p0, v0, v3}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final vodDao_delegate$lambda$0(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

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

.method private static final voicePermissionLauncher$lambda$0(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/Boolean;)V
    .locals 1

    const-string v0, "granted"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 98
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->launchVoiceSearch()V

    return-void

    .line 100
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/gunes/tv/R$string;->toast_voice_search_permission_denied:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 128
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getView()Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    return-void

    .line 129
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 130
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$layout;->fragment_vod_search:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 131
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 132
    invoke-static {v0}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    .line 134
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupUI()V

    .line 135
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_2

    .line 137
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, v2}, Lcom/gunes/tv/VodSearchFragment;->performSearch(Ljava/lang/String;Z)V

    .line 139
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->applyInitialFocus()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 105
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 106
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 107
    const-string/jumbo v0, "source_id"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/VodSearchFragment;->sourceId:I

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 115
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    .line 116
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 3

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 178
    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    .line 179
    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/gunes/tv/VoiceSearchRecognizer;->destroy()V

    .line 180
    :cond_1
    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    .line 181
    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment;->searchJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 182
    :cond_2
    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    .line 183
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 121
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->setupUI()V

    .line 122
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment;->applyInitialFocus()V

    return-void
.end method
