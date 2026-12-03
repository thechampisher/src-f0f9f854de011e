.class public final Lcom/gunes/tv/RadioListFragment;
.super Landroidx/fragment/app/Fragment;
.source "RadioListFragment.kt"

# interfaces
.implements Lcom/gunes/tv/IListFragment;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/RadioListFragment$Companion;,
        Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRadioListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RadioListFragment.kt\ncom/gunes/tv/RadioListFragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,975:1\n1563#2:976\n1634#2,3:977\n1056#2:980\n1011#2,2:982\n1056#2:984\n1761#2,3:985\n808#2,11:988\n295#2,2:999\n360#2,7:1001\n1374#2:1008\n1460#2,5:1009\n360#2,7:1014\n774#2:1021\n865#2,2:1022\n774#2:1024\n865#2,2:1025\n774#2:1027\n865#2,2:1028\n1563#2:1030\n1634#2,3:1031\n1563#2:1034\n1634#2,3:1035\n1617#2,9:1038\n1869#2:1047\n1870#2:1049\n1626#2:1050\n1617#2,9:1051\n1869#2:1060\n1870#2:1062\n1626#2:1063\n1491#2:1064\n1516#2,3:1065\n1519#2,3:1075\n1617#2,9:1078\n1869#2:1087\n1870#2:1089\n1626#2:1090\n360#2,7:1091\n1563#2:1098\n1634#2,3:1099\n774#2:1102\n865#2:1103\n1761#2,3:1104\n866#2:1107\n774#2:1108\n865#2,2:1109\n1056#2:1111\n360#2,7:1112\n360#2,3:1119\n1761#2,3:1122\n363#2,4:1125\n774#2:1129\n865#2,2:1130\n774#2:1132\n865#2,2:1133\n1#3:981\n1#3:1048\n1#3:1061\n1#3:1088\n382#4,7:1068\n*S KotlinDebug\n*F\n+ 1 RadioListFragment.kt\ncom/gunes/tv/RadioListFragment\n*L\n208#1:976\n208#1:977,3\n215#1:980\n233#1:982,2\n241#1:984\n433#1:985,3\n463#1:988,11\n464#1:999,2\n507#1:1001,7\n540#1:1008\n540#1:1009,5\n556#1:1014,7\n592#1:1021\n592#1:1022,2\n652#1:1024\n652#1:1025,2\n656#1:1027\n656#1:1028,2\n702#1:1030\n702#1:1031,3\n769#1:1034\n769#1:1035,3\n805#1:1038,9\n805#1:1047\n805#1:1049\n805#1:1050\n806#1:1051,9\n806#1:1060\n806#1:1062\n806#1:1063\n818#1:1064\n818#1:1065,3\n818#1:1075,3\n822#1:1078,9\n822#1:1087\n822#1:1089\n822#1:1090\n867#1:1091,7\n871#1:1098\n871#1:1099,3\n884#1:1102\n884#1:1103\n884#1:1104,3\n884#1:1107\n927#1:1108\n927#1:1109,2\n927#1:1111\n928#1:1112,7\n934#1:1119,3\n934#1:1122,3\n934#1:1125,4\n171#1:1129\n171#1:1130,2\n629#1:1132\n629#1:1133,2\n805#1:1048\n806#1:1061\n822#1:1088\n818#1:1068,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00d8\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0013\u0008\u0007\u0018\u0000 \u008f\u00012\u00020\u00012\u00020\u0002:\u0004\u008e\u0001\u008f\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010A\u001a\u00020B2\u0006\u0010C\u001a\u000203H\u0016J\u0012\u0010D\u001a\u00020B2\u0008\u0010E\u001a\u0004\u0018\u00010FH\u0016J\u0010\u0010G\u001a\u00020B2\u0006\u0010H\u001a\u00020FH\u0016J$\u0010I\u001a\u00020J2\u0006\u0010K\u001a\u00020L2\u0008\u0010M\u001a\u0004\u0018\u00010N2\u0008\u0010E\u001a\u0004\u0018\u00010FH\u0016J\u001a\u0010O\u001a\u00020B2\u0006\u0010P\u001a\u00020J2\u0008\u0010E\u001a\u0004\u0018\u00010FH\u0017J\u0008\u0010Q\u001a\u00020BH\u0002J$\u0010R\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u000c\u0010S\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010T\u001a\u00020\u0013H\u0002J \u0010U\u001a\u0002032\u0006\u0010V\u001a\u0002072\u0006\u0010W\u001a\u0002072\u0006\u0010X\u001a\u00020YH\u0002J\u001a\u0010Z\u001a\u00020B2\u0008\u0010P\u001a\u0004\u0018\u00010J2\u0006\u0010[\u001a\u000203H\u0002J\u0008\u0010\\\u001a\u00020BH\u0002J\u0008\u0010]\u001a\u00020BH\u0002J\u0008\u0010^\u001a\u00020BH\u0002J\u0010\u0010_\u001a\u00020B2\u0006\u0010`\u001a\u00020aH\u0016J\u0008\u0010b\u001a\u00020BH\u0002J\u0008\u0010c\u001a\u00020BH\u0002J\u0010\u0010d\u001a\u00020B2\u0006\u0010P\u001a\u00020JH\u0002J\u0008\u0010e\u001a\u00020BH\u0016J\u0010\u0010f\u001a\u00020B2\u0006\u0010g\u001a\u00020\u0013H\u0016J\u0010\u0010h\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u0016\u0010j\u001a\u0008\u0012\u0004\u0012\u00020k0\u00152\u0006\u0010i\u001a\u00020\u0016H\u0002J\n\u0010l\u001a\u0004\u0018\u00010mH\u0002J\u0018\u0010n\u001a\u00020B2\u0006\u0010o\u001a\u00020m2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u0010\u0010p\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u0008\u0010q\u001a\u00020BH\u0002J\u000e\u0010r\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u0010\u0010s\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u0008\u0010t\u001a\u00020BH\u0003J\u0008\u0010u\u001a\u00020BH\u0002J\u0008\u0010v\u001a\u00020BH\u0002J\u0016\u0010w\u001a\u00020B2\u000c\u0010S\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u0016\u0010x\u001a\u00020B2\u000c\u0010y\u001a\u0008\u0012\u0004\u0012\u00020z0\u0015H\u0002J\u0018\u0010{\u001a\u0002072\u0006\u0010|\u001a\u00020}2\u0006\u0010~\u001a\u000207H\u0002J\u0008\u0010\u007f\u001a\u00020BH\u0003J@\u0010\u0080\u0001\u001a\u00020B2\u000c\u0010S\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\'\u0010\u0081\u0001\u001a\"\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010+j\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u0001`-H\u0017J\u001d\u0010\u0082\u0001\u001a\u0008\u0012\u0004\u0012\u00020z0\u00152\u000c\u0010S\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u000f\u0010\u0083\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\t\u0010\u0084\u0001\u001a\u00020BH\u0002J\u0011\u0010\u0085\u0001\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u001a\u0010\u0086\u0001\u001a\u00020B2\u0006\u0010i\u001a\u00020\u00162\u0007\u0010\u0087\u0001\u001a\u000203H\u0002J\t\u0010\u0088\u0001\u001a\u00020BH\u0002J\t\u0010\u0089\u0001\u001a\u00020BH\u0002J\t\u0010\u008a\u0001\u001a\u00020BH\u0002J\u0012\u0010\u008b\u0001\u001a\u00020B2\u0007\u0010\u008c\u0001\u001a\u00020\u0013H\u0002J\t\u0010\u008d\u0001\u001a\u00020BH\u0016R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u00068BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R \u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u0014\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u001f\u001a\u00020 8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008#\u0010$\u001a\u0004\u0008!\u0010\"R\u001b\u0010%\u001a\u00020&8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008)\u0010$\u001a\u0004\u0008\'\u0010(R.\u0010*\u001a\"\u0012\u0004\u0012\u00020\u0013\u0012\u0006\u0012\u0004\u0018\u00010,0+j\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0006\u0012\u0004\u0018\u00010,`-X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010/\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u00101\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u000203X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000203X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00108\u001a\u000203X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u0013X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u000207X\u0082D\u00a2\u0006\u0002\n\u0000R.\u0010;\u001a\"\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010+j\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u0001`-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010<\u001a\u00020=8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008@\u0010$\u001a\u0004\u0008>\u0010?\u00a8\u0006\u0090\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/RadioListFragment;",
        "Landroidx/fragment/app/Fragment;",
        "Lcom/gunes/tv/IListFragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentChannelListBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentChannelListBinding;",
        "categoryAdapter",
        "Lcom/gunes/tv/CategoryAdapter;",
        "gridChannelAdapter",
        "Lcom/gunes/tv/ChannelAdapter;",
        "gridItemDecoration",
        "Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;",
        "itemTouchHelper",
        "Landroidx/recyclerview/widget/ItemTouchHelper;",
        "providerId",
        "",
        "allChannels",
        "",
        "Lcom/gunes/tv/Channel;",
        "getAllChannels$app_release",
        "()Ljava/util/List;",
        "setAllChannels$app_release",
        "(Ljava/util/List;)V",
        "favoriteChannels",
        "",
        "gson",
        "Lcom/google/gson/Gson;",
        "prefsManager",
        "Lcom/gunes/tv/CategoryPreferenceManager;",
        "getPrefsManager",
        "()Lcom/gunes/tv/CategoryPreferenceManager;",
        "prefsManager$delegate",
        "Lkotlin/Lazy;",
        "sortPrefs",
        "Landroid/content/SharedPreferences;",
        "getSortPrefs",
        "()Landroid/content/SharedPreferences;",
        "sortPrefs$delegate",
        "categoryScrollStates",
        "Ljava/util/HashMap;",
        "Landroid/os/Parcelable;",
        "Lkotlin/collections/HashMap;",
        "selectedCountry",
        "allCountries",
        "selectedCategory",
        "allCategories",
        "isGridMode",
        "",
        "isEditMode",
        "isReordering",
        "reorderPosition",
        "",
        "isMenuVisible",
        "RECENTLY_WATCHED_KEY",
        "MAX_RECENT_CHANNELS",
        "customHeaders",
        "playerViewModel",
        "Lcom/gunes/tv/PlayerViewModel;",
        "getPlayerViewModel",
        "()Lcom/gunes/tv/PlayerViewModel;",
        "playerViewModel$delegate",
        "onHiddenChanged",
        "",
        "hidden",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onSaveInstanceState",
        "outState",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onViewCreated",
        "view",
        "saveCurrentSortOrder",
        "applySavedSortOrder",
        "channels",
        "categoryName",
        "handleGridKey",
        "currentPos",
        "keyCode",
        "event",
        "Landroid/view/KeyEvent;",
        "updateViewStyle",
        "isActive",
        "setupScrollListener",
        "hideMenu",
        "showMenu",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "setupTopMenu",
        "toggleEditMode",
        "setupFocusEffect",
        "showLoading",
        "showError",
        "message",
        "handleChannelLongClick",
        "channel",
        "managedUserListChannelActions",
        "Lcom/gunes/tv/ChannelActionMenuExtra;",
        "currentManagedUserM3uProvider",
        "Lcom/gunes/tv/Provider$M3u8;",
        "removeChannelFromManagedUserList",
        "provider",
        "startReordering",
        "stopReordering",
        "buildRadioPlayerChannelList",
        "handleChannelClick",
        "setupCategoryAdapter",
        "showCategorySelectionDialog",
        "filterChannels",
        "switchToGridMode",
        "switchToCategoryMode",
        "categories",
        "Lcom/gunes/tv/Category;",
        "calculateBestSpanCount",
        "context",
        "Landroid/content/Context;",
        "columnWidthDp",
        "loadChannels",
        "updateChannels",
        "headers",
        "groupChannelsByCategory",
        "loadFavoriteChannels",
        "saveFavoriteChannels",
        "saveRecentlyWatched",
        "toggleFavoriteChannel",
        "isFavorite",
        "updateFavoriteChannels",
        "saveHorizontalScrollPositions",
        "restoreHorizontalScrollPositions",
        "findAndFocusChannel",
        "channelId",
        "onDestroyView",
        "GridSpacingItemDecoration",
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

.field private static final ARG_PROVIDER_ID:Ljava/lang/String; = "provider_id"

.field public static final Companion:Lcom/gunes/tv/RadioListFragment$Companion;


# instance fields
.field private final MAX_RECENT_CHANNELS:I

.field private final RECENTLY_WATCHED_KEY:Ljava/lang/String;

.field private _binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

.field private allCategories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private allChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private allCountries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

.field private final categoryScrollStates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field private customHeaders:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private favoriteChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

.field private gridItemDecoration:Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;

.field private final gson:Lcom/google/gson/Gson;

.field private isEditMode:Z

.field private isGridMode:Z

.field private isMenuVisible:Z

.field private isReordering:Z

.field private itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

.field private final playerViewModel$delegate:Lkotlin/Lazy;

.field private final prefsManager$delegate:Lkotlin/Lazy;

.field private providerId:Ljava/lang/String;

.field private reorderPosition:I

.field private selectedCategory:Ljava/lang/String;

.field private selectedCountry:Ljava/lang/String;

.field private final sortPrefs$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$3C5qUOlPyuoFZ7cWvGZnO4HEs4M(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->setupTopMenu$lambda$1(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3hNCJxvynJl6aGakG8UzI-Zc3mY(Lcom/gunes/tv/RadioListFragment;)Landroid/content/SharedPreferences;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RadioListFragment;->sortPrefs_delegate$lambda$0(Lcom/gunes/tv/RadioListFragment;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6v5YvgMIr696CBiTBtu8PRv6ZaQ(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->showCategorySelectionDialog$lambda$2(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7HZhk9Aa0yNoYX-bg0OVz_jFiyc(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->managedUserListChannelActions$lambda$0(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8rPSat9_H3pkmSeSSbtmE5GQOkM(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RadioListFragment;->restoreHorizontalScrollPositions$lambda$0(Lcom/gunes/tv/RadioListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9IWv88wzNzHFwA-s6TI1G1WycB0(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->showCategorySelectionDialog$lambda$3(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9c3-zwCByNPDlmh-Caa9MTtq5jA(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->setupCategoryAdapter$lambda$3(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CdFo41xuo0FXPZPfC0KND0bVGns(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RadioListFragment;->prefsManager_delegate$lambda$0(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ChmfkKIsF-S0PxhI7kJDLJ-av7c(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->showCategorySelectionDialog$lambda$5(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$CoI6ENJucLXmI9EjxfqUzVKF8qs(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->switchToGridMode$lambda$3(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Dxt_vb9zrPL6fNgqfyZZU4QkbJM(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RadioListFragment;->hideMenu$lambda$0(Lcom/gunes/tv/RadioListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Gvu7lKhrz6FLQBC_gbSxd7cNF0c(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->onHiddenChanged$lambda$0$0(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HrAIPTqCCgaYQORIKWr2HidHvpA(Lcom/gunes/tv/RadioListFragment;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->findAndFocusChannel$lambda$3(Lcom/gunes/tv/RadioListFragment;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HyVi2k2pMelAVMxAuAHl9KmrH-Q(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->saveRecentlyWatched$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Qum7xGxiJ0FHmFB-c7QjBF7uWsI(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->setupTopMenu$lambda$2(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SBZeR3ywm2jF5eiHuoy-2vVPajw(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->switchToGridMode$lambda$1(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TCfoq8ml3tV6pam-x7AzktsBZjA(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->setupCategoryAdapter$lambda$1(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UDRxrRP8GLqP_E0p45TPYbnsZlE(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RadioListFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/RadioListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZE9YYZvplDnrjk22s-azreYDugo(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->showCategorySelectionDialog$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$crtcgnVhrXWB8lJuV0EoshoEcOw(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->handleChannelLongClick$lambda$1(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hPP1Se4Nj5a7SFQ41oYvjIoNomM(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->setupFocusEffect$lambda$0(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$i7qYnbIwsrUm838Tv8x2ITuoH84(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->switchToGridMode$lambda$2(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iEBP1UUZkFuTPH_-FDVMKCnIwHk(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->setupTopMenu$lambda$0(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iOiCDLws87tOR5L8eAQOtZuGQME(Lcom/gunes/tv/RadioListFragment;IILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/RadioListFragment;->switchToGridMode$lambda$4(Lcom/gunes/tv/RadioListFragment;IILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$j3pEFlNUrzWSMIWeVbd4VECALaU(Lcom/gunes/tv/RadioListFragment;ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->findAndFocusChannel$lambda$5(Lcom/gunes/tv/RadioListFragment;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k_MMu17WQV8s-tCNqCTxts65DQU(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/RadioListFragment;->onViewCreated$lambda$1(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$nW5vVwO7dAPQiDLSecTrXeuMXfI(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->showCategorySelectionDialog$lambda$4(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oV3yNVNNsTYKOU_a2j3Rhm3T90Q(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->setupCategoryAdapter$lambda$2(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sBcjJAumwjZp1PNZU2LUSmy3srE(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RadioListFragment;->playerViewModel_delegate$lambda$0(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xFUsCvCcIBLtqOccEOKVEQOqn-k(Ljava/lang/String;Lcom/gunes/tv/RadioListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/RadioListFragment;->showCategorySelectionDialog$lambda$1(Ljava/lang/String;Lcom/gunes/tv/RadioListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zl8_81KNZAt333urNSlp5taucNg(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RadioListFragment;->setupCategoryAdapter$lambda$0(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/RadioListFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/RadioListFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/RadioListFragment;->Companion:Lcom/gunes/tv/RadioListFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/RadioListFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 48
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    .line 51
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gson:Lcom/google/gson/Gson;

    .line 53
    new-instance v0, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->prefsManager$delegate:Lkotlin/Lazy;

    .line 56
    new-instance v0, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->sortPrefs$delegate:Lkotlin/Lazy;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->categoryScrollStates:Ljava/util/HashMap;

    .line 63
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allCountries:Ljava/util/List;

    .line 66
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allCategories:Ljava/util/List;

    const/4 v0, -0x1

    .line 73
    iput v0, p0, Lcom/gunes/tv/RadioListFragment;->reorderPosition:I

    const/4 v0, 0x1

    .line 76
    iput-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isMenuVisible:Z

    .line 78
    const-string/jumbo v0, "recently_watched_radios"

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->RECENTLY_WATCHED_KEY:Ljava/lang/String;

    const/16 v0, 0x14

    .line 79
    iput v0, p0, Lcom/gunes/tv/RadioListFragment;->MAX_RECENT_CHANNELS:I

    .line 82
    new-instance v0, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$filterChannels(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    return-void
.end method

.method public static final synthetic access$getBinding(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/databinding/FragmentChannelListBinding;
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getGridChannelAdapter$p(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/ChannelAdapter;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    return-object p0
.end method

.method public static final synthetic access$getProviderId$p(Lcom/gunes/tv/RadioListFragment;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$hideMenu(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->hideMenu()V

    return-void
.end method

.method public static final synthetic access$isEditMode$p(Lcom/gunes/tv/RadioListFragment;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    return p0
.end method

.method public static final synthetic access$isGridMode$p(Lcom/gunes/tv/RadioListFragment;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    return p0
.end method

.method public static final synthetic access$isMenuVisible$p(Lcom/gunes/tv/RadioListFragment;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/gunes/tv/RadioListFragment;->isMenuVisible:Z

    return p0
.end method

.method public static final synthetic access$isReordering$p(Lcom/gunes/tv/RadioListFragment;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/gunes/tv/RadioListFragment;->isReordering:Z

    return p0
.end method

.method public static final synthetic access$saveCurrentSortOrder(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->saveCurrentSortOrder()V

    return-void
.end method

.method public static final synthetic access$setSelectedCategory$p(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$showMenu(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->showMenu()V

    return-void
.end method

.method public static final synthetic access$stopReordering(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->stopReordering()V

    return-void
.end method

.method public static final synthetic access$toggleEditMode(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->toggleEditMode()V

    return-void
.end method

.method private final applySavedSortOrder(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 215
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getSortPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "order_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    check-cast p1, Ljava/lang/Iterable;

    .line 980
    new-instance p2, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$$inlined$sortedBy$1;

    invoke-direct {p2}, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$$inlined$sortedBy$1;-><init>()V

    check-cast p2, Ljava/util/Comparator;

    invoke-static {p1, p2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 218
    :cond_0
    :try_start_0
    new-instance v0, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$type$1;

    invoke-direct {v0}, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$type$1;-><init>()V

    invoke-virtual {v0}, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    .line 219
    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, p2, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "fromJson(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/util/List;

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 222
    move-object v2, p1

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v2

    .line 224
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 225
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/Channel;

    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_3
    move-object v5, v1

    :goto_1
    check-cast v5, Lcom/gunes/tv/Channel;

    if-eqz v5, :cond_1

    .line 227
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v5, v3}, Lcom/gunes/tv/Channel;->setP(I)V

    .line 228
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 229
    invoke-interface {v2, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 982
    :cond_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v1, 0x1

    if-le p2, v1, :cond_5

    new-instance p2, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$$inlined$sortBy$1;

    invoke-direct {p2}, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$$inlined$sortBy$1;-><init>()V

    check-cast p2, Ljava/util/Comparator;

    invoke-static {v2, p2}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 234
    :cond_5
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/Channel;

    .line 235
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/Channel;->setP(I)V

    .line 236
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 239
    :cond_6
    check-cast v0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 241
    :catch_0
    check-cast p1, Ljava/lang/Iterable;

    .line 984
    new-instance p2, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$$inlined$sortedBy$2;

    invoke-direct {p2}, Lcom/gunes/tv/RadioListFragment$applySavedSortOrder$$inlined$sortedBy$2;-><init>()V

    check-cast p2, Ljava/util/Comparator;

    invoke-static {p1, p2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final buildRadioPlayerChannelList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 539
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->groupChannelsByCategory(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1008
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1009
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1010
    check-cast v2, Lcom/gunes/tv/Category;

    .line 540
    invoke-virtual {v2}, Lcom/gunes/tv/Category;->getChannels()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1011
    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_0

    .line 1013
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 1008
    check-cast v1, Ljava/util/Collection;

    .line 541
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    :cond_1
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private final calculateBestSpanCount(Landroid/content/Context;I)I
    .locals 1

    .line 774
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 775
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, p1

    int-to-float p1, p2

    div-float/2addr v0, p1

    float-to-int p1, v0

    const/4 p2, 0x2

    if-ge p1, p2, :cond_0

    return p2

    :cond_0
    return p1
.end method

.method private final currentManagedUserM3uProvider()Lcom/gunes/tv/Provider$M3u8;
    .locals 7

    .line 460
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    return-object v2

    .line 461
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    if-nez v1, :cond_2

    return-object v2

    .line 462
    :cond_2
    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 988
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 997
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lcom/gunes/tv/Provider$M3u8;

    if-eqz v6, :cond_3

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 998
    :cond_4
    check-cast v4, Ljava/util/List;

    .line 463
    check-cast v4, Ljava/lang/Iterable;

    .line 999
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/Provider$M3u8;

    .line 464
    invoke-virtual {v5}, Lcom/gunes/tv/Provider$M3u8;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_2

    :cond_6
    move-object v4, v2

    :goto_2
    check-cast v4, Lcom/gunes/tv/Provider$M3u8;

    if-nez v4, :cond_7

    return-object v2

    .line 465
    :cond_7
    check-cast v0, Landroid/content/Context;

    invoke-static {v0, v4}, Lcom/gunes/tv/UserM3uListManagerKt;->isManagedUserM3uProvider(Landroid/content/Context;Lcom/gunes/tv/Provider$M3u8;)Z

    move-result v0

    if-eqz v0, :cond_8

    return-object v4

    :cond_8
    return-object v2
.end method

.method private final filterChannels()V
    .locals 5

    .line 649
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    .line 651
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCountry:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 652
    check-cast v0, Ljava/lang/Iterable;

    .line 1024
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1025
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/Channel;

    .line 652
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/gunes/tv/RadioListFragment;->selectedCountry:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1025
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1026
    :cond_1
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    .line 655
    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 656
    check-cast v0, Ljava/lang/Iterable;

    .line 1027
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1028
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/Channel;

    .line 656
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4

    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4

    const-string v4, "Di\u011fer"

    :cond_4
    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1028
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1029
    :cond_5
    check-cast v1, Ljava/util/List;

    .line 658
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    const-string v2, "Favori Kanallar"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 659
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->switchToGridMode(Ljava/util/List;)V

    goto :goto_2

    .line 661
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1, v0}, Lcom/gunes/tv/RadioListFragment;->applySavedSortOrder(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 662
    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->switchToGridMode(Ljava/util/List;)V

    goto :goto_2

    .line 665
    :cond_7
    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->groupChannelsByCategory(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 666
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 667
    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 668
    new-instance v2, Lcom/gunes/tv/Category;

    const-string v3, "Favori Radyolar"

    iget-object v4, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/Category;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 670
    :cond_8
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 671
    invoke-direct {p0, v1}, Lcom/gunes/tv/RadioListFragment;->switchToCategoryMode(Ljava/util/List;)V

    .line 674
    :goto_2
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    goto :goto_3

    :cond_9
    const/4 v1, 0x0

    :goto_3
    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/RadioListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 675
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-nez v0, :cond_a

    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    if-eqz v0, :cond_a

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->toggleEditMode()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_a
    return-void

    :catch_0
    move-exception v0

    .line 678
    const-string v1, "Filter Error"

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "RadioListFragment"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final findAndFocusChannel(Ljava/lang/String;)V
    .locals 7

    .line 925
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 926
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eqz v0, :cond_6

    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz v3, :cond_6

    .line 927
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 1108
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1109
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/Channel;

    .line 927
    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2

    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2

    const-string v6, "Di\u011fer"

    :cond_2
    iget-object v5, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1109
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1110
    :cond_3
    check-cast v3, Ljava/util/List;

    .line 1108
    check-cast v3, Ljava/lang/Iterable;

    .line 1111
    new-instance v0, Lcom/gunes/tv/RadioListFragment$findAndFocusChannel$$inlined$sortedBy$1;

    invoke-direct {v0}, Lcom/gunes/tv/RadioListFragment$findAndFocusChannel$$inlined$sortedBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v3, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 1113
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1114
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 928
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    move v1, v2

    :goto_2
    if-eq v1, v2, :cond_c

    .line 930
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 931
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/RadioListFragment;I)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_6
    if-nez v0, :cond_c

    .line 933
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-eqz v0, :cond_c

    if-nez v0, :cond_7

    .line 934
    const-string v0, "categoryAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_7
    invoke-virtual {v0}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v0

    .line 1120
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1121
    check-cast v3, Lcom/gunes/tv/Category;

    .line 934
    invoke-virtual {v3}, Lcom/gunes/tv/Category;->getChannels()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 1122
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_8

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_4

    .line 1123
    :cond_8
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 934
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_5

    :cond_a
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_b
    move v1, v2

    :goto_5
    if-eq v1, v2, :cond_c

    .line 936
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 937
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v1, p1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/RadioListFragment;ILjava/lang/String;)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_c
    :goto_6
    return-void
.end method

.method private static final findAndFocusChannel$lambda$3(Lcom/gunes/tv/RadioListFragment;I)V
    .locals 0

    .line 931
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final findAndFocusChannel$lambda$5(Lcom/gunes/tv/RadioListFragment;ILjava/lang/String;)V
    .locals 0

    .line 938
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    .line 939
    invoke-virtual {p0, p2}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->focusChannel(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 940
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    :cond_1
    return-void
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/PlayerViewModel;

    return-object v0
.end method

.method private final getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->prefsManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/CategoryPreferenceManager;

    return-object v0
.end method

.method private final getSortPrefs()Landroid/content/SharedPreferences;
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->sortPrefs$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/SharedPreferences;

    return-object v0
.end method

.method private final groupChannelsByCategory(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;"
        }
    .end annotation

    .line 818
    check-cast p1, Ljava/lang/Iterable;

    .line 1064
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 1065
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1066
    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/Channel;

    .line 818
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    const-string v3, "Di\u011fer"

    .line 1068
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    .line 1067
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 1071
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1067
    :cond_1
    check-cast v2, Ljava/util/List;

    .line 1075
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 819
    :cond_2
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 820
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    if-nez v2, :cond_3

    const-string v2, ""

    :cond_3
    const-string/jumbo v3, "radio_channel"

    invoke-virtual {v1, p1, v2, v3}, Lcom/gunes/tv/CategoryPreferenceManager;->sortCategories(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 822
    check-cast p1, Ljava/lang/Iterable;

    .line 1078
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1087
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1086
    check-cast v2, Ljava/lang/String;

    .line 823
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_5

    .line 825
    invoke-direct {p0, v3, v2}, Lcom/gunes/tv/RadioListFragment;->applySavedSortOrder(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 826
    new-instance v4, Lcom/gunes/tv/Category;

    invoke-direct {v4, v2, v3}, Lcom/gunes/tv/Category;-><init>(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_2

    :cond_5
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_4

    .line 1086
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1090
    :cond_6
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private final handleChannelClick(Lcom/gunes/tv/Channel;)V
    .locals 11

    .line 545
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isReordering:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->stopReordering()V

    return-void

    .line 546
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->startReordering(Lcom/gunes/tv/Channel;)V

    return-void

    .line 548
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_3

    return-void

    .line 549
    :cond_3
    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->saveRecentlyWatched(Lcom/gunes/tv/Channel;)V

    .line 551
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getStream_type()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "youtube"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    .line 552
    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/MainActivity;->fetchAndPlayYouTubeLiveStream(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 554
    :cond_5
    :goto_1
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v3, v4}, Lcom/gunes/tv/MainActivityNotificationKt;->showPlaybackNotification(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->buildRadioPlayerChannelList()Ljava/util/List;

    move-result-object v0

    .line 1015
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1016
    check-cast v5, Lcom/gunes/tv/Channel;

    .line 556
    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_7
    move v4, v6

    :goto_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-eq v1, v6, :cond_8

    goto :goto_4

    :cond_8
    move-object p1, v2

    :goto_4
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 557
    :cond_9
    new-instance v5, Lcom/gunes/tv/ChannelGenerator;

    new-instance p1, Ljava/util/ArrayList;

    check-cast v0, Ljava/util/Collection;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    check-cast p1, Ljava/util/List;

    invoke-direct {v5, p1, v3}, Lcom/gunes/tv/ChannelGenerator;-><init>(Ljava/util/List;I)V

    .line 559
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v4

    iget-object v6, p0, Lcom/gunes/tv/RadioListFragment;->customHeaders:Ljava/util/HashMap;

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lcom/gunes/tv/PlayerViewModel;->load$default(Lcom/gunes/tv/PlayerViewModel;Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;ILjava/lang/Object;)V

    .line 561
    sget-object p1, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    const/4 v0, 0x1

    invoke-static {p1, v2, v0, v2}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstance$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object p1

    .line 562
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const/high16 v1, 0x10a0000

    const v3, 0x10a0001

    .line 563
    invoke-virtual {v0, v1, v3, v1, v3}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 564
    move-object v1, p0

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 565
    sget v1, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 566
    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 567
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final handleChannelLongClick(Lcom/gunes/tv/Channel;)V
    .locals 10

    .line 431
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v0, :cond_0

    goto :goto_2

    .line 432
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    if-nez v0, :cond_4

    .line 433
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 985
    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    :goto_0
    move v7, v2

    goto :goto_1

    .line 986
    :cond_2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/Channel;

    .line 433
    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    .line 434
    :goto_1
    move-object v3, p0

    check-cast v3, Landroidx/fragment/app/Fragment;

    .line 437
    iget-object v6, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    .line 434
    new-instance v8, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda19;

    invoke-direct {v8, p0, p1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)V

    .line 442
    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->managedUserListChannelActions(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v9

    .line 434
    const-string/jumbo v5, "radio"

    move-object v4, p1

    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/ChannelActionMenuKt;->showLiveChannelActionMenu(Landroidx/fragment/app/Fragment;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Ljava/util/List;)V

    return-void

    :cond_4
    move-object v4, p1

    .line 447
    invoke-direct {p0, v4}, Lcom/gunes/tv/RadioListFragment;->startReordering(Lcom/gunes/tv/Channel;)V

    :cond_5
    :goto_2
    return-void
.end method

.method private static final handleChannelLongClick$lambda$1(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    .line 440
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V

    .line 441
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final handleGridKey(IILandroid/view/KeyEvent;)Z
    .locals 3

    .line 247
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isReordering:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz v0, :cond_3

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_1

    .line 251
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p3

    iget-object p3, p3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p3

    const-string v0, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Landroidx/recyclerview/widget/GridLayoutManager;

    .line 252
    invoke-virtual {p3}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result p3

    .line 253
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, 0x4

    if-eq p2, v2, :cond_3

    const/16 v1, 0x42

    const/4 v2, 0x1

    if-eq p2, v1, :cond_2

    packed-switch p2, :pswitch_data_0

    const/4 p2, -0x1

    goto :goto_0

    :pswitch_0
    add-int/lit8 p2, p1, 0x1

    goto :goto_0

    :pswitch_1
    add-int/lit8 p2, p1, -0x1

    goto :goto_0

    :pswitch_2
    add-int p2, p1, p3

    goto :goto_0

    :pswitch_3
    sub-int p2, p1, p3

    :goto_0
    if-ltz p2, :cond_1

    .line 268
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p3

    if-ge p2, p3, :cond_1

    .line 269
    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/ChannelAdapter;->moveItem(II)V

    .line 270
    iput p2, p0, Lcom/gunes/tv/RadioListFragment;->reorderPosition:I

    .line 271
    invoke-virtual {v0, p2}, Lcom/gunes/tv/ChannelAdapter;->setDragPosition(I)V

    .line 273
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_1
    return v2

    .line 262
    :cond_2
    :pswitch_4
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->stopReordering()V

    return v2

    :cond_3
    :goto_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method private final hideMenu()V
    .locals 2

    .line 328
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->topMenuContainer:Landroid/widget/HorizontalScrollView;

    new-instance v1, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 333
    iput-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isMenuVisible:Z

    return-void
.end method

.method private static final hideMenu$lambda$0(Lcom/gunes/tv/RadioListFragment;)V
    .locals 2

    .line 329
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->topMenuContainer:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 330
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->topMenuContainer:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    neg-float v0, v0

    const/high16 v1, 0x42700000    # 60.0f

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 331
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    check-cast v0, Landroid/animation/TimeInterpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private final loadChannels()V
    .locals 6

    .line 782
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 783
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    instance-of v2, v1, Lcom/gunes/tv/MainActivity;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_3

    .line 784
    invoke-virtual {v1}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/Provider;

    invoke-virtual {v5}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v3, v4

    :cond_2
    check-cast v3, Lcom/gunes/tv/Provider;

    :cond_3
    if-eqz v3, :cond_4

    .line 785
    invoke-static {v1, v3}, Lcom/gunes/tv/MainActivityChannelFetchKt;->fetchChannels(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;)V

    :cond_4
    return-void
.end method

.method private final loadFavoriteChannels()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 832
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 833
    const-string v1, "global_radio_favorites"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 834
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 837
    :try_start_0
    new-instance v2, Lcom/gunes/tv/RadioListFragment$loadFavoriteChannels$type$1;

    invoke-direct {v2}, Lcom/gunes/tv/RadioListFragment$loadFavoriteChannels$type$1;-><init>()V

    invoke-virtual {v2}, Lcom/gunes/tv/RadioListFragment$loadFavoriteChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    .line 838
    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v3, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 839
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 842
    :catch_0
    :cond_0
    iput-object v1, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    return-object v1
.end method

.method private final managedUserListChannelActions(Lcom/gunes/tv/Channel;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelActionMenuExtra;",
            ">;"
        }
    .end annotation

    .line 451
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->currentManagedUserM3uProvider()Lcom/gunes/tv/Provider$M3u8;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 453
    :cond_0
    new-instance v1, Lcom/gunes/tv/ChannelActionMenuExtra;

    sget v2, Lcom/gunes/tv/R$string;->channel_action_remove_from_user_list:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 452
    new-instance v3, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v0, p1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)V

    .line 453
    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/ChannelActionMenuExtra;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    .line 452
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private static final managedUserListChannelActions$lambda$0(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    .line 454
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->removeChannelFromManagedUserList(Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)V

    .line 455
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onHiddenChanged$lambda$0$0(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->findAndFocusChannel(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/RadioListFragment;)V
    .locals 5

    .line 171
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 1129
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1130
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/Channel;

    .line 172
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    const-string v4, "Di\u011fer"

    .line 173
    :cond_1
    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1130
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1131
    :cond_2
    check-cast v1, Ljava/util/List;

    .line 175
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1, v0}, Lcom/gunes/tv/RadioListFragment;->applySavedSortOrder(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 177
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 178
    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->switchToGridMode(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-void

    :catch_0
    move-exception p0

    .line 181
    const-string v0, "Grid Restore Error"

    check-cast p0, Ljava/lang/Throwable;

    const-string v1, "RadioListFragment"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static final onViewCreated$lambda$1(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 188
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_1

    const/16 p1, 0x13

    if-ne p2, p1, :cond_1

    .line 190
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    instance-of p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p2, :cond_0

    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 191
    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p1

    if-nez p1, :cond_1

    .line 192
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->showMenu()V

    .line 193
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButton;->requestFocus()Z

    const/4 p0, 0x1

    return p0

    :cond_1
    return p3
.end method

.method private static final playerViewModel_delegate$lambda$0(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 83
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.gunes.tv.MainActivity"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/gunes/tv/MainActivity;

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method private static final prefsManager_delegate$lambda$0(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 2

    .line 53
    new-instance v0, Lcom/gunes/tv/CategoryPreferenceManager;

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lcom/gunes/tv/CategoryPreferenceManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private final removeChannelFromManagedUserList(Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)V
    .locals 9

    .line 472
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v2, v0

    if-nez v2, :cond_1

    return-void

    .line 474
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/RadioListFragment$removeChannelFromManagedUserList$1;

    const/4 v7, 0x0

    move-object v6, p0

    move-object v5, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/RadioListFragment$removeChannelFromManagedUserList$1;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/RadioListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final restoreHorizontalScrollPositions()V
    .locals 2

    .line 906
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    goto :goto_0

    .line 907
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private static final restoreHorizontalScrollPositions$lambda$0(Lcom/gunes/tv/RadioListFragment;)V
    .locals 6

    .line 908
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    goto/16 :goto_2

    .line 909
    :cond_1
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    .line 910
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    const/4 v3, -0x1

    if-eq v1, v3, :cond_6

    if-ne v0, v3, :cond_2

    goto :goto_2

    :cond_2
    if-gt v1, v0, :cond_6

    :goto_1
    if-ltz v1, :cond_5

    .line 913
    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    const-string v4, "categoryAdapter"

    if-nez v3, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_3
    invoke-virtual {v3}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    if-ge v1, v3, :cond_5

    .line 914
    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->categoryScrollStates:Ljava/util/HashMap;

    iget-object v5, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-nez v5, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_4
    invoke-virtual {v5}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Category;

    invoke-virtual {v4}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Parcelable;

    if-eqz v3, :cond_5

    .line 916
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 917
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz v4, :cond_5

    sget v5, Lcom/gunes/tv/R$id;->channel_recycler_view:I

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4, v3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    :cond_5
    if-eq v1, v0, :cond_6

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    return-void
.end method

.method private final saveCurrentSortOrder()V
    .locals 5

    .line 205
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_1

    .line 207
    :cond_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v0

    .line 208
    check-cast v0, Ljava/lang/Iterable;

    .line 976
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 977
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 978
    check-cast v2, Lcom/gunes/tv/Channel;

    .line 208
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    .line 978
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 979
    :cond_1
    check-cast v1, Ljava/util/List;

    .line 210
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 211
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getSortPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "order_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    :goto_1
    return-void
.end method

.method private final saveFavoriteChannels()V
    .locals 3

    .line 847
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 848
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->gson:Lcom/google/gson/Gson;

    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "global_radio_favorites"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final saveHorizontalScrollPositions()V
    .locals 7

    .line 888
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 889
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_2

    goto/16 :goto_4

    .line 890
    :cond_2
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    .line 891
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    const/4 v3, -0x1

    if-eq v1, v3, :cond_9

    if-ne v0, v3, :cond_3

    goto/16 :goto_4

    :cond_3
    if-gt v1, v0, :cond_9

    .line 894
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v3

    instance-of v4, v3, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    if-eqz v4, :cond_4

    check-cast v3, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    goto :goto_2

    :cond_4
    move-object v3, v2

    :goto_2
    if-eqz v3, :cond_8

    .line 896
    iget-object v3, v3, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->itemView:Landroid/view/View;

    sget v4, Lcom/gunes/tv/R$id;->channel_recycler_view:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_5

    .line 897
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v3

    goto :goto_3

    :cond_5
    move-object v3, v2

    :goto_3
    if-ltz v1, :cond_8

    .line 898
    iget-object v4, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    const-string v5, "categoryAdapter"

    if-nez v4, :cond_6

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_6
    invoke-virtual {v4}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    if-ge v1, v4, :cond_8

    .line 899
    iget-object v4, p0, Lcom/gunes/tv/RadioListFragment;->categoryScrollStates:Ljava/util/HashMap;

    check-cast v4, Ljava/util/Map;

    iget-object v6, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-nez v6, :cond_7

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v2

    :cond_7
    invoke-virtual {v6}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/Category;

    invoke-virtual {v5}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    if-eq v1, v0, :cond_9

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_9
    :goto_4
    return-void
.end method

.method private final saveRecentlyWatched(Lcom/gunes/tv/Channel;)V
    .locals 5

    .line 853
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched_radios"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 854
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->RECENTLY_WATCHED_KEY:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 856
    :try_start_0
    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->gson:Lcom/google/gson/Gson;

    new-instance v4, Lcom/gunes/tv/RadioListFragment$saveRecentlyWatched$list$1;

    invoke-direct {v4}, Lcom/gunes/tv/RadioListFragment$saveRecentlyWatched$list$1;-><init>()V

    invoke-virtual {v4}, Lcom/gunes/tv/RadioListFragment$saveRecentlyWatched$list$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "fromJson(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    check-cast v1, Ljava/util/List;

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 857
    :catch_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 859
    :goto_1
    new-instance v3, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda23;

    invoke-direct {v3, p1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 860
    invoke-interface {v1, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 861
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->RECENTLY_WATCHED_KEY:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->gson:Lcom/google/gson/Gson;

    check-cast v1, Ljava/lang/Iterable;

    iget v3, p0, Lcom/gunes/tv/RadioListFragment;->MAX_RECENT_CHANNELS:I

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static final saveRecentlyWatched$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 859
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final setupCategoryAdapter()V
    .locals 11

    .line 573
    new-instance v0, Lcom/gunes/tv/CategoryAdapter;

    .line 574
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 575
    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->categoryScrollStates:Ljava/util/HashMap;

    check-cast v2, Ljava/util/Map;

    .line 573
    new-instance v3, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    new-instance v4, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    new-instance v5, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda10;

    invoke-direct {v5, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    new-instance v6, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda12;

    invoke-direct {v6, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    const/16 v9, 0xc0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/CategoryAdapter;-><init>(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    return-void
.end method

.method private static final setupCategoryAdapter$lambda$0(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 576
    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->handleChannelClick(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$1(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 577
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$2(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 578
    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->handleChannelLongClick(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$3(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "catName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 580
    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    .line 581
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 582
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    .line 583
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupFocusEffect(Landroid/view/View;)V
    .locals 1

    .line 398
    new-instance v0, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method private static final setupFocusEffect$lambda$0(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;Z)V
    .locals 5

    .line 399
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/gunes/tv/R$id;->btn_category_filter:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    .line 400
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    sget v4, Lcom/gunes/tv/R$id;->btn_sort:I

    if-ne v1, v4, :cond_1

    move v2, v3

    :cond_1
    if-eqz v0, :cond_2

    .line 402
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-eqz v0, :cond_2

    move v0, v3

    goto :goto_1

    :cond_2
    move v0, p2

    :goto_1
    if-eqz v2, :cond_3

    .line 403
    iget-boolean v1, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    move v3, v0

    .line 405
    :goto_2
    invoke-direct {p0, p1, v3}, Lcom/gunes/tv/RadioListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 406
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const v0, 0x3f8ccccd    # 1.1f

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_4

    move v2, v0

    goto :goto_3

    :cond_4
    move v2, v1

    :goto_3
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p2, :cond_5

    goto :goto_4

    :cond_5
    move v0, v1

    :goto_4
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz p2, :cond_6

    .line 407
    iget-boolean p1, p0, Lcom/gunes/tv/RadioListFragment;->isMenuVisible:Z

    if-nez p1, :cond_6

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->showMenu()V

    :cond_6
    return-void
.end method

.method private final setupScrollListener()V
    .locals 2

    .line 311
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method private final setupTopMenu()V
    .locals 2

    .line 351
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    new-instance v1, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    new-instance v1, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 364
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    new-instance v1, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    const-string v1, "btnOpenSearch"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->setupFocusEffect(Landroid/view/View;)V

    .line 367
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    const-string v1, "btnCategoryFilter"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->setupFocusEffect(Landroid/view/View;)V

    .line 368
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    const-string v1, "btnSort"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/gunes/tv/RadioListFragment;->setupFocusEffect(Landroid/view/View;)V

    .line 370
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/RadioListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 371
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/RadioListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void
.end method

.method private static final setupTopMenu$lambda$0(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V
    .locals 6

    .line 352
    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment;->Companion:Lcom/gunes/tv/ChannelSearchFragment$Companion;

    const/4 v4, 0x6

    const/4 v5, 0x0

    const-string/jumbo v1, "radio"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/ChannelSearchFragment$Companion;->newInstance$default(Lcom/gunes/tv/ChannelSearchFragment$Companion;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Lcom/gunes/tv/ChannelSearchFragment;

    move-result-object p1

    .line 353
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const/high16 v1, 0x10a0000

    const v2, 0x10a0001

    .line 354
    invoke-virtual {v0, v1, v2, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 355
    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 356
    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const/4 p1, 0x0

    .line 357
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 358
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private static final setupTopMenu$lambda$1(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V
    .locals 0

    .line 361
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->showCategorySelectionDialog()V

    return-void
.end method

.method private static final setupTopMenu$lambda$2(Lcom/gunes/tv/RadioListFragment;Landroid/view/View;)V
    .locals 0

    .line 364
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->toggleEditMode()V

    return-void
.end method

.method private final showCategorySelectionDialog()V
    .locals 11

    .line 588
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allCategories:Ljava/util/List;

    .line 589
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 591
    :cond_0
    sget v1, Lcom/gunes/tv/R$string;->ui_show_all:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 592
    check-cast v0, Ljava/lang/Iterable;

    .line 1021
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1022
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 592
    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "T\u00fcm\u00fcn\u00fc G\u00f6ster"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1022
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1023
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 593
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v0

    iget-object v3, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    if-nez v3, :cond_3

    const-string v3, ""

    :cond_3
    const-string/jumbo v4, "radio_channel"

    invoke-virtual {v0, v2, v3, v4}, Lcom/gunes/tv/CategoryPreferenceManager;->sortCategories(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    const/4 v0, 0x0

    .line 594
    invoke-interface {v3, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 596
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$layout;->dialog_category_sort:I

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 597
    sget v2, Lcom/gunes/tv/R$id;->recycler_categories:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    .line 598
    sget v2, Lcom/gunes/tv/R$id;->btn_close_dialog:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/Button;

    .line 600
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    const-string v2, "create(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 602
    new-instance v10, Landroidx/recyclerview/widget/ItemTouchHelper;

    new-instance v2, Lcom/gunes/tv/RadioListFragment$showCategorySelectionDialog$itemTouchHelper$1;

    invoke-direct {v2}, Lcom/gunes/tv/RadioListFragment$showCategorySelectionDialog$itemTouchHelper$1;-><init>()V

    check-cast v2, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;

    invoke-direct {v10, v2}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    .line 615
    new-instance v2, Lcom/gunes/tv/CategorySortAdapter;

    new-instance v4, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda14;

    invoke-direct {v4, v1, p0, v0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda14;-><init>(Ljava/lang/String;Lcom/gunes/tv/RadioListFragment;Landroidx/appcompat/app/AlertDialog;)V

    new-instance v5, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda15;

    invoke-direct {v5, p0, v1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)V

    new-instance v6, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda16;

    invoke-direct {v6, v10}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda16;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper;)V

    new-instance v7, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda17;

    invoke-direct {v7, v8}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda17;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/CategorySortAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 640
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v8, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 641
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v8, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 642
    invoke-virtual {v10, v8}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 643
    new-instance v1, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda18;

    invoke-direct {v1, v0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda18;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v9, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 644
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showCategorySelectionDialog$lambda$1(Ljava/lang/String;Lcom/gunes/tv/RadioListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "selected"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 618
    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "T\u00fcm\u00fcn\u00fc G\u00f6ster"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 622
    :cond_0
    iput-object p3, p1, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    .line 623
    invoke-direct {p1}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p0, p3}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 619
    iput-object p0, p1, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    .line 620
    invoke-direct {p1}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    sget p3, Lcom/gunes/tv/R$string;->ui_categories:I

    invoke-virtual {p1, p3}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p0, p3}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 625
    :goto_1
    invoke-direct {p1}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    .line 626
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 627
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$2(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 4

    const-string v0, "newList"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 629
    check-cast p2, Ljava/lang/Iterable;

    .line 1132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1133
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 629
    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "T\u00fcm\u00fcn\u00fc G\u00f6ster"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1133
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1134
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 630
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    if-nez p2, :cond_2

    const-string p2, ""

    :cond_2
    const-string/jumbo v1, "radio_channel"

    invoke-virtual {p1, v0, p2, v1}, Lcom/gunes/tv/CategoryPreferenceManager;->saveCategoryOrder(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    .line 632
    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$3(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vh"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 633
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;->startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$4(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 1

    .line 635
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    .line 636
    new-instance v0, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda0;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 637
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 636
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final showCategorySelectionDialog$lambda$5(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 643
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private final showMenu()V
    .locals 3

    .line 337
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->topMenuContainer:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 338
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    check-cast v1, Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v0, 0x1

    .line 339
    iput-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isMenuVisible:Z

    return-void
.end method

.method private static final sortPrefs_delegate$lambda$0(Lcom/gunes/tv/RadioListFragment;)Landroid/content/SharedPreferences;
    .locals 2

    .line 57
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v0, "radio_sort_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private final startReordering(Lcom/gunes/tv/Channel;)V
    .locals 6

    .line 505
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isReordering:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 507
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v0

    .line 1002
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1003
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 507
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v4

    :goto_1
    iput v2, p0, Lcom/gunes/tv/RadioListFragment;->reorderPosition:I

    if-eq v2, v4, :cond_3

    const/4 p1, 0x1

    .line 510
    iput-boolean p1, p0, Lcom/gunes/tv/RadioListFragment;->isReordering:Z

    .line 511
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v0, p0, Lcom/gunes/tv/RadioListFragment;->reorderPosition:I

    invoke-virtual {p1, v0}, Lcom/gunes/tv/ChannelAdapter;->setDragPosition(I)V

    .line 512
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v0, p0, Lcom/gunes/tv/RadioListFragment;->reorderPosition:I

    invoke-virtual {p1, v0}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(I)V

    .line 514
    iget-boolean p1, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    if-nez p1, :cond_3

    .line 515
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_reorder_use_direction_keys:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_2
    return-void
.end method

.method private final stopReordering()V
    .locals 4

    .line 521
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isReordering:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    .line 522
    iput-boolean v1, p0, Lcom/gunes/tv/RadioListFragment;->isReordering:Z

    .line 523
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getDragPosition()I

    move-result v0

    .line 524
    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Lcom/gunes/tv/ChannelAdapter;->setDragPosition(I)V

    if-eq v0, v3, :cond_0

    .line 525
    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(I)V

    .line 527
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->saveCurrentSortOrder()V

    .line 529
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    const-string v2, "Favori Kanallar"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    const-string v2, "Favoriler"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 530
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 531
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 532
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->saveFavoriteChannels()V

    .line 533
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->toast_favorite_sort_updated:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void
.end method

.method private final switchToCategoryMode(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;)V"
        }
    .end annotation

    .line 754
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    .line 755
    iget-boolean v1, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    const-string v2, "categoryAdapter"

    const/4 v3, 0x0

    if-nez v1, :cond_1

    instance-of v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-nez v1, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_0
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 758
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 759
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-nez v1, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_2
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 760
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridItemDecoration:Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;

    if-eqz v0, :cond_3

    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 761
    :catch_0
    :cond_3
    iput-object v3, p0, Lcom/gunes/tv/RadioListFragment;->gridItemDecoration:Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;

    .line 763
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_4
    const/4 v0, 0x0

    .line 764
    iput-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    .line 765
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    .line 768
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-eqz v0, :cond_8

    if-nez v0, :cond_6

    .line 769
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    move-object v3, v0

    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 1034
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1035
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1036
    check-cast v2, Lcom/gunes/tv/Channel;

    .line 769
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    .line 1036
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1037
    :cond_7
    check-cast v1, Ljava/util/List;

    .line 1034
    check-cast v1, Ljava/lang/Iterable;

    .line 769
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v3, p1, v0}, Lcom/gunes/tv/CategoryAdapter;->updateCategories(Ljava/util/List;Ljava/util/Set;)V

    :cond_8
    return-void
.end method

.method private final switchToGridMode(Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    .line 683
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 686
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x8c

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/RadioListFragment;->calculateBestSpanCount(Landroid/content/Context;I)I

    move-result v0

    .line 687
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 689
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->gridItemDecoration:Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;

    if-eqz v1, :cond_1

    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 690
    :catch_0
    :cond_1
    new-instance v1, Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;

    const/16 v2, 0x8

    const/4 v3, 0x1

    invoke-direct {v1, v0, v2, v3}, Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;-><init>(IIZ)V

    iput-object v1, p0, Lcom/gunes/tv/RadioListFragment;->gridItemDecoration:Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;

    .line 691
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->gridItemDecoration:Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 693
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v0, :cond_2

    .line 694
    new-instance v4, Lcom/gunes/tv/ChannelAdapter;

    .line 695
    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v5

    .line 694
    new-instance v6, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda26;

    invoke-direct {v6, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    new-instance v7, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda27;

    invoke-direct {v7, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    new-instance v8, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda28;

    invoke-direct {v8, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    new-instance v10, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda29;

    invoke-direct {v10, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda29;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    const/16 v12, 0x50

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v4, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_4

    .line 702
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 1030
    new-instance v2, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1031
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1032
    check-cast v4, Lcom/gunes/tv/Channel;

    .line 702
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    .line 1032
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1033
    :cond_3
    check-cast v2, Ljava/util/List;

    .line 1030
    check-cast v2, Ljava/lang/Iterable;

    .line 702
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    .line 705
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 708
    new-instance p1, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    .line 745
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    if-eqz v0, :cond_5

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 746
    :cond_5
    new-instance v0, Landroidx/recyclerview/widget/ItemTouchHelper;

    check-cast p1, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    .line 747
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 749
    iput-boolean v3, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    .line 750
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    :cond_6
    :goto_2
    return-void
.end method

.method private static final switchToGridMode$lambda$1(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 696
    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->handleChannelClick(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final switchToGridMode$lambda$2(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 697
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/RadioListFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final switchToGridMode$lambda$3(Lcom/gunes/tv/RadioListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 698
    invoke-direct {p0, p1}, Lcom/gunes/tv/RadioListFragment;->handleChannelLongClick(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final switchToGridMode$lambda$4(Lcom/gunes/tv/RadioListFragment;IILandroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 699
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/RadioListFragment;->handleGridKey(IILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private final toggleEditMode()V
    .locals 3

    .line 375
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 380
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    xor-int/lit8 v2, v0, 0x1

    iput-boolean v2, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    if-nez v0, :cond_1

    .line 383
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    sget v1, Lcom/gunes/tv/R$string;->ui_done:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 384
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_check:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/button/MaterialButton;->setIconResource(I)V

    .line 385
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$string;->toast_edit_mode_radio_instruction:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 387
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->saveCurrentSortOrder()V

    .line 388
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    sget v2, Lcom/gunes/tv/R$string;->ui_d_zenle:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 389
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    sget v2, Lcom/gunes/tv/R$drawable;->ic_sort:I

    invoke-virtual {v0, v2}, Lcom/google/android/material/button/MaterialButton;->setIconResource(I)V

    .line 390
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->stopReordering()V

    .line 391
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->toast_sort_saved:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 394
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    check-cast v0, Landroid/view/View;

    iget-boolean v1, p0, Lcom/gunes/tv/RadioListFragment;->isEditMode:Z

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/RadioListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void

    .line 376
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$string;->toast_select_category_to_edit:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/RadioListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V
    .locals 7

    .line 865
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 866
    :goto_0
    iget-boolean v1, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->saveHorizontalScrollPositions()V

    .line 867
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    .line 1092
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1093
    check-cast v4, Lcom/gunes/tv/Channel;

    .line 867
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    move v3, v5

    :goto_2
    if-eqz p2, :cond_4

    if-ne v3, v5, :cond_4

    .line 868
    iget-object p2, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    invoke-interface {p2, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_3

    :cond_4
    if-nez p2, :cond_5

    if-eq v3, v5, :cond_5

    .line 869
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 870
    :cond_5
    :goto_3
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->saveFavoriteChannels()V

    .line 871
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 1098
    new-instance p2, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 1099
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1100
    check-cast v1, Lcom/gunes/tv/Channel;

    .line 871
    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    .line 1100
    invoke-interface {p2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1101
    :cond_6
    check-cast p2, Ljava/util/List;

    .line 1098
    check-cast p2, Ljava/lang/Iterable;

    .line 871
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 872
    iget-boolean p2, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-eqz p2, :cond_a

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz v1, :cond_a

    if-eqz v1, :cond_9

    if-eqz v1, :cond_7

    .line 873
    invoke-virtual {v1}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object p2

    if-nez p2, :cond_8

    :cond_7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    :cond_8
    invoke-virtual {v1, p2, p1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    .line 874
    :cond_9
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    goto :goto_5

    :cond_a
    if-nez p2, :cond_b

    .line 875
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-eqz p1, :cond_b

    .line 876
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    :cond_b
    :goto_5
    if-eqz v0, :cond_c

    .line 878
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 879
    :cond_c
    iget-boolean p1, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-nez p1, :cond_d

    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->restoreHorizontalScrollPositions()V

    :cond_d
    return-void
.end method

.method private final updateFavoriteChannels()V
    .locals 8

    .line 883
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->loadFavoriteChannels()Ljava/util/List;

    move-result-object v0

    .line 884
    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 1102
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1103
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 884
    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    .line 1104
    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_1

    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 1105
    :cond_1
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/Channel;

    .line 884
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1103
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1107
    :cond_3
    check-cast v2, Ljava/util/List;

    .line 1102
    check-cast v2, Ljava/util/Collection;

    .line 884
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->favoriteChannels:Ljava/util/List;

    return-void
.end method

.method private final updateViewStyle(Landroid/view/View;Z)V
    .locals 4

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 281
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 283
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v2, "category_action_active_bg"

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 284
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v2, "category_action_inactive_bg"

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 285
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v2, "category_action_text"

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 301
    :cond_1
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v1

    if-eqz p2, :cond_2

    move v2, v1

    goto :goto_0

    .line 302
    :cond_2
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v2

    .line 303
    :goto_0
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 304
    instance-of v2, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz v2, :cond_7

    .line 305
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    sget-object p2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p2, v0}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    :goto_1
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/material/button/MaterialButton;->setStrokeColor(Landroid/content/res/ColorStateList;)V

    return-void

    .line 288
    :cond_4
    :goto_2
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->categoryActionActiveBackground(Landroid/content/Context;)I

    move-result v1

    .line 289
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/AppColors;->categoryActionInactiveBackground(Landroid/content/Context;)I

    move-result v2

    .line 290
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3, v0}, Lcom/gunes/tv/AppColors;->categoryActionText(Landroid/content/Context;)I

    move-result v0

    if-eqz p2, :cond_5

    goto :goto_3

    :cond_5
    move v1, v2

    .line 292
    :goto_3
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 293
    instance-of p2, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz p2, :cond_6

    .line 294
    move-object p2, p1

    check-cast p2, Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p2, v0}, Lcom/google/android/material/button/MaterialButton;->setTextColor(I)V

    .line 295
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/google/android/material/button/MaterialButton;->setIconTint(Landroid/content/res/ColorStateList;)V

    .line 297
    :cond_6
    instance-of p2, p1, Landroid/widget/ImageButton;

    if-eqz p2, :cond_7

    .line 298
    check-cast p1, Landroid/widget/ImageButton;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_7
    :goto_4
    return-void
.end method


# virtual methods
.method public final getAllChannels$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    return-object v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 343
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 344
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->isAdded()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    iget-boolean p1, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 346
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 100
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 101
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    const-string v1, "provider_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->providerId:Ljava/lang/String;

    :cond_0
    if-eqz p1, :cond_1

    .line 105
    const-string v0, "isGridMode"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    .line 106
    const-string/jumbo v0, "selectedCategory"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    .line 107
    const-string/jumbo v0, "selectedCountry"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCountry:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 122
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    .line 123
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 948
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 949
    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    .line 950
    iput-object v0, p0, Lcom/gunes/tv/RadioListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 2

    .line 87
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_0

    .line 89
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerViewModel;->getLastPlayedChannelId()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/RadioListFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 113
    const-string v0, "isGridMode"

    iget-boolean v1, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 114
    const-string/jumbo v0, "selectedCategory"

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    const-string/jumbo v0, "selectedCountry"

    iget-object v1, p0, Lcom/gunes/tv/RadioListFragment;->selectedCountry:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 3

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 129
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->loadFavoriteChannels()Ljava/util/List;

    .line 130
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->setupCategoryAdapter()V

    .line 131
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->setupTopMenu()V

    .line 132
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->setupScrollListener()V

    .line 134
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 136
    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/RadioListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/RadioListFragment$onViewCreated$1;

    invoke-direct {v2, p0}, Lcom/gunes/tv/RadioListFragment$onViewCreated$1;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    check-cast v2, Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {v0, v1, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 162
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->selectedCountry:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 163
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    .line 166
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->loadChannels()V

    if-eqz p2, :cond_2

    .line 168
    iget-boolean p2, p0, Lcom/gunes/tv/RadioListFragment;->isGridMode:Z

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/gunes/tv/RadioListFragment;->selectedCategory:Ljava/lang/String;

    if-eqz p2, :cond_2

    .line 169
    new-instance p2, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda20;

    invoke-direct {p2, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 186
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p2, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda21;

    invoke-direct {p2, p0}, Lcom/gunes/tv/RadioListFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/RadioListFragment;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public final setAllChannels$app_release(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    return-void
.end method

.method public showError(Ljava/lang/String;)V
    .locals 2

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 421
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 422
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 423
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 424
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 425
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 426
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorTextView:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 427
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    return-void
.end method

.method public showLoading()V
    .locals 2

    .line 412
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 413
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 414
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 415
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 416
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 417
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    return-void
.end method

.method public bridge showRefreshIndicator(Z)V
    .locals 0

    .line 34
    invoke-super {p0, p1}, Lcom/gunes/tv/IListFragment;->showRefreshIndicator(Z)V

    return-void
.end method

.method public bridge triggerEpgRefreshIfPossible(Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-super {p0, p1}, Lcom/gunes/tv/IListFragment;->triggerEpgRefreshIfPossible(Ljava/lang/String;)V

    return-void
.end method

.method public updateChannels(Ljava/util/List;Ljava/util/HashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 791
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 792
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 793
    const-string p1, "Radyo bulunamad\u0131."

    invoke-virtual {p0, p1}, Lcom/gunes/tv/RadioListFragment;->showError(Ljava/lang/String;)V

    return-void

    .line 797
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 798
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 799
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 800
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 802
    iput-object p2, p0, Lcom/gunes/tv/RadioListFragment;->customHeaders:Ljava/util/HashMap;

    .line 803
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    .line 805
    check-cast p1, Ljava/lang/Iterable;

    .line 1038
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/Collection;

    .line 1047
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1046
    check-cast v0, Lcom/gunes/tv/Channel;

    .line 805
    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "Di\u011fer"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    move-object v1, v0

    :cond_3
    if-eqz v1, :cond_2

    .line 1046
    invoke-interface {p2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1050
    :cond_4
    check-cast p2, Ljava/util/List;

    .line 1038
    check-cast p2, Ljava/lang/Iterable;

    .line 805
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->allCountries:Ljava/util/List;

    .line 806
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 1051
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/Collection;

    .line 1060
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1059
    check-cast v0, Lcom/gunes/tv/Channel;

    .line 806
    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_2

    :cond_6
    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_5

    .line 1059
    invoke-interface {p2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1063
    :cond_7
    check-cast p2, Ljava/util/List;

    .line 1051
    check-cast p2, Ljava/lang/Iterable;

    .line 806
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment;->allCategories:Ljava/util/List;

    .line 808
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment;->allChannels:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 809
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p2, p1}, Lcom/google/android/material/button/MaterialButton;->setEnabled(Z)V

    .line 810
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p2, p1}, Lcom/google/android/material/button/MaterialButton;->setEnabled(Z)V

    .line 811
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 813
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->updateFavoriteChannels()V

    .line 814
    invoke-direct {p0}, Lcom/gunes/tv/RadioListFragment;->filterChannels()V

    return-void
.end method

.method public bridge updateEpgUrl(Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-super {p0, p1}, Lcom/gunes/tv/IListFragment;->updateEpgUrl(Ljava/lang/String;)V

    return-void
.end method
