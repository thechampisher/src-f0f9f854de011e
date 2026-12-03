.class public final Lcom/gunes/tv/ChannelSearchFragment;
.super Landroidx/fragment/app/Fragment;
.source "ChannelSearchFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ChannelSearchFragment$Companion;,
        Lcom/gunes/tv/ChannelSearchFragment$GridSpacingItemDecoration;,
        Lcom/gunes/tv/ChannelSearchFragment$KeyModel;,
        Lcom/gunes/tv/ChannelSearchFragment$KeyType;,
        Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;,
        Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;,
        Lcom/gunes/tv/ChannelSearchFragment$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelSearchFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment\n+ 2 TextView.kt\nandroidx/core/widget/TextViewKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1656:1\n48#2,19:1657\n84#2,3:1676\n1869#3,2:1679\n1869#3,2:1689\n1869#3,2:1691\n360#3,7:1693\n1563#3:1700\n1634#3,3:1701\n360#3,7:1704\n1563#3:1711\n1634#3,3:1712\n360#3,7:1715\n360#3,7:1723\n774#3:1730\n865#3,2:1731\n1878#3,3:1733\n360#3,7:1736\n1179#4,2:1681\n1179#4,2:1683\n1179#4,2:1685\n1179#4,2:1687\n1#5:1722\n*S KotlinDebug\n*F\n+ 1 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment\n*L\n232#1:1657,19\n232#1:1676,3\n504#1:1679,2\n713#1:1689,2\n715#1:1691,2\n737#1:1693,7\n822#1:1700\n822#1:1701,3\n836#1:1704,7\n845#1:1711\n845#1:1712,3\n916#1:1715,7\n1012#1:1723,7\n1121#1:1730\n1121#1:1731,2\n1440#1:1733,3\n539#1:1736,7\n678#1:1681,2\n689#1:1683,2\n700#1:1685,2\n711#1:1687,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00e0\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\"\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008 \u0008\u0007\u0018\u0000 \u0093\u00012\u00020\u0001:\u000c\u008e\u0001\u008f\u0001\u0090\u0001\u0091\u0001\u0092\u0001\u0093\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J$\u0010D\u001a\u00020E2\u0006\u0010F\u001a\u00020G2\u0008\u0010H\u001a\u0004\u0018\u00010I2\u0008\u0010J\u001a\u0004\u0018\u00010KH\u0016J\u001a\u0010L\u001a\u00020M2\u0006\u0010N\u001a\u00020E2\u0008\u0010J\u001a\u0004\u0018\u00010KH\u0016J\u0008\u0010O\u001a\u00020MH\u0016J\u0010\u0010P\u001a\u00020M2\u0006\u0010Q\u001a\u00020RH\u0016J\u0008\u0010S\u001a\u00020MH\u0002J\u0008\u0010T\u001a\u00020MH\u0002J\u0008\u0010U\u001a\u00020MH\u0002J\u0008\u0010V\u001a\u00020MH\u0002J\u0008\u0010W\u001a\u00020MH\u0002J\u0010\u0010X\u001a\u00020M2\u0006\u0010Y\u001a\u00020\u001cH\u0002J\u0008\u0010Z\u001a\u00020MH\u0002J\u0018\u0010[\u001a\u00020\u001c2\u0006\u0010\\\u001a\u00020]2\u0006\u0010^\u001a\u00020_H\u0002J\u0008\u0010`\u001a\u00020MH\u0002J\u0010\u0010a\u001a\u00020M2\u0006\u0010b\u001a\u00020\u0014H\u0002J\u0008\u0010c\u001a\u00020MH\u0002J\u0008\u0010d\u001a\u00020MH\u0002J\u0008\u0010e\u001a\u00020MH\u0002J\u0010\u0010f\u001a\u00020M2\u0006\u0010g\u001a\u00020\u0014H\u0002J\u0008\u0010h\u001a\u00020MH\u0002J\u0008\u0010i\u001a\u00020MH\u0002J\u0008\u0010j\u001a\u00020MH\u0002J\u000e\u0010k\u001a\u0008\u0012\u0004\u0012\u00020\u00140lH\u0002J\u0018\u0010m\u001a\u00020M2\u0006\u0010n\u001a\u00020!2\u0006\u0010o\u001a\u00020\u001cH\u0002J\u0010\u0010p\u001a\u00020M2\u0006\u0010n\u001a\u00020!H\u0002J\u0008\u0010q\u001a\u00020\u0014H\u0002J\u0018\u0010r\u001a\u00020]2\u0006\u0010s\u001a\u00020t2\u0006\u0010u\u001a\u00020]H\u0002J\u0010\u0010v\u001a\u00020M2\u0006\u0010n\u001a\u00020!H\u0002J\u0010\u0010w\u001a\u00020M2\u0006\u0010x\u001a\u00020?H\u0002J\u0018\u0010y\u001a\u00020M2\u0006\u0010z\u001a\u00020\u00142\u0006\u0010{\u001a\u00020\u001cH\u0002J\u0008\u0010|\u001a\u00020MH\u0002J\u0008\u0010}\u001a\u00020MH\u0002J\u0010\u0010~\u001a\u00020M2\u0006\u0010\u007f\u001a\u00020\u001cH\u0002J\t\u0010\u0080\u0001\u001a\u00020MH\u0002J\t\u0010\u0081\u0001\u001a\u00020MH\u0002J\u0016\u0010\u0082\u0001\u001a\u0008\u0012\u0004\u0012\u00020!0 H\u0082@\u00a2\u0006\u0003\u0010\u0083\u0001J\u0016\u0010\u0084\u0001\u001a\u0008\u0012\u0004\u0012\u00020!0 H\u0082@\u00a2\u0006\u0003\u0010\u0083\u0001J\u0019\u0010\u0085\u0001\u001a\u00020M2\u0006\u0010z\u001a\u00020\u00142\u0006\u0010{\u001a\u00020\u001cH\u0002J\u0011\u0010\u0086\u0001\u001a\u00020M2\u0006\u0010n\u001a\u00020!H\u0002J\u001a\u0010\u0087\u0001\u001a\u00020M2\u0006\u0010x\u001a\u00020?2\u0007\u0010\u0088\u0001\u001a\u00020EH\u0002J\t\u0010\u0089\u0001\u001a\u00020MH\u0002J\u001b\u0010\u008a\u0001\u001a\u00020M2\u0007\u0010\u0088\u0001\u001a\u00020E2\u0007\u0010\u008b\u0001\u001a\u00020\u0014H\u0002J\u001a\u0010\u008c\u0001\u001a\u00020M2\u0006\u0010x\u001a\u00020?2\u0007\u0010\u008d\u0001\u001a\u00020EH\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000R\u001d\u0010\r\u001a\u0004\u0018\u00010\u000e8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000f\u0010\u0010R\u001b\u0010\u0013\u001a\u00020\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\u0012\u001a\u0004\u0008\u0015\u0010\u0016R\u001d\u0010\u0018\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001a\u0010\u0012\u001a\u0004\u0008\u0019\u0010\u0016R\u001b\u0010\u001b\u001a\u00020\u001c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001e\u0010\u0012\u001a\u0004\u0008\u001b\u0010\u001dR\u0014\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020!0 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010#\u001a\u00020$8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\'\u0010\u0012\u001a\u0004\u0008%\u0010&R\u001b\u0010(\u001a\u00020)8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008,\u0010\u0012\u001a\u0004\u0008*\u0010+R\u000e\u0010-\u001a\u00020.X\u0082.\u00a2\u0006\u0002\n\u0000R\u0012\u0010/\u001a\u000600R\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000R\u0012\u00101\u001a\u000602j\u0002`3X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u000105X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u000107X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020:X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010=\u001a\u0012\u0012\u0004\u0012\u00020?0>j\u0008\u0012\u0004\u0012\u00020?`@X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010A\u001a\u0010\u0012\u000c\u0012\n C*\u0004\u0018\u00010\u00140\u00140BX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0094\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelSearchFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;",
        "keyPreviewPopup",
        "Landroid/widget/PopupWindow;",
        "contentWrapper",
        "Landroid/widget/FrameLayout;",
        "mainActivity",
        "Lcom/gunes/tv/MainActivity;",
        "getMainActivity",
        "()Lcom/gunes/tv/MainActivity;",
        "mainActivity$delegate",
        "Lkotlin/Lazy;",
        "contentType",
        "",
        "getContentType",
        "()Ljava/lang/String;",
        "contentType$delegate",
        "selectedCategory",
        "getSelectedCategory",
        "selectedCategory$delegate",
        "isGeneralSearch",
        "",
        "()Z",
        "isGeneralSearch$delegate",
        "allChannelsPool",
        "",
        "Lcom/gunes/tv/Channel;",
        "activeSearchCategoryFilter",
        "historyManager",
        "Lcom/gunes/tv/SearchHistoryManager;",
        "getHistoryManager",
        "()Lcom/gunes/tv/SearchHistoryManager;",
        "historyManager$delegate",
        "playerViewModel",
        "Lcom/gunes/tv/PlayerViewModel;",
        "getPlayerViewModel",
        "()Lcom/gunes/tv/PlayerViewModel;",
        "playerViewModel$delegate",
        "searchAdapter",
        "Lcom/gunes/tv/ChannelAdapter;",
        "keyboardAdapter",
        "Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;",
        "currentQuery",
        "Ljava/lang/StringBuilder;",
        "Lkotlin/text/StringBuilder;",
        "searchJob",
        "Lkotlinx/coroutines/Job;",
        "voiceRecognizer",
        "Lcom/gunes/tv/VoiceSearchRecognizer;",
        "isVoiceListening",
        "gson",
        "Lcom/google/gson/Gson;",
        "keyboardMode",
        "Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;",
        "keyboardKeys",
        "Ljava/util/ArrayList;",
        "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
        "Lkotlin/collections/ArrayList;",
        "voicePermissionLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "kotlin.jvm.PlatformType",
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
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "applyInitialFocus",
        "focusFirstKeyboardKey",
        "setupUI",
        "setupSearchInput",
        "setupToggleKeyboardButton",
        "applyKeyboardTypeMode",
        "initialSetup",
        "setupHardwareKeyListener",
        "handleHardwareKey",
        "keyCode",
        "",
        "event",
        "Landroid/view/KeyEvent;",
        "setupHistoryChips",
        "showHistoryOptionsDialog",
        "selectedQuery",
        "setupSearchCategoryChips",
        "setupBackButton",
        "refreshKeyboardKeys",
        "addKeyboardActionKeys",
        "modeLabel",
        "switchKeyboardMode",
        "setupKeyboardRecyclerView",
        "setupResultsRecyclerView",
        "loadFavoriteIds",
        "",
        "handleFavoriteToggle",
        "channel",
        "isFavorite",
        "handleChannelLongClick",
        "getFavoritesPreferenceKey",
        "calculateBestSpanCount",
        "context",
        "Landroid/content/Context;",
        "columnWidthDp",
        "handleChannelClick",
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
        "loadSearchPoolAsync",
        "loadGeneralSearchPool",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getEffectiveSearchPool",
        "performSearch",
        "saveToRecentlyWatched",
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

.field private static final ARG_CONTENT_TYPE:Ljava/lang/String; = "content_type"

.field private static final ARG_IS_GENERAL_SEARCH:Ljava/lang/String; = "is_general_search"

.field private static final ARG_SELECTED_CATEGORY:Ljava/lang/String; = "selected_category"

.field public static final Companion:Lcom/gunes/tv/ChannelSearchFragment$Companion;

.field private static final TAG:Ljava/lang/String; = "ChannelSearchFragment"


# instance fields
.field private _binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

.field private activeSearchCategoryFilter:Ljava/lang/String;

.field private allChannelsPool:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private final contentType$delegate:Lkotlin/Lazy;

.field private contentWrapper:Landroid/widget/FrameLayout;

.field private currentQuery:Ljava/lang/StringBuilder;

.field private final gson:Lcom/google/gson/Gson;

.field private final historyManager$delegate:Lkotlin/Lazy;

.field private final isGeneralSearch$delegate:Lkotlin/Lazy;

.field private isVoiceListening:Z

.field private keyPreviewPopup:Landroid/widget/PopupWindow;

.field private keyboardAdapter:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

.field private final keyboardKeys:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
            ">;"
        }
    .end annotation
.end field

.field private keyboardMode:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

.field private final mainActivity$delegate:Lkotlin/Lazy;

.field private final playerViewModel$delegate:Lkotlin/Lazy;

.field private searchAdapter:Lcom/gunes/tv/ChannelAdapter;

.field private searchJob:Lkotlinx/coroutines/Job;

.field private final selectedCategory$delegate:Lkotlin/Lazy;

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
.method public static synthetic $r8$lambda$-4PgjKiwGuxgPsdLVFJvWpTwxy8(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->selectedCategory_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$0vQ3MorXC1sXqL3Tak5e1NlJNBg(Lcom/gunes/tv/ChannelSearchFragment;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->isGeneralSearch_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$1SwYSkh3Na_LjjveJ9cpSFfxGh8(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupResultsRecyclerView$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1ZXOFlKTgKSTwYFkpe3vGgjBYdY(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/Boolean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->voicePermissionLauncher$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2UHqDu7G3knd8RLH3REcfbgSffk(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->pulseSearchQueryView$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2qcbbrKQ6Rm7RUPkbICUvU5cwiQ(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->showHistoryOptionsDialog$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2stBwYUKZnm1NW1BBadNFHBRcUE(Lcom/gunes/tv/ChannelSearchFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$4CrtVzR-vmQ6sONKOv-62CiCK4I(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips$lambda$0$0$1(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$7qqpsbkb8OaFf46YIQsoT6dbXb8(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips$lambda$0$0$3(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$94FwsNvHIqe2mgfbgm0xZf2PX68(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->setupBackButton$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Bx7Mj820LR2BxV81D_tN5YWCiK4(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupResultsRecyclerView$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CBpHKfuwmwUqV3sfgss_kwrmp6o(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput$lambda$4(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FiCFXF8T_4hm6yLqCRx8k7DWrMk(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput$lambda$5(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$GSW9NuEenC64wej2vYlMAWb7uTk(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupToggleKeyboardButton$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$HRY2h2s2Jc1-CmS_KhpjfBQovMk(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->applyKeyboardTypeMode$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$I1IaPRnikCYfIJdAcHUASRgmWDg(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips$lambda$0$0$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IvOxUBvhRxMrfpXae_KpUqu2UHU(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->showKeyPreviewBubble$lambda$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JLOeou5M53Amk1BLUzLcK37cGGQ(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$lambda$4(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JhMYdU46sOdVVp4sNLBayDT0JoQ(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Landroid/view/View;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupKeyboardRecyclerView$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$KHJSe-BspgUB4EIMSt2QSlyw1MA(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->applyInitialFocus$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Kp_Bq5B8-lnZ_OSWSAEdNu_IEeA(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->showKeyPreviewBubble$lambda$4$0(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MeQYNG6wToi0vMMogkCT_iUmWW4(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->setupHardwareKeyListener$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$R3m1DLRxHtwAIeKjGYs9CzbfuI0(Landroid/content/Context;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->launchVoiceSearch$lambda$1(Landroid/content/Context;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RZJdZEkdbpjFYI2Ij5xDuStVG38(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupKeyboardRecyclerView$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TwGHcJRuhOZB7pVozkxE2X9JdAs(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->playerViewModel_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$URr7KZraBvvdiIjgqKFnzHEPScA(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$lambda$7(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UxPpr700LFMFJi04CqC4uWRVe0I(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$lambda$5(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Uy_qw2TEH2TIIchKvvPyVHXYSeo(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->contentType_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WUA8QhUBhNJ9dKSELPgxx29A4Pc(Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->showAlternateCharPicker$lambda$2$0$2(Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xt3WH7ICaADfMAv-We_QB_ftzx0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$lambda$6(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bb2e8--rohxxUSrZINAJtZZEtdU(Lcom/google/android/material/chip/Chip;IILandroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips$lambda$0$0$2(Lcom/google/android/material/chip/Chip;IILandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$cAEAfIKQ0PAt6IlOPWOykH_B6Kk(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/SearchHistoryManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->historyManager_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/SearchHistoryManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$cPlsiRH4J2LPrCMgTlqPvKPOEGQ(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->saveToRecentlyWatched$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$cRo-YVX3NU6OudY1-ZPMEbutHG4(Landroid/widget/PopupWindow;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->showKeyPreviewBubble$lambda$4$0$0(Landroid/widget/PopupWindow;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cfDtFdX6Y2-jxmUrtg8xoVMhFRI(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupBackButton$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eKYflcvKCIztcdcnyxye-zDrB7w(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ey9e2SOoUEFrANUs4xxEE0SeIM4(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupResultsRecyclerView$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hFF9O5ux9H6-9xVET3J8L9-Otgo(Lcom/gunes/tv/ChannelSearchFragment;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->launchVoiceSearch$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lUFhMDyAeag9us-eY359Raun8kg(Landroid/widget/Button;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->showAlternateCharPicker$lambda$2$1(Landroid/widget/Button;)V

    return-void
.end method

.method public static synthetic $r8$lambda$m5j6_GrXc07wvFeZ8EMqBgWotZk(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->launchVoiceSearch$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mk_X4174T4V6GrvJsvHxzo5Fumw(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->setupBackButton$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$oawWzKd9JCS4tRfe6czPcCylJ8I(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p9NzZUfYRZDz8qWb-3D0-ylsNMQ(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->showAlternateCharPicker$lambda$2$0$1(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r2yAucTsuZ8OTFqwJCe9SoD6I3s(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput$lambda$3(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$tpm9NttGTWIUpLy_d5F2ZWHLs38(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->showKeyPreviewBubble$lambda$4(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vp3Na-e-ktNHfJmPTs7mI5Jqbsc(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/MainActivity;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->mainActivity_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wRsPcJ3ff7oE0QkSRt7waIFEhVM(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setupToggleKeyboardButton$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xT-rCFdMukBnG6VEcgErj4nYMk4(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->handleChannelLongClick$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$y9AboA_IxKsiZ3GDsPs3RjhCpyg(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->setupToggleKeyboardButton$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$yLQwHFkdgvoRNSfPLVIIwOeK600(Lcom/gunes/tv/ChannelSearchFragment;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->switchKeyboardMode$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$yZ6y4B-O9V1x2JJTip7WBkmBQnA(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput$lambda$6(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/ChannelSearchFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment;->Companion:Lcom/gunes/tv/ChannelSearchFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/ChannelSearchFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 56
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 66
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda32;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->mainActivity$delegate:Lkotlin/Lazy;

    .line 67
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentType$delegate:Lkotlin/Lazy;

    .line 68
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda35;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->selectedCategory$delegate:Lkotlin/Lazy;

    .line 69
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->isGeneralSearch$delegate:Lkotlin/Lazy;

    .line 70
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->allChannelsPool:Ljava/util/List;

    .line 71
    const-string v0, "all"

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->activeSearchCategoryFilter:Ljava/lang/String;

    .line 72
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda37;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->historyManager$delegate:Lkotlin/Lazy;

    .line 80
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    .line 89
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->gson:Lcom/google/gson/Gson;

    .line 104
    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardMode:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    .line 108
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 107
    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda39;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/ChannelSearchFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string/jumbo v1, "registerForActivityResult(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->voicePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$focusFirstKeyboardKey(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method public static final synthetic access$getActiveSearchCategoryFilter$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment;->activeSearchCategoryFilter:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContentType(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getCurrentQuery$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/StringBuilder;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public static final synthetic access$getEffectiveSearchPool(Lcom/gunes/tv/ChannelSearchFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->getEffectiveSearchPool(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getGson$p(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/google/gson/Gson;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment;->gson:Lcom/google/gson/Gson;

    return-object p0
.end method

.method public static final synthetic access$getKeyboardKeys$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/util/ArrayList;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static final synthetic access$getMainActivity(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/MainActivity;
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSearchAdapter$p(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/ChannelAdapter;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    return-object p0
.end method

.method public static final synthetic access$get_binding$p(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    return-object p0
.end method

.method public static final synthetic access$isVoiceListening$p(Lcom/gunes/tv/ChannelSearchFragment;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/gunes/tv/ChannelSearchFragment;->isVoiceListening:Z

    return p0
.end method

.method public static final synthetic access$loadGeneralSearchPool(Lcom/gunes/tv/ChannelSearchFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->loadGeneralSearchPool(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$performSearch(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Z)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method public static final synthetic access$setAllChannelsPool$p(Lcom/gunes/tv/ChannelSearchFragment;Ljava/util/List;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->allChannelsPool:Ljava/util/List;

    return-void
.end method

.method private final addKeyboardActionKeys(Ljava/lang/String;)V
    .locals 9

    .line 721
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v3, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->MODE_SWITCH:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x3

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 722
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CLEAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v6, 0xc

    const/4 v7, 0x0

    const-string v1, ""

    const/4 v3, 0x0

    const/4 v5, 0x3

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 723
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, ""

    const/16 v5, 0x8

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 724
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_mic:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v6, 0x8

    const-string v1, ""

    const/4 v5, 0x2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 725
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v2, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->BACKSPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_backspace:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v1, ""

    const/4 v5, 0x4

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final applyInitialFocus()V
    .locals 3

    .line 171
    sget-object v0, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 173
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 180
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method private static final applyInitialFocus$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    if-nez v0, :cond_0

    goto :goto_1

    .line 175
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 176
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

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

    .line 177
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    check-cast p0, Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_2
    :goto_1
    return-void
.end method

.method private final applyKeyboardTypeMode(Z)V
    .locals 4

    .line 404
    sget-object v0, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result v0

    .line 405
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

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

    .line 408
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 409
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v2, Lcom/gunes/tv/R$drawable;->ic_keyboard_app:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 410
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v2, Lcom/gunes/tv/R$string;->keyboard_switch_to_app_desc:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 412
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    .line 413
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 414
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 415
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setCursorVisible(Z)V

    if-nez p1, :cond_3

    .line 418
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda43;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda43;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 425
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 426
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v3, Lcom/gunes/tv/R$drawable;->ic_keyboard:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 427
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    sget v3, Lcom/gunes/tv/R$string;->keyboard_switch_to_system_desc:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 429
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    if-eqz v1, :cond_2

    .line 430
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_2
    if-nez p1, :cond_3

    .line 433
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    :cond_3
    return-void
.end method

.method private static final applyKeyboardTypeMode$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/inputmethod/InputMethodManager;)V
    .locals 1

    .line 419
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    if-nez v0, :cond_0

    goto :goto_0

    .line 420
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    if-eqz p1, :cond_1

    .line 421
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    check-cast p0, Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private final calculateBestSpanCount(Landroid/content/Context;I)I
    .locals 2

    .line 869
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 870
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, p1

    .line 871
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getResources()Landroid/content/res/Resources;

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

.method private static final contentType_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;
    .locals 1

    .line 67
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "content_type"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    :cond_1
    :goto_0
    const-string p0, "live"

    return-object p0
.end method

.method private final focusFirstKeyboardKey()V
    .locals 2

    .line 185
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda48;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final focusFirstKeyboardKey$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 2

    .line 186
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    if-nez v0, :cond_0

    return-void

    .line 187
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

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

    .line 188
    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 189
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    return-void

    .line 191
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    check-cast v1, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getContentType()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentType$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final getEffectiveSearchPool(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;

    iget v1, v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p1, v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;->label:I

    sub-int/2addr p1, v2

    iput p1, v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1108
    iget v2, v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1109
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->isGeneralSearch()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1110
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->allChannelsPool:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 1111
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->allChannelsPool:Ljava/util/List;

    return-object p1

    .line 1113
    :cond_3
    iput v3, v0, Lcom/gunes/tv/ChannelSearchFragment$getEffectiveSearchPool$1;->label:I

    invoke-direct {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->loadGeneralSearchPool(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    .line 1108
    :cond_4
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 1114
    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->allChannelsPool:Ljava/util/List;

    return-object p1

    .line 1118
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getAllChannels()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_7

    :cond_6
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 1119
    :cond_7
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getSelectedCategory()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 1120
    sget v0, Lcom/gunes/tv/R$string;->search_bucket_other:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1121
    check-cast p1, Ljava/lang/Iterable;

    .line 1730
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1731
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/Channel;

    .line 1122
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9

    move-object v3, v0

    :cond_9
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    :cond_a
    check-cast v4, Ljava/lang/String;

    .line 1123
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getSelectedCategory()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1731
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1732
    :cond_b
    check-cast v1, Ljava/util/List;

    return-object v1

    :cond_c
    return-object p1
.end method

.method private final getFavoritesPreferenceKey()Ljava/lang/String;
    .locals 2

    .line 861
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "radio"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 862
    const-string v0, "global_radio_favorites"

    return-object v0

    .line 864
    :cond_0
    const-string v0, "global_tv_favorites"

    return-object v0
.end method

.method private final getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->historyManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/SearchHistoryManager;

    return-object v0
.end method

.method private final getMainActivity()Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->mainActivity$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    return-object v0
.end method

.method private final getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/PlayerViewModel;

    return-object v0
.end method

.method private final getSelectedCategory()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->selectedCategory$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final handleChannelClick(Lcom/gunes/tv/Channel;)V
    .locals 18

    move-object/from16 v0, p0

    .line 881
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getStream_type()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "vod"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const-string/jumbo v2, "toString(...)"

    const/4 v3, 0x2

    const-string/jumbo v4, "vod://"

    const/4 v5, -0x1

    const v6, 0x10a0001

    const/high16 v7, 0x10a0000

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-nez v1, :cond_14

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4, v9, v3, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_b

    .line 900
    :cond_0
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 901
    invoke-direct {v0}, Lcom/gunes/tv/ChannelSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object v1

    iget-object v3, v0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/gunes/tv/SearchHistoryManager;->saveSearch(Ljava/lang/String;)V

    .line 904
    :cond_1
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/ChannelSearchFragment;->saveToRecentlyWatched(Lcom/gunes/tv/Channel;)V

    .line 906
    invoke-direct {v0}, Lcom/gunes/tv/ChannelSearchFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    .line 908
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getStream_type()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "youtube"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_4

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 909
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/MainActivity;->fetchAndPlayYouTubeLiveStream(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 913
    :cond_4
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/gunes/tv/MainActivityNotificationKt;->showPlaybackNotification(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 915
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v1, :cond_5

    const-string/jumbo v1, "searchAdapter"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v10

    :cond_5
    invoke-virtual {v1}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v1

    .line 1716
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v9

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1717
    check-cast v4, Lcom/gunes/tv/Channel;

    .line 916
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    move v3, v5

    :goto_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-eq v3, v5, :cond_8

    goto :goto_3

    :cond_8
    move-object v2, v10

    :goto_3
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_4

    :cond_9
    move v2, v9

    .line 917
    :goto_4
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 918
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getUserAgent()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    goto :goto_5

    :cond_a
    move-object v4, v10

    :goto_5
    if-eqz v4, :cond_b

    const-string v5, "User-Agent"

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 919
    :cond_b
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getReferrer()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_c

    goto :goto_6

    :cond_c
    move-object v4, v10

    :goto_6
    if-eqz v4, :cond_d

    const-string v5, "Referer"

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 920
    :cond_d
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getOrigin()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_f

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_e

    goto :goto_7

    :cond_e
    move-object v4, v10

    :goto_7
    if-eqz v4, :cond_f

    const-string v5, "Origin"

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 921
    :cond_f
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getCookie()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_11

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_10

    goto :goto_8

    :cond_10
    move-object v4, v10

    :goto_8
    if-eqz v4, :cond_11

    const-string v5, "Cookie"

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 924
    :cond_11
    invoke-direct {v0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "radio"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    .line 925
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_12

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_9

    :cond_12
    new-array v1, v8, [Lcom/gunes/tv/Channel;

    aput-object p1, v1, v9

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    .line 926
    :goto_9
    invoke-direct {v0}, Lcom/gunes/tv/ChannelSearchFragment;->getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v11

    .line 927
    new-instance v12, Lcom/gunes/tv/ChannelGenerator;

    check-cast v4, Ljava/util/List;

    invoke-direct {v12, v4, v2}, Lcom/gunes/tv/ChannelGenerator;-><init>(Ljava/util/List;I)V

    .line 928
    move-object v1, v3

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    move-object v13, v3

    goto :goto_a

    :cond_13
    move-object v13, v10

    :goto_a
    const/16 v16, 0x8

    const/16 v17, 0x0

    const/4 v15, 0x0

    .line 926
    invoke-static/range {v11 .. v17}, Lcom/gunes/tv/PlayerViewModel;->load$default(Lcom/gunes/tv/PlayerViewModel;Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;ILjava/lang/Object;)V

    .line 932
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelSearchFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 933
    invoke-virtual {v1, v7, v6, v7, v6}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 937
    move-object v2, v0

    check-cast v2, Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 938
    sget v2, Lcom/gunes/tv/R$id;->main_content:I

    sget-object v3, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    invoke-static {v3, v10, v8, v10}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstance$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 939
    invoke-virtual {v1, v10}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 940
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void

    .line 882
    :cond_14
    :goto_b
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 883
    invoke-direct {v0}, Lcom/gunes/tv/ChannelSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object v1

    iget-object v11, v0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Lcom/gunes/tv/SearchHistoryManager;->saveSearch(Ljava/lang/String;)V

    .line 885
    :cond_15
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    const-string v1, "/"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v12

    const/4 v15, 0x6

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 886
    invoke-static {v1, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_16

    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 887
    :cond_16
    invoke-static {v1, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_17

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "vod_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v10, v3, v10}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 888
    :cond_17
    sget-object v2, Lcom/gunes/tv/VodDetailFragment;->Companion:Lcom/gunes/tv/VodDetailFragment$Companion;

    invoke-virtual {v2, v5, v1}, Lcom/gunes/tv/VodDetailFragment$Companion;->newInstance(ILjava/lang/String;)Lcom/gunes/tv/VodDetailFragment;

    move-result-object v1

    .line 892
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelSearchFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    .line 893
    invoke-virtual {v2, v7, v6, v7, v6}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    .line 894
    sget v3, Lcom/gunes/tv/R$id;->main_content:I

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v2, v3, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 895
    invoke-virtual {v1, v10}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 896
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final handleChannelLongClick(Lcom/gunes/tv/Channel;)V
    .locals 11

    .line 849
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v0, :cond_0

    const-string/jumbo v0, "searchAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getFavoriteChannelIds$app_release()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    .line 850
    move-object v2, p0

    check-cast v2, Landroidx/fragment/app/Fragment;

    .line 852
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object v4

    .line 850
    new-instance v7, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0, p1}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;)V

    const/16 v9, 0x24

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object v3, p1

    invoke-static/range {v2 .. v10}, Lcom/gunes/tv/ChannelActionMenuKt;->showLiveChannelActionMenu$default(Landroidx/fragment/app/Fragment;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Ljava/util/List;ILjava/lang/Object;)V

    return-void
.end method

.method private static final handleChannelLongClick$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    .line 855
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->handleFavoriteToggle(Lcom/gunes/tv/Channel;Z)V

    .line 856
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final handleFavoriteToggle(Lcom/gunes/tv/Channel;Z)V
    .locals 10

    .line 827
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 828
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getFavoritesPreferenceKey()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 829
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 830
    new-instance v5, Lcom/gunes/tv/ChannelSearchFragment$handleFavoriteToggle$type$1;

    invoke-direct {v5}, Lcom/gunes/tv/ChannelSearchFragment$handleFavoriteToggle$type$1;-><init>()V

    invoke-virtual {v5}, Lcom/gunes/tv/ChannelSearchFragment$handleFavoriteToggle$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v5

    if-eqz v4, :cond_1

    .line 832
    :try_start_0
    iget-object v6, p0, Lcom/gunes/tv/ChannelSearchFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v6, v4, v5}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_0

    check-cast v4, Ljava/util/Collection;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_2

    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 833
    :catch_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    goto :goto_0

    .line 834
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 1705
    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v2

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, -0x1

    if-eqz v7, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1706
    check-cast v7, Lcom/gunes/tv/Channel;

    .line 836
    invoke-virtual {v7}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_4
    move v6, v8

    :goto_2
    if-eqz p2, :cond_5

    if-ne v6, v8, :cond_5

    .line 837
    invoke-interface {v4, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_3

    :cond_5
    if-nez p2, :cond_6

    if-eq v6, v8, :cond_6

    .line 838
    invoke-interface {v4, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 840
    :cond_6
    :goto_3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {p2, v4}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 841
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "radio"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 842
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-static {p1}, Lcom/gunes/tv/MainActivityTvHomeKt;->refreshFavoritesChannel(Lcom/gunes/tv/MainActivity;)V

    .line 845
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_8

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_8
    move-object v3, p1

    :goto_4
    check-cast v4, Ljava/lang/Iterable;

    .line 1711
    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-static {v4, p2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p1, Ljava/util/Collection;

    .line 1712
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1713
    check-cast v0, Lcom/gunes/tv/Channel;

    .line 845
    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    .line 1713
    invoke-interface {p1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1714
    :cond_9
    check-cast p1, Ljava/util/List;

    .line 1711
    check-cast p1, Ljava/lang/Iterable;

    .line 845
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/gunes/tv/ChannelAdapter;->updateFavoriteIds(Ljava/util/Set;)V

    return-void
.end method

.method private final handleHardwareKey(ILandroid/view/KeyEvent;)Z
    .locals 8

    const/16 v0, 0x43

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    .line 453
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 454
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    sub-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 455
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->updateSearchDisplay()V

    :cond_0
    return v1

    :cond_1
    const/16 v0, 0x3e

    if-ne p1, v0, :cond_2

    .line 460
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 461
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->updateSearchDisplay()V

    return v1

    :cond_2
    const/16 v0, 0x13

    .line 465
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v0, 0x14

    .line 466
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v0, 0x15

    .line 467
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v0, 0x16

    .line 468
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0x17

    .line 469
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v0, 0x42

    .line 470
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Integer;

    move-result-object v0

    .line 464
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    return v0

    .line 475
    :cond_3
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result p1

    if-lez p1, :cond_4

    .line 476
    invoke-static {p1}, Ljava/lang/Character;->isISOControl(I)Z

    move-result p2

    if-nez p2, :cond_4

    .line 477
    iget-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->updateSearchDisplay()V

    return v1

    :cond_4
    return v0
.end method

.method private final handleKeyClick(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;)V
    .locals 2

    .line 944
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getType()Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/ChannelSearchFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :pswitch_0
    return-void

    .line 954
    :pswitch_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->startVoiceSearch()V

    return-void

    .line 950
    :pswitch_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->switchKeyboardMode()V

    return-void

    .line 948
    :pswitch_3
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p1}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 947
    :pswitch_4
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    .line 946
    :pswitch_5
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 945
    :pswitch_6
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 959
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->updateSearchDisplay()V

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

.method private final handleKeyLongClick(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Landroid/view/View;)V
    .locals 3

    .line 1285
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getType()Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/ChannelSearchFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 1287
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_1

    .line 1288
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p1}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 1289
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->updateSearchDisplay()V

    .line 1290
    invoke-virtual {p2, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1291
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->keyboard_clear:I

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void

    .line 1295
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_0
    return-void

    .line 1296
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v2, :cond_4

    .line 1297
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1298
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1299
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->updateSearchDisplay()V

    .line 1300
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/ChannelSearchFragment;->showKeyPreviewBubble(Landroid/view/View;Ljava/lang/String;)V

    .line 1301
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->pulseSearchQueryView()V

    return-void

    .line 1303
    :cond_4
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->showAlternateCharPicker(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Landroid/view/View;)V

    return-void
.end method

.method private static final historyManager_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/SearchHistoryManager;
    .locals 3

    .line 73
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object v0

    .line 74
    const-string/jumbo v1, "radio"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v0, "radio_history"

    goto :goto_0

    .line 75
    :cond_0
    const-string v1, "all"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "general_history"

    goto :goto_0

    .line 76
    :cond_1
    const-string v0, "channel_history"

    .line 78
    :goto_0
    new-instance v1, Lcom/gunes/tv/SearchHistoryManager;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p0, v0}, Lcom/gunes/tv/SearchHistoryManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v1
.end method

.method private final isGeneralSearch()Z
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->isGeneralSearch$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static final isGeneralSearch_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Z
    .locals 2

    .line 69
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const-string v1, "is_general_search"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method private final launchVoiceSearch()V
    .locals 7

    .line 986
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 987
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

    const-string v2, "ChannelSearchFragment"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->destroy()V

    .line 990
    :cond_1
    new-instance v0, Lcom/gunes/tv/VoiceSearchRecognizer;

    .line 992
    sget v2, Lcom/gunes/tv/R$string;->voice_search_prompt:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1005
    new-instance v4, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda28;

    invoke-direct {v4, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    new-instance v5, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda29;

    invoke-direct {v5, v1}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda29;-><init>(Landroid/content/Context;)V

    new-instance v6, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda30;

    invoke-direct {v6, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 990
    const-string v3, "ChannelSearchFragment"

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/VoiceSearchRecognizer;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 1005
    invoke-virtual {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->start()V

    .line 990
    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    return-void
.end method

.method private static final launchVoiceSearch$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Z)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 995
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    if-eqz v0, :cond_0

    .line 996
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->replaceQuery(Ljava/lang/String;Z)V

    .line 998
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final launchVoiceSearch$lambda$1(Landroid/content/Context;)Lkotlin/Unit;
    .locals 2

    .line 1000
    sget v0, Lcom/gunes/tv/R$string;->toast_voice_search_unavailable:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1001
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final launchVoiceSearch$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Z)Lkotlin/Unit;
    .locals 0

    .line 1003
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->setVoiceListening(Z)V

    .line 1004
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final loadFavoriteIds()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 818
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 819
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getFavoritesPreferenceKey()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 821
    :cond_0
    :try_start_0
    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$loadFavoriteIds$type$1;

    invoke-direct {v1}, Lcom/gunes/tv/ChannelSearchFragment$loadFavoriteIds$type$1;-><init>()V

    invoke-virtual {v1}, Lcom/gunes/tv/ChannelSearchFragment$loadFavoriteIds$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 822
    iget-object v2, p0, Lcom/gunes/tv/ChannelSearchFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, v0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_3

    check-cast v0, Ljava/lang/Iterable;

    .line 1700
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1701
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1702
    check-cast v2, Lcom/gunes/tv/Channel;

    .line 822
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    .line 1702
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1703
    :cond_1
    check-cast v1, Ljava/util/List;

    .line 822
    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    return-object v0

    :cond_3
    :goto_1
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 823
    :catch_0
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private final loadGeneralSearchPool(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1040
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$loadGeneralSearchPool$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/gunes/tv/ChannelSearchFragment$loadGeneralSearchPool$2;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private final loadSearchPoolAsync()V
    .locals 7

    .line 1030
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->allChannelsPool:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1031
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$loadSearchPoolAsync$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/gunes/tv/ChannelSearchFragment$loadSearchPoolAsync$1;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final mainActivity_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    .line 1132
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 1134
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 1135
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/gunes/tv/SearchHistoryManager;->saveSearch(Ljava/lang/String;)V

    .line 1136
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips()V

    .line 1139
    :cond_1
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_3

    .line 1140
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_2

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    const/4 v0, 0x2

    invoke-static {p1, p2, v1, v0, v1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels$default(Lcom/gunes/tv/ChannelAdapter;Ljava/util/List;Ljava/util/Set;ILjava/lang/Object;)V

    .line 1141
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvNoResults:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 1145
    :cond_3
    move-object p2, p0

    check-cast p2, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {p2}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance p2, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;

    invoke-direct {p2, p0, p1, v1}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v5, p2

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final playerViewModel_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 80
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.gunes.tv.MainActivity"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/gunes/tv/MainActivity;

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method private final pulseSearchQueryView()V
    .locals 3

    .line 1311
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f8a3d71    # 1.08f

    .line 1312
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1313
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x78

    .line 1314
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1315
    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda45;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1322
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final pulseSearchQueryView$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 2

    .line 1316
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1317
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1318
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x78

    .line 1319
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1320
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private final refreshKeyboardKeys()V
    .locals 13

    .line 675
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 676
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardMode:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    sget-object v1, Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    .line 678
    const-string v0, "QWERTYUIOP"

    check-cast v0, Ljava/lang/CharSequence;

    move v1, v2

    .line 1681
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

    .line 683
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_1

    .line 680
    :cond_0
    const-string/jumbo v4, "\u00dc"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_1

    .line 682
    :cond_1
    const-string/jumbo v4, "\u00d6"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_1

    .line 681
    :cond_2
    const-string/jumbo v4, "\u0130"

    const-string/jumbo v5, "\u0131"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :goto_1
    move-object v9, v4

    .line 685
    iget-object v4, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v5, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x2

    invoke-direct/range {v5 .. v12}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 688
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v5, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v9, 0xc

    const/4 v10, 0x0

    const-string v4, ""

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 689
    const-string v0, "ASDFGHJKL"

    check-cast v0, Ljava/lang/CharSequence;

    move v1, v2

    .line 1683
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

    .line 693
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_3

    .line 692
    :cond_4
    const-string/jumbo v4, "\u015e"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_3

    .line 691
    :cond_5
    const-string/jumbo v4, "\u011e"

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :goto_3
    move-object v9, v4

    .line 695
    iget-object v4, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v5, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x2

    invoke-direct/range {v5 .. v12}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 697
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v5, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v9, 0xc

    const/4 v10, 0x0

    const-string v4, ""

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 699
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v5, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v4, ""

    const/4 v8, 0x3

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 700
    const-string v0, "ZXCVBNM"

    check-cast v0, Ljava/lang/CharSequence;

    .line 1685
    :goto_4
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v2, v1, :cond_8

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v3, 0x43

    if-ne v1, v3, :cond_7

    .line 702
    const-string/jumbo v3, "\u00c7"

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    goto :goto_5

    .line 703
    :cond_7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_5
    move-object v8, v3

    .line 705
    iget-object v3, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v4, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x2

    invoke-direct/range {v4 .. v11}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 707
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v3, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v7, 0xc

    const/4 v8, 0x0

    const-string v2, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x3

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 709
    const-string v0, "123"

    invoke-direct {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->addKeyboardActionKeys(Ljava/lang/String;)V

    return-void

    .line 711
    :cond_9
    const-string v0, "1234567890"

    check-cast v0, Ljava/lang/CharSequence;

    .line 1687
    :goto_6
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v2, v1, :cond_a

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 711
    iget-object v3, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v4, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v10, 0xc

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x2

    invoke-direct/range {v4 .. v11}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 712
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

    .line 1689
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

    .line 713
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v4, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 714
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

    .line 1691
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

    .line 715
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    sget-object v4, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;-><init>(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 716
    :cond_c
    const-string v0, "ABC"

    invoke-direct {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->addKeyboardActionKeys(Ljava/lang/String;)V

    return-void
.end method

.method private final replaceQuery(Ljava/lang/String;Z)V
    .locals 2

    .line 963
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {v0}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 964
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 965
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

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

    .line 966
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 967
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 969
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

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

    .line 970
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private final saveToRecentlyWatched(Lcom/gunes/tv/Channel;)V
    .locals 6

    .line 1240
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "radio"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1241
    const-string/jumbo v0, "recently_watched_radios"

    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_0

    .line 1243
    :cond_0
    const-string/jumbo v0, "recently_watched"

    const-string/jumbo v1, "recently_watched_channels"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 1240
    :goto_0
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1246
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "getSharedPreferences(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1247
    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$saveToRecentlyWatched$listType$1;

    invoke-direct {v2}, Lcom/gunes/tv/ChannelSearchFragment$saveToRecentlyWatched$listType$1;-><init>()V

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelSearchFragment$saveToRecentlyWatched$listType$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    const/4 v4, 0x0

    .line 1249
    :try_start_0
    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1250
    iget-object v5, p0, Lcom/gunes/tv/ChannelSearchFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v5, v4, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "fromJson(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v2

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 1252
    :catch_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 1255
    :goto_1
    new-instance v4, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda25;

    invoke-direct {v4, p1}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 1256
    invoke-interface {v2, v3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1257
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1258
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->gson:Lcom/google/gson/Gson;

    check-cast v2, Ljava/lang/Iterable;

    const/16 v3, 0x14

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1259
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static final saveToRecentlyWatched$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1255
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final selectedCategory_delegate$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string/jumbo v0, "selected_category"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private final setVoiceListening(Z)V
    .locals 3

    .line 1009
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->isVoiceListening:Z

    if-ne v0, p1, :cond_0

    goto :goto_2

    .line 1010
    :cond_0
    iput-boolean p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->isVoiceListening:Z

    .line 1011
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardAdapter:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    if-eqz p1, :cond_4

    .line 1012
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast p1, Ljava/util/List;

    .line 1724
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1725
    check-cast v1, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    .line 1012
    invoke-virtual {v1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getType()Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object v1

    sget-object v2, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    if-ne v1, v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    :goto_1
    if-ltz v0, :cond_4

    .line 1014
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardAdapter:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    if-nez p1, :cond_3

    const-string p1, "keyboardAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_3
    invoke-virtual {p1, v0}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->notifyItemChanged(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method private final setupBackButton()V
    .locals 2

    .line 642
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnBack:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 643
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnBack:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 653
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnBack:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupBackButton$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 0

    .line 642
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private static final setupBackButton$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 2

    .line 644
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p0

    const-wide/16 v0, 0x96

    if-eqz p2, :cond_0

    .line 646
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 647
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

    .line 649
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 650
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

.method private static final setupBackButton$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 654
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

    .line 656
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return v0

    .line 659
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    .line 660
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_0

    .line 661
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p1}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_3

    .line 662
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0, p3}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 663
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_4

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_6

    .line 664
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 665
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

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

    .line 439
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 446
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 447
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 448
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupHardwareKeyListener$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 440
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    .line 441
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment;->handleHardwareKey(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private final setupHistoryChips()V
    .locals 10

    .line 485
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/SearchHistoryManager;->getHistory()Ljava/util/List;

    move-result-object v0

    .line 486
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$id;->chip_group_history:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/chip/ChipGroup;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 487
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v2

    sget v3, Lcom/gunes/tv/R$id;->tv_history_label:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 489
    invoke-virtual {v1}, Lcom/google/android/material/chip/ChipGroup;->removeAllViews()V

    .line 491
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v0, 0x8

    .line 492
    invoke-virtual {v1, v0}, Lcom/google/android/material/chip/ChipGroup;->setVisibility(I)V

    if-eqz v2, :cond_3

    .line 493
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_1
    const/4 v3, 0x0

    .line 497
    invoke-virtual {v1, v3}, Lcom/google/android/material/chip/ChipGroup;->setVisibility(I)V

    if-eqz v2, :cond_2

    .line 498
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 500
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-string/jumbo v4, "requireContext(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 501
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v2}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v4

    .line 502
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v5, v2}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v5

    .line 504
    check-cast v0, Ljava/lang/Iterable;

    .line 1679
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 505
    new-instance v7, Lcom/google/android/material/chip/Chip;

    invoke-direct {v7, v2}, Lcom/google/android/material/chip/Chip;-><init>(Landroid/content/Context;)V

    .line 506
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setText(Ljava/lang/CharSequence;)V

    .line 507
    invoke-virtual {v7, v3}, Lcom/google/android/material/chip/Chip;->setCheckable(Z)V

    const/4 v8, 0x1

    .line 508
    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setClickable(Z)V

    .line 509
    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setFocusable(Z)V

    .line 510
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V

    .line 511
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v8, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setTextColor(I)V

    .line 512
    new-instance v8, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda49;

    invoke-direct {v8, p0, v6}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda49;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/google/android/material/chip/Chip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 520
    move-object v8, v7

    check-cast v8, Landroid/view/View;

    new-instance v9, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda50;

    invoke-direct {v9, p0, v6}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda50;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;)V

    invoke-static {v8, v9}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    const/4 v6, 0x3

    const/4 v9, 0x0

    .line 524
    invoke-static {v8, v9, v9, v6, v9}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->enableRemoteLongClickFallback$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    .line 525
    new-instance v6, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda1;

    invoke-direct {v6, v7, v4, v5}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/material/chip/Chip;II)V

    invoke-virtual {v7, v6}, Lcom/google/android/material/chip/Chip;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 534
    new-instance v6, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v7, v6}, Lcom/google/android/material/chip/Chip;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 561
    invoke-virtual {v1, v8}, Lcom/google/android/material/chip/ChipGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private static final setupHistoryChips$lambda$0$0$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 513
    iget-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p2}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 514
    iget-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 516
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 517
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 p2, 0x1

    .line 518
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final setupHistoryChips$lambda$0$0$1(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 521
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->showHistoryOptionsDialog(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final setupHistoryChips$lambda$0$0$2(Lcom/google/android/material/chip/Chip;IILandroid/view/View;Z)V
    .locals 2

    const-wide/16 v0, 0x96

    if-eqz p4, :cond_0

    .line 527
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V

    .line 528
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

    .line 530
    :cond_0
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V

    .line 531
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

.method private static final setupHistoryChips$lambda$0$0$3(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 535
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

    .line 549
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_2

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_4

    .line 550
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 551
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :goto_1
    return v1

    :cond_4
    return p3

    .line 538
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_c

    .line 539
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast p1, Ljava/util/List;

    .line 1737
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 1738
    check-cast p2, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    .line 539
    invoke-virtual {p2}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getType()Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object p2

    sget-object v2, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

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

    .line 540
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v1

    .line 541
    :goto_5
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p2

    if-eqz p2, :cond_a

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    :cond_a
    if-eqz v0, :cond_b

    .line 542
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    goto :goto_6

    :cond_b
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_6

    .line 544
    :cond_c
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    :goto_6
    return v1
.end method

.method private final setupKeyboardRecyclerView()V
    .locals 4

    .line 747
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->refreshKeyboardKeys()V

    .line 748
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    .line 749
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast v1, Ljava/util/List;

    .line 748
    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardAdapter:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    .line 754
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 755
    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$setupKeyboardRecyclerView$3;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$setupKeyboardRecyclerView$3;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    check-cast v1, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V

    .line 761
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 762
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 763
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardAdapter:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    if-nez v0, :cond_0

    const-string v0, "keyboardAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v0, 0x1

    .line 764
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    return-void
.end method

.method private static final setupKeyboardRecyclerView$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "keyModel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 750
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->handleKeyClick(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupKeyboardRecyclerView$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Landroid/view/View;)Lkotlin/Unit;
    .locals 1

    const-string v0, "keyModel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "anchorView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 751
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->handleKeyLongClick(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Landroid/view/View;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupResultsRecyclerView()V
    .locals 11

    .line 769
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x8c

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/ChannelSearchFragment;->calculateBestSpanCount(Landroid/content/Context;I)I

    move-result v0

    .line 771
    new-instance v1, Lcom/gunes/tv/ChannelAdapter;

    .line 772
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 771
    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda40;

    invoke-direct {v3, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda40;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    new-instance v4, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda41;

    invoke-direct {v4, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda41;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    new-instance v5, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda42;

    invoke-direct {v5, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda42;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    const/16 v9, 0x70

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    .line 777
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->loadFavoriteIds()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/ChannelAdapter;->setFavoriteChannelIds$app_release(Ljava/util/Set;)V

    .line 779
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 780
    new-instance v2, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 781
    iget-object v2, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v2, :cond_0

    const-string/jumbo v2, "searchAdapter"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_0
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v2, 0x1

    .line 782
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 783
    :goto_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v3

    if-lez v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_0

    .line 784
    :cond_1
    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$GridSpacingItemDecoration;

    const/4 v4, 0x2

    invoke-direct {v3, v0, v4, v2}, Lcom/gunes/tv/ChannelSearchFragment$GridSpacingItemDecoration;-><init>(IIZ)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 785
    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;

    invoke-direct {v2, v1, v0, p0}, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;-><init>(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V

    return-void
.end method

.method private static final setupResultsRecyclerView$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 773
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->handleChannelClick(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupResultsRecyclerView$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 774
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment;->handleFavoriteToggle(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupResultsRecyclerView$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 775
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->handleChannelLongClick(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupSearchCategoryChips()V
    .locals 3

    .line 590
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "all"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x8

    if-nez v0, :cond_1

    .line 591
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->scrollSearchCategories:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    :cond_0
    return-void

    .line 594
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->scrollSearchCategories:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 616
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchAll:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 621
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchChannels:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 626
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchVod:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 631
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchRadio:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 636
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchWeb:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 638
    :cond_7
    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$updateChipsUI(Lcom/gunes/tv/ChannelSearchFragment;)V

    return-void
.end method

.method private static final setupSearchCategoryChips$lambda$4(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 1

    .line 617
    const-string p1, "all"

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->activeSearchCategoryFilter:Ljava/lang/String;

    .line 618
    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$updateChipsUI(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 619
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final setupSearchCategoryChips$lambda$5(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 1

    .line 622
    const-string p1, "channels"

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->activeSearchCategoryFilter:Ljava/lang/String;

    .line 623
    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$updateChipsUI(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 624
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final setupSearchCategoryChips$lambda$6(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 1

    .line 627
    const-string/jumbo p1, "vod"

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->activeSearchCategoryFilter:Ljava/lang/String;

    .line 628
    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$updateChipsUI(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 629
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final setupSearchCategoryChips$lambda$7(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 1

    .line 632
    const-string/jumbo p1, "radio"

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->activeSearchCategoryFilter:Ljava/lang/String;

    .line 633
    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips$updateChipsUI(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 634
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final setupSearchCategoryChips$updateChipsUI(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 5

    const/4 v0, 0x4

    .line 598
    new-array v0, v0, [Lkotlin/Pair;

    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchAll:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string v3, "all"

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const/4 v3, 0x0

    aput-object v1, v0, v3

    .line 599
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchChannels:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    const-string v3, "channels"

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 600
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchVod:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    const-string/jumbo v3, "vod"

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    const/4 v3, 0x2

    aput-object v1, v0, v3

    .line 601
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchRadio:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    const-string/jumbo v2, "radio"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    :cond_3
    const/4 v1, 0x3

    aput-object v2, v0, v1

    .line 597
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 603
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 604
    iget-object v3, p0, Lcom/gunes/tv/ChannelSearchFragment;->activeSearchCategoryFilter:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 606
    sget v3, Lcom/gunes/tv/R$drawable;->bg_badge_live:I

    goto :goto_4

    .line 607
    :cond_4
    sget v3, Lcom/gunes/tv/R$drawable;->channel_card_selector:I

    .line 605
    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    if-eqz v1, :cond_5

    const/4 v1, -0x1

    goto :goto_5

    .line 611
    :cond_5
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    .line 609
    :goto_5
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    :cond_6
    return-void
.end method

.method private final setupSearchInput()V
    .locals 2

    .line 232
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    const-string/jumbo v1, "tvSearchQuery"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    .line 1675
    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 1676
    check-cast v1, Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 242
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 262
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 277
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda33;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 304
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda44;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda46;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 327
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda47;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupSearchInput$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 p1, 0x3

    const/4 v0, 0x0

    if-eq p2, p1, :cond_1

    const/4 p1, 0x6

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 245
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

    .line 247
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "toString(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 248
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/4 p3, 0x1

    if-lez p2, :cond_2

    .line 249
    invoke-direct {p0, p1, p3}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    .line 251
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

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

    .line 252
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 253
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_5

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v1, p1

    :goto_2
    invoke-virtual {v1}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_7

    .line 254
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_3

    .line 255
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_7
    :goto_3
    return p3
.end method

.method private static final setupSearchInput$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 4

    .line 263
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p1

    const-wide/16 v2, 0x96

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 265
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 266
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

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

    .line 267
    sget-object p1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 268
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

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

    .line 269
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    check-cast p0, Landroid/view/View;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    return-void

    .line 272
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 273
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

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

.method private static final setupSearchInput$lambda$3(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 278
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_8

    const/16 p1, 0x15

    const/4 v0, 0x1

    if-ne p2, p1, :cond_0

    .line 279
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    if-nez p1, :cond_0

    .line 280
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnBack:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    return v0

    :cond_0
    const/16 p1, 0x16

    if-ne p2, p1, :cond_2

    .line 282
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    if-ne v1, p1, :cond_2

    .line 283
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p1}, Landroid/widget/ImageButton;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 284
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    goto :goto_0

    .line 286
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    :goto_0
    return v0

    :cond_2
    const/16 p1, 0x14

    if-ne p2, p1, :cond_8

    .line 290
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    .line 291
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_1

    .line 292
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p1}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_4

    .line 293
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0, p3}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 294
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_5

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_7

    .line 295
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 296
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_7
    :goto_1
    return v0

    :cond_8
    return p3
.end method

.method private static final setupSearchInput$lambda$4(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 2

    .line 305
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-static {p1}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 306
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    const-string v0, ""

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 307
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 p1, 0x0

    .line 308
    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    .line 309
    sget-object p1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 310
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 312
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method private static final setupSearchInput$lambda$5(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 2

    .line 317
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p0

    const-wide/16 v0, 0x96

    if-eqz p2, :cond_0

    .line 319
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 320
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

    .line 322
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 323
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

.method private static final setupSearchInput$lambda$6(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 328
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_4

    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    goto :goto_1

    .line 333
    :pswitch_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    return p1

    .line 330
    :pswitch_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return p1

    .line 336
    :pswitch_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_0

    .line 337
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_0

    .line 338
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p2, :cond_1

    const-string/jumbo p2, "searchAdapter"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p2, 0x0

    :cond_1
    invoke-virtual {p2}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p2

    if-lez p2, :cond_3

    .line 339
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 340
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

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

    .line 350
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 367
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 378
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupToggleKeyboardButton$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;)V
    .locals 4

    .line 351
    sget-object p1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/gunes/tv/SearchKeyboardPreference;->getKeyboardType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 352
    const-string/jumbo v0, "system"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 353
    const-string p1, "app"

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 357
    :goto_0
    sget-object v2, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3, p1}, Lcom/gunes/tv/SearchKeyboardPreference;->setKeyboardType(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 358
    invoke-direct {p0, v1}, Lcom/gunes/tv/ChannelSearchFragment;->applyKeyboardTypeMode(Z)V

    .line 359
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 360
    sget p1, Lcom/gunes/tv/R$string;->keyboard_switched_to_system:I

    goto :goto_1

    .line 362
    :cond_1
    sget p1, Lcom/gunes/tv/R$string;->keyboard_switched_to_app:I

    .line 364
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupToggleKeyboardButton$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;Z)V
    .locals 2

    .line 368
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p0

    const-wide/16 v0, 0x96

    if-eqz p2, :cond_0

    .line 370
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 371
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

    .line 373
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 374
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

.method private static final setupToggleKeyboardButton$lambda$2(Lcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 379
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

    .line 381
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p1}, Landroid/widget/ImageButton;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 382
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    goto :goto_0

    .line 384
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    :goto_0
    return v0

    .line 388
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    .line 389
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    goto :goto_1

    .line 390
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p1}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_4

    .line 391
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0, p3}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 392
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_5

    const-string/jumbo p1, "searchAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_7

    .line 393
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 394
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :cond_7
    :goto_1
    return v0

    :cond_8
    :goto_2
    return p3
.end method

.method private final setupUI()V
    .locals 4

    .line 203
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupKeyboardRecyclerView()V

    .line 204
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupResultsRecyclerView()V

    .line 205
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupBackButton()V

    .line 206
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput()V

    .line 207
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupToggleKeyboardButton()V

    .line 208
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips()V

    .line 209
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupHardwareKeyListener()V

    const/4 v0, 0x1

    .line 210
    invoke-direct {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->applyKeyboardTypeMode(Z)V

    .line 211
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupSearchCategoryChips()V

    .line 213
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 214
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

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

    .line 215
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->isGeneralSearch()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 216
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContentType()Ljava/lang/String;

    move-result-object v0

    .line 217
    const-string/jumbo v1, "radio"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget v0, Lcom/gunes/tv/R$string;->ui_tum_radyolarda_ara:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 218
    :cond_1
    const-string v1, "all"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Lcom/gunes/tv/R$string;->search_hint_all:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 219
    :cond_2
    sget v0, Lcom/gunes/tv/R$string;->ui_tum_kanallarda_ara:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 216
    :goto_1
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 221
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 222
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->loadSearchPoolAsync()V

    goto :goto_2

    .line 223
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getSelectedCategory()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 224
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    sget v1, Lcom/gunes/tv/R$string;->search_hint_in_category_format:I

    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getSelectedCategory()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 226
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 227
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v2}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    :cond_5
    return-void
.end method

.method private final showAlternateCharPicker(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Landroid/view/View;)V
    .locals 12

    .line 1422
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1423
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1424
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0xc

    const/16 v4, 0x8

    .line 1425
    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1426
    sget v3, Lcom/gunes/tv/R$drawable;->bg_search_modern:I

    invoke-static {v0, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 1427
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1430
    new-instance v5, Landroid/widget/PopupWindow;

    .line 1431
    move-object v6, v1

    check-cast v6, Landroid/view/View;

    const/4 v7, -0x2

    const/4 v8, 0x1

    .line 1430
    invoke-direct {v5, v6, v7, v7, v8}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 1436
    invoke-virtual {v5, v8}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1437
    invoke-virtual {v5, v3}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1440
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getAltChars()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1734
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

    .line 1441
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1442
    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41900000    # 18.0f

    .line 1443
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setTextSize(F)V

    const/4 v10, -0x1

    .line 1444
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 1445
    sget v10, Lcom/gunes/tv/R$drawable;->bg_keyboard_key_selector:I

    invoke-static {v0, v10}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x2c

    int-to-float v10, v10

    .line 1446
    invoke-virtual {v9}, Landroid/widget/Button;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    iget v11, v11, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v10, v11

    float-to-int v10, v10

    .line 1447
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setMinWidth(I)V

    .line 1448
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setMinHeight(I)V

    .line 1449
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v3, :cond_2

    move v10, v4

    goto :goto_1

    :cond_2
    move v10, v2

    .line 1450
    :goto_1
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1449
    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1452
    invoke-virtual {v9, v8}, Landroid/widget/Button;->setFocusable(Z)V

    .line 1453
    invoke-virtual {v9, v8}, Landroid/widget/Button;->setClickable(Z)V

    .line 1454
    new-instance v10, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda14;

    invoke-direct {v10, p0, v6, v5}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1459
    new-instance v6, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda15;

    invoke-direct {v6}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda15;-><init>()V

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1464
    move-object v6, v9

    check-cast v6, Landroid/view/View;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v3, :cond_3

    .line 1466
    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda16;

    invoke-direct {v3, v9}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda16;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v9, v3}, Landroid/widget/Button;->post(Ljava/lang/Runnable;)Z

    :cond_3
    move v3, v7

    goto :goto_0

    .line 1470
    :cond_4
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p1

    neg-int p1, p1

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {v5, p2, v2, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method private static final showAlternateCharPicker$lambda$2$0$1(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 0

    .line 1455
    iget-object p3, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1456
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->updateSearchDisplay()V

    .line 1457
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

    .line 1460
    :goto_0
    invoke-virtual {p0, v2}, Landroid/view/View;->setScaleX(F)V

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 1461
    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method private static final showAlternateCharPicker$lambda$2$1(Landroid/widget/Button;)V
    .locals 0

    .line 1466
    invoke-virtual {p0}, Landroid/widget/Button;->requestFocus()Z

    return-void
.end method

.method private final showHistoryOptionsDialog(Ljava/lang/String;)V
    .locals 3

    .line 567
    sget v0, Lcom/gunes/tv/R$string;->dialog_history_delete_one_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 568
    sget v1, Lcom/gunes/tv/R$string;->dialog_history_delete_all:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/ChannelSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 571
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 572
    sget v2, Lcom/gunes/tv/R$string;->dialog_history_options_title:I

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 573
    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 585
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 586
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static final showHistoryOptionsDialog$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    const-string v0, "<unused var>"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_1

    const/4 p1, 0x1

    if-eq p3, p1, :cond_0

    return-void

    .line 580
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/SearchHistoryManager;->clearHistory()V

    .line 581
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips()V

    return-void

    .line 576
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getHistoryManager()Lcom/gunes/tv/SearchHistoryManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/gunes/tv/SearchHistoryManager;->removeSearch(Ljava/lang/String;)V

    .line 577
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupHistoryChips()V

    return-void
.end method

.method private final showKeyPreviewBubble(Landroid/view/View;Ljava/lang/String;)V
    .locals 8

    .line 1326
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1328
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1331
    :catch_0
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/16 v2, 0x38

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-int v2, v2

    .line 1335
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1336
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1337
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x1

    .line 1338
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1339
    sget-object v6, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v6, v0}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, v1

    float-to-int v6, v6

    .line 1340
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1342
    check-cast v4, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0x14

    int-to-float v4, v4

    mul-float/2addr v4, v1

    .line 1343
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 1346
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1347
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41c00000    # 24.0f

    .line 1348
    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1349
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1350
    sget-object p2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p2, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p2, 0x11

    .line 1351
    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1352
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast p2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1357
    check-cast v6, Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1359
    new-instance p2, Landroid/widget/PopupWindow;

    .line 1360
    move-object v0, v3

    check-cast v0, Landroid/view/View;

    const/4 v6, 0x0

    .line 1359
    invoke-direct {p2, v0, v2, v2, v6}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 1365
    invoke-virtual {p2, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1366
    invoke-virtual {p2, v4}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1368
    iput-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    .line 1370
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v0, v2

    const/16 v4, 0xa

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v4, v4

    add-int/2addr v0, v4

    neg-int v0, v0

    .line 1371
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    sub-int/2addr v4, v2

    div-int/lit8 v4, v4, 0x2

    .line 1373
    invoke-virtual {p1, v6}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1374
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const v5, 0x3f9c28f6    # 1.22f

    .line 1375
    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1376
    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v5, 0x82

    .line 1377
    invoke-virtual {v2, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1378
    new-instance v5, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda26;

    invoke-direct {v5, p1}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda26;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1381
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1384
    :try_start_1
    invoke-virtual {p2, p1, v4, v0}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    const/high16 p1, 0x3f000000    # 0.5f

    .line 1386
    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 1387
    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    const/4 p1, 0x0

    .line 1388
    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    const/16 v0, 0x10

    int-to-float v0, v0

    mul-float/2addr v0, v1

    .line 1389
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 1391
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v2, 0x3f933333    # 1.15f

    .line 1392
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1393
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1394
    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1395
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v4, 0x8c

    .line 1396
    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1397
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda27;

    invoke-direct {v0, v3, v1, p2}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda27;-><init>(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1417
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void
.end method

.method private static final showKeyPreviewBubble$lambda$3(Landroid/view/View;)V
    .locals 2

    .line 1379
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

    .line 1398
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1399
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1400
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x50

    .line 1401
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1402
    new-instance v1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda18;-><init>(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1415
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final showKeyPreviewBubble$lambda$4$0(Landroid/widget/FrameLayout;FLandroid/widget/PopupWindow;)V
    .locals 2

    .line 1403
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v0, 0x0

    .line 1404
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/16 v0, -0xc

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 1405
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xdc

    .line 1406
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x15e

    .line 1407
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1408
    new-instance p1, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda13;

    invoke-direct {p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda13;-><init>(Landroid/widget/PopupWindow;)V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1413
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final showKeyPreviewBubble$lambda$4$0$0(Landroid/widget/PopupWindow;)V
    .locals 0

    .line 1410
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private final startVoiceSearch()V
    .locals 2

    .line 974
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 975
    :cond_0
    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 978
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->voicePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void

    .line 982
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->launchVoiceSearch()V

    return-void
.end method

.method private final switchKeyboardMode()V
    .locals 4

    .line 729
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardMode:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    sget-object v1, Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    if-ne v0, v1, :cond_0

    .line 730
    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;->SYMBOLS:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    goto :goto_0

    .line 732
    :cond_0
    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;->LETTERS:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    .line 729
    :goto_0
    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardMode:Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;

    .line 734
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->refreshKeyboardKeys()V

    .line 735
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardAdapter:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    if-nez v0, :cond_1

    const-string v0, "keyboardAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->notifyDataSetChanged()V

    .line 737
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyboardKeys:Ljava/util/ArrayList;

    check-cast v0, Ljava/util/List;

    .line 1694
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1695
    check-cast v2, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    .line 737
    invoke-virtual {v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getType()Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object v2

    sget-object v3, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->MODE_SWITCH:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, -0x1

    .line 738
    :goto_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v1}, Lcom/gunes/tv/ChannelSearchFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/ChannelSearchFragment;I)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final switchKeyboardMode$lambda$1(Lcom/gunes/tv/ChannelSearchFragment;I)V
    .locals 1

    .line 739
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 741
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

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

    .line 742
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V

    return-void
.end method

.method private final updateSearchDisplay()V
    .locals 4

    .line 1020
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1021
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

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

    .line 1022
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1023
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 1025
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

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

    .line 1026
    invoke-direct {p0, v0, v3}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final voicePermissionLauncher$lambda$0(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/Boolean;)V
    .locals 1

    const-string v0, "granted"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 111
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->launchVoiceSearch()V

    return-void

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getContext()Landroid/content/Context;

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
    .locals 4

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 154
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentWrapper:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    const-string v1, "contentWrapper"

    if-nez p1, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 156
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    .line 157
    iget-object v2, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentWrapper:Landroid/widget/FrameLayout;

    if-nez v2, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_1
    check-cast v2, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    .line 155
    invoke-static {p1, v2, v3}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    .line 160
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentWrapper:Landroid/widget/FrameLayout;

    if-nez p1, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 162
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupUI()V

    .line 163
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_3

    .line 165
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->currentQuery:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, v3}, Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V

    .line 167
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->applyInitialFocus()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p2, "inflater"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 123
    new-instance p3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p3, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    iput-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentWrapper:Landroid/widget/FrameLayout;

    .line 128
    check-cast p2, Landroid/view/ViewGroup;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    .line 129
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentWrapper:Landroid/widget/FrameLayout;

    const/4 p2, 0x0

    const-string p3, "contentWrapper"

    if-nez p1, :cond_0

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, p2

    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 130
    iget-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment;->contentWrapper:Landroid/widget/FrameLayout;

    if-nez p1, :cond_1

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object p2, p1

    :goto_0
    check-cast p2, Landroid/view/View;

    return-object p2
.end method

.method public onDestroyView()V
    .locals 3

    .line 141
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 143
    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->keyPreviewPopup:Landroid/widget/PopupWindow;

    .line 144
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/gunes/tv/VoiceSearchRecognizer;->destroy()V

    .line 145
    :cond_1
    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->voiceRecognizer:Lcom/gunes/tv/VoiceSearchRecognizer;

    .line 146
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment;->searchJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 147
    :cond_2
    iput-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    .line 148
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 135
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->setupUI()V

    .line 136
    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment;->applyInitialFocus()V

    return-void
.end method
