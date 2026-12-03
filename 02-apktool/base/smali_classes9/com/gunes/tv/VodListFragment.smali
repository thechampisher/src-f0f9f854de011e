.class public final Lcom/gunes/tv/VodListFragment;
.super Landroidx/fragment/app/Fragment;
.source "VodListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodListFragment$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1566:1\n1374#2:1567\n1460#2,2:1568\n1617#2,9:1570\n1869#2:1579\n1870#2:1582\n1626#2:1583\n1462#2,3:1584\n3301#2,4:1587\n1761#2,3:1591\n3305#2,6:1594\n1056#2:1600\n1617#2,9:1601\n1869#2:1610\n1870#2:1612\n1626#2:1613\n827#2:1614\n855#2,2:1615\n827#2:1617\n855#2,2:1618\n1869#2,2:1620\n360#2,7:1622\n827#2:1629\n855#2,2:1630\n827#2:1632\n855#2,2:1633\n1#3:1580\n1#3:1581\n1#3:1611\n*S KotlinDebug\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodListFragment\n*L\n550#1:1567\n550#1:1568,2\n556#1:1570,9\n556#1:1579\n556#1:1582\n556#1:1583\n550#1:1584,3\n563#1:1587,4\n564#1:1591,3\n563#1:1594,6\n566#1:1600\n574#1:1601,9\n574#1:1610\n574#1:1612\n574#1:1613\n696#1:1614\n696#1:1615,2\n770#1:1617\n770#1:1618,2\n1227#1:1620,2\n1309#1:1622,7\n737#1:1629\n737#1:1630,2\n811#1:1632\n811#1:1633,2\n556#1:1581\n574#1:1611\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b0\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008R\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00a0\u00012\u00020\u0001:\u0002\u00a0\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010C\u001a\u00020D2\u0008\u0010E\u001a\u0004\u0018\u00010FH\u0016J$\u0010G\u001a\u00020H2\u0006\u0010I\u001a\u00020J2\u0008\u0010K\u001a\u0004\u0018\u00010L2\u0008\u0010E\u001a\u0004\u0018\u00010FH\u0016J\u001a\u0010M\u001a\u00020D2\u0006\u0010N\u001a\u00020H2\u0008\u0010E\u001a\u0004\u0018\u00010FH\u0016J\u0008\u0010O\u001a\u00020DH\u0016J\u0010\u0010P\u001a\u00020D2\u0006\u0010Q\u001a\u00020&H\u0016J\u0012\u0010R\u001a\u00020D2\u0008\u0008\u0002\u0010S\u001a\u00020 H\u0002J\u001c\u0010T\u001a\u00020D2\u0012\u0010U\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;H\u0002J\u0008\u0010V\u001a\u00020DH\u0002J\u0008\u0010W\u001a\u00020DH\u0002J\u0008\u0010X\u001a\u00020DH\u0002J\u0010\u0010Y\u001a\u00020D2\u0006\u0010Z\u001a\u00020 H\u0002J\u0008\u0010[\u001a\u00020DH\u0002J\u001a\u0010\\\u001a\u00020D2\u0008\u0010N\u001a\u0004\u0018\u00010H2\u0006\u0010]\u001a\u00020&H\u0002J\u0008\u0010^\u001a\u00020DH\u0002J\u0008\u0010_\u001a\u00020DH\u0002J\u0008\u0010`\u001a\u00020DH\u0002J\u0008\u0010a\u001a\u00020DH\u0002J\u0008\u0010b\u001a\u00020DH\u0002J\u0010\u0010c\u001a\u00020D2\u0006\u0010d\u001a\u00020 H\u0002J\u0010\u0010e\u001a\u00020 2\u0006\u0010d\u001a\u00020 H\u0002J&\u0010f\u001a\u0008\u0012\u0004\u0012\u00020-0,2\u0006\u0010d\u001a\u00020 2\u0008\u0008\u0002\u0010g\u001a\u00020\nH\u0082@\u00a2\u0006\u0002\u0010hJ\u001c\u0010i\u001a\u0008\u0012\u0004\u0012\u00020-0,2\u0006\u0010d\u001a\u00020 H\u0082@\u00a2\u0006\u0002\u0010jJ\u0010\u0010k\u001a\u00020D2\u0006\u0010l\u001a\u00020-H\u0002J\u0010\u0010m\u001a\u00020D2\u0006\u0010n\u001a\u00020-H\u0002J\u0010\u0010o\u001a\u00020D2\u0006\u0010n\u001a\u00020-H\u0002J\u001e\u0010p\u001a\u0008\u0012\u0004\u0012\u00020 0,2\u000e\u0010q\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010 0,H\u0002J\u001e\u0010r\u001a\u0008\u0012\u0004\u0012\u00020 0,2\u000e\u0010s\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010 0,H\u0002J\u0010\u0010t\u001a\u00020&2\u0006\u0010u\u001a\u00020 H\u0002J\u0008\u0010v\u001a\u00020 H\u0002J\u0008\u0010w\u001a\u00020DH\u0002J\u0008\u0010x\u001a\u00020DH\u0002J\u0016\u0010y\u001a\u00020D2\u000c\u0010z\u001a\u0008\u0012\u0004\u0012\u00020 0,H\u0002J\u0016\u0010{\u001a\u00020D2\u000c\u0010|\u001a\u0008\u0012\u0004\u0012\u00020 0,H\u0002J\u0010\u0010}\u001a\u00020D2\u0006\u0010d\u001a\u00020 H\u0002J\u0008\u0010~\u001a\u00020DH\u0002J\u0008\u0010\u007f\u001a\u00020DH\u0002J\t\u0010\u0080\u0001\u001a\u00020DH\u0002J\u0011\u0010\u0081\u0001\u001a\u00020D2\u0006\u0010N\u001a\u00020HH\u0002J\u0012\u0010\u0082\u0001\u001a\u00020D2\u0007\u0010\u0083\u0001\u001a\u00020 H\u0002J\t\u0010\u0084\u0001\u001a\u00020DH\u0002J\u0012\u0010\u0085\u0001\u001a\u00020D2\u0007\u0010\u0086\u0001\u001a\u00020 H\u0002J\t\u0010\u0087\u0001\u001a\u00020DH\u0002J\t\u0010\u0088\u0001\u001a\u00020DH\u0002J\t\u0010\u0089\u0001\u001a\u00020DH\u0002J\t\u0010\u008a\u0001\u001a\u00020DH\u0002J\u0012\u0010\u008b\u0001\u001a\u00020D2\u0007\u0010\u008c\u0001\u001a\u00020&H\u0002J\u001c\u0010\u008d\u0001\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;H\u0082@\u00a2\u0006\u0003\u0010\u008e\u0001J&\u0010\u008f\u0001\u001a\u00020D2\u0006\u0010S\u001a\u00020 2\u0013\u0010\u0090\u0001\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;H\u0002J0\u0010\u0091\u0001\u001a\u00020D2\u0013\u0010\u0092\u0001\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0*2\u0007\u0010\u0093\u0001\u001a\u00020 2\u0007\u0010\u0094\u0001\u001a\u00020\nH\u0002J\u0012\u0010\u0095\u0001\u001a\u00020D2\u0007\u0010\u0096\u0001\u001a\u00020&H\u0002J\u0012\u0010\u0097\u0001\u001a\u00020D2\u0007\u0010\u008c\u0001\u001a\u00020&H\u0002J\t\u0010\u0098\u0001\u001a\u00020DH\u0002J\t\u0010\u0099\u0001\u001a\u00020DH\u0002J\u0012\u0010\u009a\u0001\u001a\u00020&2\u0007\u0010\u0093\u0001\u001a\u00020 H\u0002J\u0012\u0010\u009b\u0001\u001a\u00020&2\u0007\u0010\u0093\u0001\u001a\u00020 H\u0002J\t\u0010\u009c\u0001\u001a\u00020DH\u0016J\u0013\u0010\u009d\u0001\u001a\u00020D2\u0008\u0010\u009e\u0001\u001a\u00030\u009f\u0001H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u001d\u0010\u000f\u001a\u0004\u0018\u00010\u00108BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0013\u0010\u0014\u001a\u0004\u0008\u0011\u0010\u0012R\u001d\u0010\u0015\u001a\u0004\u0018\u00010\u00168BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0019\u0010\u0014\u001a\u0004\u0008\u0017\u0010\u0018R\u001b\u0010\u001a\u001a\u00020\u001b8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001e\u0010\u0014\u001a\u0004\u0008\u001c\u0010\u001dR\u000e\u0010\u001f\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010)\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0006\u0012\u0004\u0018\u00010(0*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010+\u001a\u0014\u0012\u0004\u0012\u00020 \u0012\n\u0012\u0008\u0012\u0004\u0012\u00020-0,0*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000100X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000204X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000206X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u000208X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010:\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010<\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010=\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\nX\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010B\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00a1\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/VodListFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentVodListBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentVodListBinding;",
        "sourceId",
        "",
        "vodCategoryAdapter",
        "Lcom/gunes/tv/VodCategoryAdapter;",
        "vodGridAdapter",
        "Lcom/gunes/tv/VodGridAdapter;",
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
        "prefsManager",
        "Lcom/gunes/tv/CategoryPreferenceManager;",
        "getPrefsManager",
        "()Lcom/gunes/tv/CategoryPreferenceManager;",
        "prefsManager$delegate",
        "currentFilterType",
        "",
        "currentSortOrder",
        "selectedCategoryName",
        "selectedPlatformName",
        "authorizedHiddenCategoryName",
        "isDataLoaded",
        "",
        "recyclerViewState",
        "Landroid/os/Parcelable;",
        "categoryScrollStates",
        "",
        "categoryDataCache",
        "",
        "Lcom/gunes/tv/VodListSummary;",
        "categoryContentGeneration",
        "dataJob",
        "Lkotlinx/coroutines/Job;",
        "progressRefreshJob",
        "isBackgroundRefreshing",
        "mainHandler",
        "Landroid/os/Handler;",
        "refreshIndicatorMaxVisibleMs",
        "",
        "hideRefreshIndicatorRunnable",
        "Ljava/lang/Runnable;",
        "isMenuVisible",
        "progressMap",
        "",
        "pendingFocusStreamId",
        "pendingFocusCategoryName",
        "pendingFocusRetryCount",
        "isPendingFocusRestoreScheduled",
        "shouldRestoreFocusOnReturn",
        "maxPendingFocusRetries",
        "lastProgressDebugSignature",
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
        "onResume",
        "onHiddenChanged",
        "hidden",
        "forceRefreshProgress",
        "reason",
        "applyProgressMap",
        "newProgressMap",
        "setupBackPressHandler",
        "clearCategorySelection",
        "clearPlatformSelection",
        "selectPlatformAndRefresh",
        "platformName",
        "refreshAfterPlatformChange",
        "updateViewStyle",
        "isActive",
        "updateFilterButtonStyles",
        "setupScrollMenuBehavior",
        "hideMenu",
        "showMenu",
        "setupRecyclerViews",
        "selectCategoryAndLoad",
        "categoryName",
        "buildCategoryCacheKey",
        "fetchItemsForCategoryPreview",
        "limit",
        "(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchItemsForCategory",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "navigateToDetail",
        "vodItem",
        "handleVodLongClick",
        "item",
        "addToWatchlist",
        "cleanCategoryNames",
        "rawCategories",
        "cleanPlatformNames",
        "rawPlatforms",
        "isShowAllSelection",
        "value",
        "platformPreferenceKey",
        "observeCategories",
        "setupCategoryButton",
        "showCategorySelectionDialog",
        "categories",
        "showPlatformSelectionDialog",
        "platforms",
        "loadGridContent",
        "restoreScrollPosition",
        "setupSearchButton",
        "setupSortButton",
        "showSortMenu",
        "applySort",
        "sortType",
        "setupFilterButtons",
        "changeFilter",
        "type",
        "resetStateForNewFilter",
        "refreshDisplayedVodContent",
        "setupPlatformButton",
        "startBackgroundRefresh",
        "showError",
        "show",
        "loadProgressMap",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "logProgressDebugSnapshot",
        "currentMap",
        "putProgressForStreamFamily",
        "target",
        "streamId",
        "progress",
        "showLoading",
        "isLoading",
        "showRefreshIndicator",
        "saveScrollPosition",
        "restorePendingFocus",
        "isFocusOnPendingItem",
        "focusGridItem",
        "onDestroyView",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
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

.field private static final ARG_INITIAL_FILTER_TYPE:Ljava/lang/String; = "initial_filter_type"

.field private static final ARG_SOURCE_ID:Ljava/lang/String; = "source_id"

.field public static final Companion:Lcom/gunes/tv/VodListFragment$Companion;


# instance fields
.field private _binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

.field private authorizedHiddenCategoryName:Ljava/lang/String;

.field private categoryContentGeneration:I

.field private final categoryDataCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;>;"
        }
    .end annotation
.end field

.field private final categoryScrollStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field private currentFilterType:Ljava/lang/String;

.field private currentSortOrder:Ljava/lang/String;

.field private dataJob:Lkotlinx/coroutines/Job;

.field private final hideRefreshIndicatorRunnable:Ljava/lang/Runnable;

.field private isBackgroundRefreshing:Z

.field private isDataLoaded:Z

.field private isMenuVisible:Z

.field private isPendingFocusRestoreScheduled:Z

.field private lastProgressDebugSignature:Ljava/lang/String;

.field private final mainActivity$delegate:Lkotlin/Lazy;

.field private final mainHandler:Landroid/os/Handler;

.field private final maxPendingFocusRetries:I

.field private pendingFocusCategoryName:Ljava/lang/String;

.field private pendingFocusRetryCount:I

.field private pendingFocusStreamId:Ljava/lang/String;

.field private final prefsManager$delegate:Lkotlin/Lazy;

.field private progressMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private progressRefreshJob:Lkotlinx/coroutines/Job;

.field private recyclerViewState:Landroid/os/Parcelable;

.field private final refreshIndicatorMaxVisibleMs:J

.field private selectedCategoryName:Ljava/lang/String;

.field private selectedPlatformName:Ljava/lang/String;

.field private shouldRestoreFocusOnReturn:Z

.field private sourceId:I

.field private vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

.field private final vodDao$delegate:Lkotlin/Lazy;

.field private vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;


# direct methods
.method public static synthetic $r8$lambda$--02Nj5MK-mWcnCMsZ-UVY23dg4(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$-2jfus0oewEkW7OkaRHvmjmHTJQ(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->showPlatformSelectionDialog$lambda$1(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$0f6vUyVfZ620b4AZa_FuWDn6WFE(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/MainActivity;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->mainActivity_delegate$lambda$0(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1gdYSbdtvnEP9cQnVmQ35N74bjo(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->setupCategoryButton$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$5WCF6pxpA0XMrRvslgTURp8qq2Y(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showPlatformSelectionDialog$lambda$5(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5jvg5f_FPWdilbZ6gcUPPHIzs3E(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$5(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6yUth7lFtHxdNGnZNPNMzbPeJwE(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->onResume$lambda$0(Lcom/gunes/tv/VodListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8B8cJgq8nRqk6JcvEQ1LhGBhM8Y(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->vodDao_delegate$lambda$0(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8ULigm-3I3DnFLhKcnJcfDiJKTk(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$2$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9uTYysh9yimkt2rtBsP9GtGe1yg(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->applyProgressMap$lambda$0(Lcom/gunes/tv/VodListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$B6qKRxL0veD3DXNWDtsStBaOgp0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$3$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BIaBJYnRAc8QJ0hWoZlH9ONBuTE(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->setupSortButton$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$GMbdXExaBKJQJgC1cJYUhajTnrU(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->setupPlatformButton$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$Gywd3eR4X99Gk0N3vIZRaGsGQDU(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupSortButton$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HFSayK3sJJKJq1sfjXcQhhveFqs(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupSearchButton$lambda$0$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HbqrS34r-2tnfuMgCkngmlhoM1Y(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$3(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OgsaLd575ksr9X58OJRfmjaQuLE(Lcom/gunes/tv/VodListFragment;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->focusGridItem$lambda$1(Lcom/gunes/tv/VodListFragment;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$PiYkOL_wPvv14uKrrFNQWBhzcRs(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->selectCategoryAndLoad$lambda$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QRhrv48h3ysgw7jtPif3OkFwVzM(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showPlatformSelectionDialog$lambda$4(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QzG1EImfFLd9JuO3E7xDE7_uyMY(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SIVuGYA4pSrNIfsuKP9DB_ugq_E(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories$lambda$0(Lcom/gunes/tv/VodListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$T16D4p2FEKKN_W6BTmSzLYaLxQs(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showPlatformSelectionDialog$lambda$2(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$U8drpYrGZ3FJpI6Mf3-NTlPMKwg(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showCategorySelectionDialog$lambda$2(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WjBduw_sCDiSUpZuLrGYRsgisVQ(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->prefsManager_delegate$lambda$0(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XArhgaq_b83Dmq0myNc1fAXxRFQ(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showCategorySelectionDialog$lambda$4(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XdgeV27LcGIbbdcDVaziBCv-gfU(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showCategorySelectionDialog$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xnpj6HihA_RWvcd4wt4ddssfZwo(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->onHiddenChanged$lambda$0(Lcom/gunes/tv/VodListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xs5Hilx2ioVkL9lb4sDiS3d2-qU(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupCategoryButton$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z0VFbo9CzY044le5xAHBuW3J-6c(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupFilterButtons$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_m7HYB_eXWO6mCRFL1t5W90eE0g(Lcom/gunes/tv/VodListFragment;Landroid/view/MenuItem;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showSortMenu$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$c7PC9Xgjwatmym8IITl16uc9qeU(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$1(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dx1wI-i9KBT6rG4ZHMOnUN98Y64(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->showCategorySelectionDialog$lambda$1(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ehWpO9RHZdp1LI43gXAThj-nV0c(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->restorePendingFocus$lambda$0(Lcom/gunes/tv/VodListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fGs5p9hpyAJZzCOF1NmQ5ltDfgA(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupPlatformButton$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gzavP8tJfKFfbJForTvDucYOcCI(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodListFragment;->handleVodLongClick$lambda$0(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hsBk5KHKAiIi6L5B--2DFytTKLI(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupFilterButtons$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iB7EmgKd06wDGfu_Chpv1eWduZo(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showPlatformSelectionDialog$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$iRtl-kzBW7nMFvCYzwg9xxb1yQw(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment;->hideRefreshIndicatorRunnable$lambda$0(Lcom/gunes/tv/VodListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k-aiBFnYupuy-Hy40nPlBKCsWHk(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showCategorySelectionDialog$lambda$3(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mMtDMcUbcWFqueVE41-0MzGSgkk(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showPlatformSelectionDialog$lambda$3(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$n-JVkX07nc7uRNZW0pPu5_rR7Hg(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->setupSearchButton$lambda$0$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$sgZjf0tCOTKLZJODhufNmerNoLM(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$4(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tEc5eoTLPg0ycGFgajv7yeDQIuY(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->showCategorySelectionDialog$lambda$5(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ux3jobJU78tE2T290CyzGU_QEmE(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$6(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xzeHnzM8jEQVBhPnBrlCbXMlUqU(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews$lambda$2(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/VodListFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/VodListFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/VodListFragment;->Companion:Lcom/gunes/tv/VodListFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VodListFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, -0x1

    .line 55
    iput v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    .line 60
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->mainActivity$delegate:Lkotlin/Lazy;

    .line 61
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodDao$delegate:Lkotlin/Lazy;

    .line 63
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->prefsManager$delegate:Lkotlin/Lazy;

    .line 65
    const-string v0, "movie"

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    .line 66
    const-string v0, "date_desc"

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    .line 75
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->categoryScrollStates:Ljava/util/Map;

    .line 76
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->categoryDataCache:Ljava/util/Map;

    .line 81
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->mainHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x2710

    .line 82
    iput-wide v0, p0, Lcom/gunes/tv/VodListFragment;->refreshIndicatorMaxVisibleMs:J

    .line 83
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/VodListFragment;)V

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->hideRefreshIndicatorRunnable:Ljava/lang/Runnable;

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isMenuVisible:Z

    .line 92
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->progressMap:Ljava/util/Map;

    const/16 v0, 0x19

    .line 98
    iput v0, p0, Lcom/gunes/tv/VodListFragment;->maxPendingFocusRetries:I

    return-void
.end method

.method public static final synthetic access$applyProgressMap(Lcom/gunes/tv/VodListFragment;Ljava/util/Map;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->applyProgressMap(Ljava/util/Map;)V

    return-void
.end method

.method public static final synthetic access$buildCategoryCacheKey(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->buildCategoryCacheKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$changeFilter(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->changeFilter(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$cleanCategoryNames(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->cleanCategoryNames(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$cleanPlatformNames(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->cleanPlatformNames(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$clearCategorySelection(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->clearCategorySelection()V

    return-void
.end method

.method public static final synthetic access$fetchItemsForCategory(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->fetchItemsForCategory(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$fetchItemsForCategoryPreview(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/VodListFragment;->fetchItemsForCategoryPreview(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$forceRefreshProgress(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->forceRefreshProgress(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getBinding(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/databinding/FragmentVodListBinding;
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getCategoryDataCache$p(Lcom/gunes/tv/VodListFragment;)Ljava/util/Map;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->categoryDataCache:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getCurrentFilterType$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getHideRefreshIndicatorRunnable$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/Runnable;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->hideRefreshIndicatorRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getLastProgressDebugSignature$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->lastProgressDebugSignature:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getMainActivity(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/MainActivity;
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getMainHandler$p(Lcom/gunes/tv/VodListFragment;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getPrefsManager(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getProgressMap$p(Lcom/gunes/tv/VodListFragment;)Ljava/util/Map;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->progressMap:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getSelectedCategoryName$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getSelectedPlatformName$p(Lcom/gunes/tv/VodListFragment;)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getSourceId$p(Lcom/gunes/tv/VodListFragment;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    return p0
.end method

.method public static final synthetic access$getVodCategoryAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodCategoryAdapter;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    return-object p0
.end method

.method public static final synthetic access$getVodDao(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getVodGridAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodGridAdapter;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    return-object p0
.end method

.method public static final synthetic access$get_binding$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/databinding/FragmentVodListBinding;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    return-object p0
.end method

.method public static final synthetic access$hideMenu(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->hideMenu()V

    return-void
.end method

.method public static final synthetic access$isBackgroundRefreshing$p(Lcom/gunes/tv/VodListFragment;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/gunes/tv/VodListFragment;->isBackgroundRefreshing:Z

    return p0
.end method

.method public static final synthetic access$isDataLoaded$p(Lcom/gunes/tv/VodListFragment;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    return p0
.end method

.method public static final synthetic access$isMenuVisible$p(Lcom/gunes/tv/VodListFragment;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/gunes/tv/VodListFragment;->isMenuVisible:Z

    return p0
.end method

.method public static final synthetic access$loadProgressMap(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->loadProgressMap(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$logProgressDebugSnapshot(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->logProgressDebugSnapshot(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static final synthetic access$observeCategories(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    return-void
.end method

.method public static final synthetic access$refreshDisplayedVodContent(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->refreshDisplayedVodContent()V

    return-void
.end method

.method public static final synthetic access$restoreScrollPosition(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->restoreScrollPosition()V

    return-void
.end method

.method public static final synthetic access$setBackgroundRefreshing$p(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/gunes/tv/VodListFragment;->isBackgroundRefreshing:Z

    return-void
.end method

.method public static final synthetic access$setDataLoaded$p(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    return-void
.end method

.method public static final synthetic access$setLastProgressDebugSignature$p(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->lastProgressDebugSignature:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$showCategorySelectionDialog(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->showCategorySelectionDialog(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$showError(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->showError(Z)V

    return-void
.end method

.method public static final synthetic access$showLoading(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->showLoading(Z)V

    return-void
.end method

.method public static final synthetic access$showMenu(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->showMenu()V

    return-void
.end method

.method public static final synthetic access$showPlatformSelectionDialog(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->showPlatformSelectionDialog(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$showRefreshIndicator(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->showRefreshIndicator(Z)V

    return-void
.end method

.method private final addToWatchlist(Lcom/gunes/tv/VodListSummary;)V
    .locals 7

    .line 519
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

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

    new-instance v0, Lcom/gunes/tv/VodListFragment$addToWatchlist$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/VodListFragment$addToWatchlist$1;-><init>(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final applyProgressMap(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->progressMap:Ljava/util/Map;

    .line 203
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez p1, :cond_0

    const-string/jumbo p1, "vodCategoryAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->progressMap:Ljava/util/Map;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodCategoryAdapter;->setProgressMap(Ljava/util/Map;)V

    .line 205
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final applyProgressMap$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 6

    .line 206
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-nez v0, :cond_0

    goto :goto_2

    .line 208
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string/jumbo v1, "vodRecyclerView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v1, :cond_3

    .line 210
    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v4

    .line 211
    instance-of v5, v4, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    if-eqz v5, :cond_2

    .line 212
    check-cast v4, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-virtual {v4}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v4

    instance-of v5, v4, Lcom/gunes/tv/VodAdapter;

    if-eqz v5, :cond_1

    move-object v3, v4

    check-cast v3, Lcom/gunes/tv/VodAdapter;

    :cond_1
    if-eqz v3, :cond_2

    .line 214
    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->progressMap:Ljava/util/Map;

    invoke-virtual {v3, v4}, Lcom/gunes/tv/VodAdapter;->updateProgressMap(Ljava/util/Map;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 219
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    const-string/jumbo v1, "vodGridAdapter"

    if-nez v0, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_4
    invoke-virtual {v0}, Lcom/gunes/tv/VodGridAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    const-string v2, "getCurrentList(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 220
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v0, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    move-object v3, v0

    :goto_1
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->progressMap:Ljava/util/Map;

    invoke-virtual {v3, p0}, Lcom/gunes/tv/VodGridAdapter;->updateProgressMap(Ljava/util/Map;)V

    :cond_6
    :goto_2
    return-void
.end method

.method private final applySort(Ljava/lang/String;)V
    .locals 1

    .line 946
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 947
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    .line 948
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 949
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->loadGridContent(Ljava/lang/String;)V

    return-void

    .line 951
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez p1, :cond_1

    const-string/jumbo p1, "vodCategoryAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodCategoryAdapter;->submitList(Ljava/util/List;)V

    .line 952
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->resetStateForNewFilter()V

    .line 953
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    :cond_2
    return-void
.end method

.method private final buildCategoryCacheKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 429
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "__all_platforms"

    .line 430
    :cond_0
    iget v1, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    iget v4, p0, Lcom/gunes/tv/VodListFragment;->categoryContentGeneration:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final changeFilter(Ljava/lang/String;)V
    .locals 4

    .line 965
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 966
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    const/4 p1, 0x0

    .line 968
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    .line 969
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    .line 970
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    .line 971
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    if-eqz v0, :cond_0

    sget v1, Lcom/gunes/tv/R$string;->ui_kategori:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 972
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    if-eqz v0, :cond_1

    sget v1, Lcom/gunes/tv/R$string;->ui_platform:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 973
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnGridBack:Landroid/widget/ImageButton;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 974
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 975
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 977
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->dataJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-static {v0, p1, v2, p1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 978
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v0, :cond_4

    const-string/jumbo v0, "vodCategoryAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, p1

    :cond_4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/gunes/tv/VodCategoryAdapter;->submitList(Ljava/util/List;)V

    .line 979
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v0, :cond_5

    const-string/jumbo v0, "vodGridAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    move-object p1, v0

    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodGridAdapter;->submitList(Ljava/util/List;)V

    .line 980
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->applyProgressMap(Ljava/util/Map;)V

    .line 981
    invoke-direct {p0, v2}, Lcom/gunes/tv/VodListFragment;->showLoading(Z)V

    .line 982
    invoke-direct {p0, v1}, Lcom/gunes/tv/VodListFragment;->showError(Z)V

    .line 984
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->resetStateForNewFilter()V

    .line 985
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->updateFilterButtonStyles()V

    .line 987
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    :cond_6
    return-void
.end method

.method private final cleanCategoryNames(Ljava/util/List;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 548
    sget v0, Lcom/gunes/tv/R$string;->vod_category_other:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 549
    check-cast p1, Ljava/lang/Iterable;

    .line 1567
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1568
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1569
    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 551
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    move-object v2, v3

    :goto_1
    if-nez v2, :cond_1

    const-string v2, ""

    .line 552
    :cond_1
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "Di\u011fer"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "Di\u00c4\u0178er"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_4

    .line 555
    :cond_2
    const-string v2, ","

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1570
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 1579
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1578
    check-cast v5, Ljava/lang/String;

    .line 556
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_4

    goto :goto_3

    :cond_4
    move-object v5, v3

    :goto_3
    if-eqz v5, :cond_3

    .line 1578
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1583
    :cond_5
    check-cast v4, Ljava/util/List;

    goto :goto_5

    .line 553
    :cond_6
    :goto_4
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 1570
    :goto_5
    check-cast v4, Ljava/lang/Iterable;

    .line 1584
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto/16 :goto_0

    .line 1586
    :cond_7
    check-cast v1, Ljava/util/List;

    .line 1567
    check-cast v1, Ljava/lang/Iterable;

    .line 559
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 560
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {v0}, Lkotlin/text/StringsKt;->getCASE_INSENSITIVE_ORDER(Lkotlin/jvm/internal/StringCompanionObject;)Ljava/util/Comparator;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 562
    const-string v0, "Yeni Eklenen"

    const-string v1, "Yeni Eklenenler"

    const-string v2, "Yeni B\u00f6l\u00fcmler"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 563
    check-cast p1, Ljava/lang/Iterable;

    .line 1587
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1588
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1589
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1590
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 564
    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    .line 1591
    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_8

    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_7

    .line 1592
    :cond_8
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v7, 0x1

    .line 564
    invoke-static {v6, v4, v7}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 1594
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1596
    :cond_a
    :goto_7
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1599
    :cond_b
    new-instance p1, Lkotlin/Pair;

    invoke-direct {p1, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 563
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 566
    check-cast v1, Ljava/lang/Iterable;

    .line 1600
    new-instance v2, Lcom/gunes/tv/VodListFragment$cleanCategoryNames$$inlined$sortedBy$1;

    invoke-direct {v2, v0}, Lcom/gunes/tv/VodListFragment$cleanCategoryNames$$inlined$sortedBy$1;-><init>(Ljava/util/List;)V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 569
    check-cast v0, Ljava/util/Collection;

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final cleanPlatformNames(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 573
    check-cast p1, Ljava/lang/Iterable;

    .line 1601
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1610
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1609
    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 574
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_1

    move-object v2, v1

    :cond_1
    if-eqz v2, :cond_0

    .line 1609
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1613
    :cond_2
    check-cast v0, Ljava/util/List;

    .line 1601
    check-cast v0, Ljava/lang/Iterable;

    .line 575
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 576
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {v0}, Lkotlin/text/StringsKt;->getCASE_INSENSITIVE_ORDER(Lkotlin/jvm/internal/StringCompanionObject;)Ljava/util/Comparator;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final clearCategorySelection()V
    .locals 3

    const/4 v0, 0x0

    .line 244
    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    .line 245
    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    .line 246
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    if-eqz v1, :cond_0

    sget v2, Lcom/gunes/tv/R$string;->ui_kategori:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 247
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnGridBack:Landroid/widget/ImageButton;

    if-eqz v1, :cond_1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 248
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    check-cast v1, Landroid/view/View;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 249
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v1, :cond_2

    const-string/jumbo v1, "vodCategoryAdapter"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v0, v1

    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodCategoryAdapter;->submitList(Ljava/util/List;)V

    .line 250
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    return-void
.end method

.method private final clearPlatformSelection()V
    .locals 2

    const/4 v0, 0x0

    .line 254
    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    .line 255
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    if-eqz v0, :cond_0

    sget v1, Lcom/gunes/tv/R$string;->ui_platform:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 256
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 257
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->refreshAfterPlatformChange()V

    return-void
.end method

.method private final fetchItemsForCategory(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;

    iget v1, v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;

    invoke-direct {v0, p0, p2}, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p2, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 460
    iget v1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_12

    :pswitch_1
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_d

    :pswitch_2
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_15

    :pswitch_3
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_f

    :pswitch_4
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :pswitch_5
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_6
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_7
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_8
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 461
    iget p2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    const/4 v1, -0x1

    if-ne p2, v1, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 462
    :cond_1
    sget p2, Lcom/gunes/tv/R$string;->vod_category_other:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v1, "getString(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 464
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3

    .line 465
    const-string v1, "Di\u011fer"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 466
    const-string v1, "Di\u00c4\u0178er"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v2

    .line 469
    :goto_2
    const-string v3, "date_asc"

    const-string v4, "name_desc"

    const-string v5, "date_desc"

    const v7, 0x6ae01260

    const v8, 0x49841bc5

    const v9, -0xedc9b7e

    if-eqz v1, :cond_16

    .line 470
    iget-object v10, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    if-eq v11, v9, :cond_e

    if-eq v11, v8, :cond_9

    if-eq v11, v7, :cond_4

    goto/16 :goto_7

    :cond_4
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_7

    .line 473
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v2

    if-eqz v2, :cond_8

    iget v3, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    const/4 p1, 0x3

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    invoke-interface {v2, v3, v4, v5, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryDateAsc(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_6

    goto/16 :goto_14

    :cond_6
    :goto_3
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_7

    goto :goto_4

    :cond_7
    return-object p2

    :cond_8
    :goto_4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 470
    :cond_9
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    goto :goto_7

    .line 471
    :cond_a
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v3

    if-eqz v3, :cond_d

    iget v4, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    iput v2, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    invoke-interface {v3, v4, v5, v7, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryDesc(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_b

    goto/16 :goto_14

    :cond_b
    :goto_5
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_c

    goto :goto_6

    :cond_c
    return-object p2

    :cond_d
    :goto_6
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 470
    :cond_e
    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    .line 474
    :goto_7
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v2

    if-eqz v2, :cond_11

    iget v3, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    const/4 p1, 0x4

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    invoke-interface {v2, v3, v4, v5, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryAsc(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_f

    goto/16 :goto_14

    :cond_f
    :goto_8
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_10

    goto :goto_9

    :cond_10
    return-object p2

    :cond_11
    :goto_9
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 472
    :cond_12
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v2

    if-eqz v2, :cond_15

    iget v3, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    const/4 p1, 0x2

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    invoke-interface {v2, v3, v4, v5, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryDateDesc(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_13

    goto/16 :goto_14

    :cond_13
    :goto_a
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_14

    goto :goto_b

    :cond_14
    return-object p2

    :cond_15
    :goto_b
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 477
    :cond_16
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v10

    if-eq v10, v9, :cond_21

    if-eq v10, v8, :cond_1c

    if-eq v10, v7, :cond_17

    :goto_c
    move-object v4, p1

    move v7, v1

    goto/16 :goto_11

    :cond_17
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    goto :goto_c

    :cond_18
    move v3, v1

    .line 480
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_1b

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    move v7, v3

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v7, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    const/4 p2, 0x7

    iput p2, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    move-object v4, p1

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsByCategoryDateAsc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_19

    goto/16 :goto_14

    :cond_19
    :goto_d
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_1a

    goto :goto_e

    :cond_1a
    return-object p2

    :cond_1b
    :goto_e
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1c
    move-object v7, v4

    move-object v4, p1

    move-object p1, v7

    move v7, v1

    .line 477
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d

    goto :goto_11

    .line 478
    :cond_1d
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_20

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v7, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    const/4 p1, 0x5

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsByCategoryDesc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_1e

    goto :goto_14

    :cond_1e
    :goto_f
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_1f

    goto :goto_10

    :cond_1f
    return-object p2

    :cond_20
    :goto_10
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_21
    move-object v4, p1

    move v7, v1

    .line 477
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    .line 481
    :goto_11
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_24

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v7, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    const/16 p1, 0x8

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsByCategoryAsc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_22

    goto :goto_14

    :cond_22
    :goto_12
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_23

    goto :goto_13

    :cond_23
    return-object p2

    :cond_24
    :goto_13
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 479
    :cond_25
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_28

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->L$1:Ljava/lang/Object;

    iput v7, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->I$0:I

    const/4 p1, 0x6

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategory$1;->label:I

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsByCategoryDateDesc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_26

    :goto_14
    return-object v0

    :cond_26
    :goto_15
    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_27

    goto :goto_16

    :cond_27
    return-object p2

    :cond_28
    :goto_16
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method private final fetchItemsForCategoryPreview(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;

    iget v1, v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;

    invoke-direct {v0, p0, p3}, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p3, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 433
    iget v1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_13

    :pswitch_1
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_e

    :pswitch_2
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_16

    :pswitch_3
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_10

    :pswitch_4
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_5
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_6
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b

    :pswitch_7
    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iget p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_8
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 434
    iget p3, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    const/4 v1, -0x1

    if-ne p3, v1, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 435
    :cond_1
    sget p3, Lcom/gunes/tv/R$string;->vod_category_other:I

    invoke-virtual {p0, p3}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object p3

    const-string v1, "getString(...)"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 437
    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3

    .line 438
    const-string v1, "Di\u011fer"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 439
    const-string v1, "Di\u00c4\u0178er"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v2

    .line 442
    :goto_2
    const-string v3, "date_asc"

    const-string v4, "name_desc"

    const-string v5, "date_desc"

    const v7, 0x6ae01260

    const v8, 0x49841bc5

    const v9, -0xedc9b7e

    if-eqz v1, :cond_16

    .line 443
    iget-object v10, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    if-eq v11, v9, :cond_e

    if-eq v11, v8, :cond_9

    if-eq v11, v7, :cond_4

    :goto_3
    move v11, v1

    move-object v7, v6

    move v6, p2

    goto/16 :goto_8

    :cond_4
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_3

    :cond_5
    move v11, v1

    .line 446
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_8

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput p2, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    const/4 p1, 0x3

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    move v5, p2

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewDateAsc(ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_6

    goto/16 :goto_15

    :cond_6
    :goto_4
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_7

    goto :goto_5

    :cond_7
    return-object p3

    :cond_8
    :goto_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_9
    move v5, p2

    move v11, v1

    .line 443
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a

    move-object v7, v6

    move v6, v5

    goto :goto_8

    .line 444
    :cond_a
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_d

    move p2, v2

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput v5, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    iput p2, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewDesc(ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_b

    goto/16 :goto_15

    :cond_b
    :goto_6
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_c

    goto :goto_7

    :cond_c
    return-object p3

    :cond_d
    :goto_7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_e
    move v11, v1

    move-object v7, v6

    move v6, p2

    .line 443
    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_12

    .line 447
    :goto_8
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_11

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput v6, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    const/4 p1, 0x4

    iput p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    move v5, v6

    move-object v6, v7

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewAsc(ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_f

    goto/16 :goto_15

    :cond_f
    :goto_9
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_10

    goto :goto_a

    :cond_10
    return-object p3

    :cond_11
    :goto_a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_12
    move v5, v6

    move-object v6, v7

    .line 445
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_15

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput v5, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    const/4 p1, 0x2

    iput p1, v6, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    invoke-interface/range {v1 .. v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewDateDesc(ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_13

    goto/16 :goto_15

    :cond_13
    :goto_b
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_14

    goto :goto_c

    :cond_14
    return-object p3

    :cond_15
    :goto_c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_16
    move-object v11, v6

    move v6, p2

    move p2, v7

    move-object v7, v11

    move v11, v1

    .line 450
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    if-eq v2, v9, :cond_21

    if-eq v2, v8, :cond_1c

    if-eq v2, p2, :cond_17

    :goto_d
    move-object v4, p1

    goto/16 :goto_12

    :cond_17
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_18

    goto :goto_d

    .line 453
    :cond_18
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_1b

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput v6, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    const/4 p2, 0x7

    iput p2, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    move-object v4, p1

    invoke-interface/range {v1 .. v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewDateAsc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_19

    goto/16 :goto_15

    :cond_19
    :goto_e
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_1a

    goto :goto_f

    :cond_1a
    return-object p3

    :cond_1b
    :goto_f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1c
    move-object v5, v4

    move-object v4, p1

    move-object p1, v5

    move v5, v6

    move-object v6, v7

    .line 450
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d

    move-object v7, v6

    move v6, v5

    goto :goto_12

    .line 451
    :cond_1d
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_20

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    move-object v7, v6

    move v6, v5

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput v6, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    const/4 p1, 0x5

    iput p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    invoke-interface/range {v1 .. v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewDesc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_1e

    goto :goto_15

    :cond_1e
    :goto_10
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_1f

    goto :goto_11

    :cond_1f
    return-object p3

    :cond_20
    :goto_11
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_21
    move-object v4, p1

    .line 450
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    .line 454
    :goto_12
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_24

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput v6, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    const/16 p1, 0x8

    iput p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    invoke-interface/range {v1 .. v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewAsc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_22

    goto :goto_15

    :cond_22
    :goto_13
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_23

    goto :goto_14

    :cond_23
    return-object p3

    :cond_24
    :goto_14
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 452
    :cond_25
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_28

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$0:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->L$1:Ljava/lang/Object;

    iput v6, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$0:I

    iput v11, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->I$1:I

    const/4 p1, 0x6

    iput p1, v7, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    invoke-interface/range {v1 .. v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewDateDesc(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_26

    :goto_15
    return-object v0

    :cond_26
    :goto_16
    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_27

    goto :goto_17

    :cond_27
    return-object p3

    :cond_28
    :goto_17
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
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

.method static synthetic fetchItemsForCategoryPreview$default(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const/16 p2, 0x3c

    .line 433
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/VodListFragment;->fetchItemsForCategoryPreview(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final focusGridItem(Ljava/lang/String;)Z
    .locals 5

    .line 1309
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v0, :cond_0

    const-string/jumbo v0, "vodGridAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/VodGridAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    const-string v1, "getCurrentList(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1623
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

    .line 1624
    check-cast v3, Lcom/gunes/tv/VodListSummary;

    .line 1309
    invoke-virtual {v3}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v4

    :goto_1
    if-ne v2, v4, :cond_3

    return v1

    .line 1311
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 1312
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0, v2}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/VodListFragment;I)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method

.method private static final focusGridItem$lambda$1(Lcom/gunes/tv/VodListFragment;I)V
    .locals 0

    .line 1313
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final forceRefreshProgress(Ljava/lang/String;)V
    .locals 8

    .line 187
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 188
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isBackgroundRefreshing:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 189
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->progressRefreshJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 190
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/VodListFragment$forceRefreshProgress$1;

    invoke-direct {v0, p0, p1, v1}, Lcom/gunes/tv/VodListFragment$forceRefreshProgress$1;-><init>(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->progressRefreshJob:Lkotlinx/coroutines/Job;

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic forceRefreshProgress$default(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 186
    const-string p1, "manual"

    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->forceRefreshProgress(Ljava/lang/String;)V

    return-void
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getMainActivity()Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->mainActivity$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    return-object v0
.end method

.method private final getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->prefsManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/CategoryPreferenceManager;

    return-object v0
.end method

.method private final getVodDao()Lcom/gunes/tv/VodDao;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodDao$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VodDao;

    return-object v0
.end method

.method private final handleVodLongClick(Lcom/gunes/tv/VodListSummary;)V
    .locals 3

    .line 506
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 508
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 509
    sget v1, Lcom/gunes/tv/R$string;->dialog_watchlist_add_action_pin:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 510
    sget v1, Lcom/gunes/tv/R$string;->common_add:I

    new-instance v2, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 513
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 514
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final handleVodLongClick$lambda$0(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 511
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->addToWatchlist(Lcom/gunes/tv/VodListSummary;)V

    return-void
.end method

.method private final hideMenu()V
    .locals 3

    .line 335
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->chipsContainer:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 336
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->chipsContainer:Landroid/widget/HorizontalScrollView;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    neg-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 337
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 338
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    check-cast v1, Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x12c

    .line 339
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 340
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    const/4 v0, 0x0

    .line 341
    iput-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isMenuVisible:Z

    return-void
.end method

.method private static final hideRefreshIndicatorRunnable$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->showRefreshIndicator(Z)V

    :cond_0
    return-void
.end method

.method private final isFocusOnPendingItem(Ljava/lang/String;)Z
    .locals 3

    .line 1299
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_2

    .line 1301
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    return p1

    .line 1302
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1303
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private final isShowAllSelection(Ljava/lang/String;)Z
    .locals 1

    .line 580
    sget v0, Lcom/gunes/tv/R$string;->ui_show_all:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 581
    const-string v0, "T\u00fcm\u00fcn\u00fc G\u00f6ster"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 582
    const-string v0, "T\u00c3\u00bcm\u00c3\u00bcn\u00c3\u00bc G\u00c3\u00b6ster"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final loadGridContent(Ljava/lang/String;)V
    .locals 12

    .line 838
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->dataJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 840
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnGridBack:Landroid/widget/ImageButton;

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 842
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_2

    const/4 v0, 0x5

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    .line 845
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v4

    instance-of v4, v4, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v4, :cond_3

    .line 846
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result v4

    if-eq v4, v0, :cond_4

    .line 848
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v5, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 850
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    const-string/jumbo v5, "vodGridAdapter"

    if-nez v4, :cond_5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_5
    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 851
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v4, :cond_6

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_6
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 854
    :cond_7
    sget v0, Lcom/gunes/tv/R$string;->vod_category_other:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "getString(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 856
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "date_asc"

    const-string v6, "name_desc"

    const-string v7, "date_desc"

    const v8, 0x6ae01260

    const v9, 0x49841bc5

    const v10, -0xedc9b7e

    if-nez v0, :cond_10

    .line 857
    const-string v0, "Di\u011fer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 858
    const-string v0, "Di\u00c4\u0178er"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_2

    .line 869
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v11

    if-eq v11, v10, :cond_d

    if-eq v11, v9, :cond_b

    if-eq v11, v8, :cond_9

    goto :goto_1

    :cond_9
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_1

    .line 872
    :cond_a
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v0

    if-eqz v0, :cond_e

    iget v4, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {v0, v4, v6, p1, v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryDateAscFlow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto/16 :goto_4

    .line 869
    :cond_b
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_1

    .line 870
    :cond_c
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v0

    if-eqz v0, :cond_e

    iget v4, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {v0, v4, v6, p1, v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryDescFlow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto/16 :goto_4

    .line 869
    :cond_d
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 873
    :goto_1
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v0

    if-eqz v0, :cond_e

    iget v4, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {v0, v4, v6, p1, v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryAscFlow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto/16 :goto_4

    :cond_e
    move-object p1, v2

    goto/16 :goto_4

    .line 871
    :cond_f
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v0

    if-eqz v0, :cond_e

    iget v4, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {v0, v4, v6, p1, v7}, Lcom/gunes/tv/VodDao;->getItemsByCategoryDateDescFlow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto :goto_4

    .line 862
    :cond_10
    :goto_2
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->currentSortOrder:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    if-eq v0, v10, :cond_15

    if-eq v0, v9, :cond_13

    if-eq v0, v8, :cond_11

    goto :goto_3

    :cond_11
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12

    goto :goto_3

    .line 865
    :cond_12
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_e

    iget v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {p1, v0, v4, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryDateAscFlow(ILjava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto :goto_4

    .line 862
    :cond_13
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14

    goto :goto_3

    .line 863
    :cond_14
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_e

    iget v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {p1, v0, v4, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryDescFlow(ILjava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto :goto_4

    .line 862
    :cond_15
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    .line 866
    :goto_3
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_e

    iget v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {p1, v0, v4, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryAscFlow(ILjava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto :goto_4

    .line 864
    :cond_16
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_e

    iget v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    invoke-interface {p1, v0, v4, v6}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryDateDescFlow(ILjava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 877
    :goto_4
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v0, :cond_17

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_17
    invoke-virtual {v0}, Lcom/gunes/tv/VodGridAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 878
    invoke-direct {p0, v1}, Lcom/gunes/tv/VodListFragment;->showLoading(Z)V

    .line 879
    invoke-direct {p0, v3}, Lcom/gunes/tv/VodListFragment;->showError(Z)V

    .line 882
    :cond_18
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/VodListFragment$loadGridContent$1;

    invoke-direct {v0, p1, p0, v2}, Lcom/gunes/tv/VodListFragment$loadGridContent$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->dataJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final loadProgressMap(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    instance-of v2, v0, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;

    iget v3, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v0, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->label:I

    sub-int/2addr v0, v4

    iput v0, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;

    invoke-direct {v2, v1, v0}, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1118
    iget v4, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->label:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_4

    if-eq v4, v7, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v5, :cond_1

    iget v4, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$1:I

    iget v7, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$0:I

    iget-object v8, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$4:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/PlaybackState;

    iget-object v9, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$3:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$2:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/util/LinkedHashMap;

    iget-object v12, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcom/gunes/tv/VodDao;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v4, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$1:I

    iget v7, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$0:I

    iget-object v8, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$4:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/PlaybackState;

    iget-object v9, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$3:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$2:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/util/LinkedHashMap;

    iget-object v12, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcom/gunes/tv/VodDao;

    :try_start_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_3

    :cond_3
    iget v4, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$0:I

    iget-object v7, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/util/LinkedHashMap;

    iget-object v8, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodDao;

    :try_start_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :cond_4
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1120
    :try_start_3
    invoke-direct {v1}, Lcom/gunes/tv/VodListFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v8

    if-nez v8, :cond_5

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 1121
    :cond_5
    iget v4, v1, Lcom/gunes/tv/VodListFragment;->sourceId:I

    const/4 v0, -0x1

    if-ne v4, v0, :cond_6

    .line 1122
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 1123
    :cond_6
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1124
    iput-object v8, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$0:Ljava/lang/Object;

    iput-object v0, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$1:Ljava/lang/Object;

    iput v4, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$0:I

    iput v7, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->label:I

    const/16 v7, 0x64

    invoke-interface {v8, v7, v2}, Lcom/gunes/tv/VodDao;->getRecentValidPlaybackStates(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v3, :cond_7

    goto/16 :goto_4

    :cond_7
    move-object/from16 v19, v7

    move-object v7, v0

    move-object/from16 v0, v19

    .line 1118
    :goto_1
    check-cast v0, Ljava/util/List;

    .line 1126
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_8
    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/PlaybackState;

    .line 1127
    invoke-virtual {v10}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v11

    invoke-virtual {v10}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v13

    const/16 v17, 0x4

    const/16 v18, 0x0

    const-wide/16 v15, 0x0

    invoke-static/range {v11 .. v18}, Lcom/gunes/tv/VodProgressLookupKt;->computeVisiblePlaybackProgress$default(JJJILjava/lang/Object;)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v11, :cond_8

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 1130
    invoke-virtual {v10}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v12

    iput-object v8, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$1:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$2:Ljava/lang/Object;

    iput-object v9, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$3:Ljava/lang/Object;

    iput-object v10, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$4:Ljava/lang/Object;

    iput v4, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$0:I

    iput v11, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$1:I

    iput v6, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->label:I

    invoke-static {v8, v4, v12, v2}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolveVodItemForSourceStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v3, :cond_9

    goto :goto_4

    :cond_9
    move-object/from16 v19, v10

    move-object v10, v0

    move-object v0, v12

    move-object v12, v8

    move-object/from16 v8, v19

    move-object/from16 v19, v7

    move v7, v4

    move v4, v11

    move-object/from16 v11, v19

    :goto_3
    check-cast v0, Lcom/gunes/tv/VodItem;

    if-nez v0, :cond_c

    .line 1131
    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v0

    iput-object v12, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$0:Ljava/lang/Object;

    iput-object v11, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$1:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$2:Ljava/lang/Object;

    iput-object v9, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$3:Ljava/lang/Object;

    iput-object v8, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->L$4:Ljava/lang/Object;

    iput v7, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$0:I

    iput v4, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->I$1:I

    iput v5, v2, Lcom/gunes/tv/VodListFragment$loadProgressMap$1;->label:I

    invoke-static {v12, v0, v2}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolveVodItemForPlaybackStream(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_a

    :goto_4
    return-object v3

    :cond_a
    :goto_5
    check-cast v0, Lcom/gunes/tv/VodItem;

    const/4 v13, 0x0

    if-eqz v0, :cond_b

    .line 1132
    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getSourceId()I

    move-result v14

    if-ne v14, v7, :cond_b

    goto :goto_6

    :cond_b
    move-object v0, v13

    :cond_c
    :goto_6
    if-eqz v0, :cond_d

    .line 1135
    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v13

    iget-object v14, v1, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_e

    .line 1136
    move-object v13, v11

    check-cast v13, Ljava/util/Map;

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v13, v0, v4}, Lcom/gunes/tv/VodListFragment;->putProgressForStreamFamily(Ljava/util/Map;Ljava/lang/String;I)V

    .line 1138
    :cond_d
    move-object v0, v11

    check-cast v0, Ljava/util/Map;

    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v0, v8, v4}, Lcom/gunes/tv/VodListFragment;->putProgressForStreamFamily(Ljava/util/Map;Ljava/lang/String;I)V

    :cond_e
    move v4, v7

    move-object v0, v10

    move-object v7, v11

    move-object v8, v12

    goto/16 :goto_2

    .line 1141
    :cond_f
    check-cast v7, Ljava/util/Map;
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-object v7

    :catch_0
    move-exception v0

    .line 1145
    iget v2, v1, Lcom/gunes/tv/VodListFragment;->sourceId:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Progress map y\u00fcklenemedi. sourceId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    const-string v3, "VodListFragment"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1146
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    :catch_1
    move-exception v0

    .line 1143
    throw v0
.end method

.method private final logProgressDebugSnapshot(Ljava/lang/String;Ljava/util/Map;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1151
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1152
    :cond_0
    iget v2, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    .line 1153
    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    .line 1154
    iget-object v6, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    .line 1155
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    const/4 v4, 0x0

    if-nez v0, :cond_1

    const-string/jumbo v0, "vodCategoryAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v4

    :cond_1
    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter;->getItemCount()I

    move-result v7

    .line 1156
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v0, :cond_2

    const-string/jumbo v0, "vodGridAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v4, v0

    :goto_0
    invoke-virtual {v4}, Lcom/gunes/tv/VodGridAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    .line 1158
    sget-object v0, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesTvApp$Companion;->getProcessScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;

    const/4 v9, 0x0

    move-object v1, p0

    move-object/from16 v5, p1

    move-object/from16 v4, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/VodListFragment$logProgressDebugSnapshot$1;-><init>(Lcom/gunes/tv/VodListFragment;ILjava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;IILkotlin/coroutines/Continuation;)V

    move-object v12, v0

    check-cast v12, Lkotlin/jvm/functions/Function2;

    const/4 v13, 0x2

    const/4 v14, 0x0

    move-object v0, v11

    const/4 v11, 0x0

    move-object v9, v10

    move-object v10, v0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    :goto_1
    return-void
.end method

.method private static final mainActivity_delegate$lambda$0(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/MainActivity;
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private final navigateToDetail(Lcom/gunes/tv/VodListSummary;)V
    .locals 2

    .line 488
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusStreamId:Ljava/lang/String;

    .line 489
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusCategoryName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 490
    iput v0, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusRetryCount:I

    .line 491
    iput-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isPendingFocusRestoreScheduled:Z

    const/4 v0, 0x1

    .line 492
    iput-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->shouldRestoreFocusOnReturn:Z

    .line 493
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->saveScrollPosition()V

    .line 495
    sget-object v0, Lcom/gunes/tv/VodDetailFragment;->Companion:Lcom/gunes/tv/VodDetailFragment$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getSourceId()I

    move-result v1

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/VodDetailFragment$Companion;->newInstance(ILjava/lang/String;)Lcom/gunes/tv/VodDetailFragment;

    move-result-object p1

    .line 497
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 498
    move-object v1, p0

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 499
    sget v1, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const/4 v0, 0x0

    .line 500
    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 501
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final observeCategories()V
    .locals 9

    .line 588
    iget v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto/16 :goto_0

    .line 589
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-eqz v0, :cond_1

    goto/16 :goto_0

    .line 591
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->dataJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 593
    :cond_2
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    const-string v2, "getViewLifecycleOwner(...)"

    if-nez v0, :cond_3

    .line 594
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/VodListFragment$observeCategories$1;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/VodListFragment$observeCategories$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 602
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    const-string/jumbo v4, "vodCategoryAdapter"

    if-nez v3, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v1

    :cond_4
    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 603
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 604
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v3, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v3, :cond_5

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v1

    :cond_5
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 607
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/VodListFragment$observeCategories$2;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/VodListFragment$observeCategories$2;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->dataJob:Lkotlinx/coroutines/Job;

    .line 651
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    if-nez v0, :cond_7

    .line 652
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/VodListFragment;)V

    const-wide/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    :goto_0
    return-void
.end method

.method private static final observeCategories$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 1

    .line 653
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_1

    .line 654
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isBackgroundRefreshing:Z

    if-nez v0, :cond_1

    .line 655
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    if-nez v0, :cond_1

    .line 656
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v0, :cond_0

    const-string/jumbo v0, "vodCategoryAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter;->getItemCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 657
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 659
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->showLoading(Z)V

    const/4 v0, 0x1

    .line 660
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->showError(Z)V

    :cond_1
    return-void
.end method

.method private static final onHiddenChanged$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->restorePendingFocus()V

    :cond_0
    return-void
.end method

.method private static final onResume$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_0

    .line 165
    const-string v0, "onResumeDelayed"

    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->forceRefreshProgress(Ljava/lang/String;)V

    .line 166
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->shouldRestoreFocusOnReturn:Z

    if-eqz v0, :cond_0

    .line 167
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->restorePendingFocus()V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    .line 129
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->clearCategorySelection()V

    return-void
.end method

.method private final platformPreferenceKey()Ljava/lang/String;
    .locals 2

    .line 585
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_platform"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static final prefsManager_delegate$lambda$0(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 2

    .line 63
    new-instance v0, Lcom/gunes/tv/CategoryPreferenceManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lcom/gunes/tv/CategoryPreferenceManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private final putProgressForStreamFamily(Ljava/util/Map;Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 1221
    invoke-static {p2}, Lcom/gunes/tv/VodStreamIdsKt;->buildVodStreamLookupPrefixes(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1222
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1223
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1227
    :cond_0
    check-cast v0, Ljava/lang/Iterable;

    .line 1620
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1228
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1230
    :cond_1
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final refreshAfterPlatformChange()V
    .locals 4

    .line 268
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->dataJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v0, :cond_1

    const-string/jumbo v0, "vodCategoryAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/gunes/tv/VodCategoryAdapter;->submitList(Ljava/util/List;)V

    .line 270
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    if-nez v0, :cond_2

    const-string/jumbo v0, "vodGridAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v2, v0

    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/gunes/tv/VodGridAdapter;->submitList(Ljava/util/List;)V

    .line 271
    invoke-direct {p0, v1}, Lcom/gunes/tv/VodListFragment;->showLoading(Z)V

    const/4 v0, 0x0

    .line 272
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->showError(Z)V

    .line 273
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->resetStateForNewFilter()V

    .line 274
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 275
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->loadGridContent(Ljava/lang/String;)V

    return-void

    .line 277
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    return-void
.end method

.method private final refreshDisplayedVodContent()V
    .locals 8

    .line 1000
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1002
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->progressRefreshJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 1004
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-eqz v0, :cond_2

    :goto_0
    return-void

    .line 1008
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/VodListFragment$refreshDisplayedVodContent$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final resetStateForNewFilter()V
    .locals 3

    const/4 v0, 0x0

    .line 992
    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->recyclerViewState:Landroid/os/Parcelable;

    .line 993
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->categoryDataCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 994
    iget v1, p0, Lcom/gunes/tv/VodListFragment;->categoryContentGeneration:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/gunes/tv/VodListFragment;->categoryContentGeneration:I

    const/4 v1, 0x0

    .line 995
    iput-boolean v1, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    .line 996
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->progressRefreshJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_0

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private final restorePendingFocus()V
    .locals 5

    .line 1262
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1263
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->shouldRestoreFocusOnReturn:Z

    if-nez v0, :cond_1

    goto :goto_1

    .line 1264
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusStreamId:Ljava/lang/String;

    if-nez v0, :cond_2

    goto :goto_1

    .line 1266
    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 1267
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->focusGridItem(Ljava/lang/String;)Z

    goto :goto_0

    .line 1269
    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v1, :cond_4

    const-string/jumbo v1, "vodCategoryAdapter"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string/jumbo v4, "vodRecyclerView"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusCategoryName:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v0}, Lcom/gunes/tv/VodCategoryAdapter;->focusItem(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1272
    :goto_0
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->isFocusOnPendingItem(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 1273
    iput-object v2, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusStreamId:Ljava/lang/String;

    .line 1274
    iput-object v2, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusCategoryName:Ljava/lang/String;

    .line 1275
    iput v1, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusRetryCount:I

    .line 1276
    iput-boolean v1, p0, Lcom/gunes/tv/VodListFragment;->isPendingFocusRestoreScheduled:Z

    .line 1277
    iput-boolean v1, p0, Lcom/gunes/tv/VodListFragment;->shouldRestoreFocusOnReturn:Z

    return-void

    .line 1281
    :cond_5
    iget v0, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusRetryCount:I

    iget v2, p0, Lcom/gunes/tv/VodListFragment;->maxPendingFocusRetries:I

    if-lt v0, v2, :cond_6

    .line 1282
    iput v1, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusRetryCount:I

    .line 1283
    iput-boolean v1, p0, Lcom/gunes/tv/VodListFragment;->isPendingFocusRestoreScheduled:Z

    .line 1284
    iput-boolean v1, p0, Lcom/gunes/tv/VodListFragment;->shouldRestoreFocusOnReturn:Z

    return-void

    .line 1288
    :cond_6
    iget-boolean v1, p0, Lcom/gunes/tv/VodListFragment;->isPendingFocusRestoreScheduled:Z

    if-nez v1, :cond_7

    const/4 v1, 0x1

    .line 1289
    iput-boolean v1, p0, Lcom/gunes/tv/VodListFragment;->isPendingFocusRestoreScheduled:Z

    add-int/2addr v0, v1

    .line 1290
    iput v0, p0, Lcom/gunes/tv/VodListFragment;->pendingFocusRetryCount:I

    .line 1291
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodListFragment;)V

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    :goto_1
    return-void
.end method

.method private static final restorePendingFocus$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 1

    const/4 v0, 0x0

    .line 1292
    iput-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isPendingFocusRestoreScheduled:Z

    .line 1293
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->restorePendingFocus()V

    return-void
.end method

.method private final restoreScrollPosition()V
    .locals 2

    .line 901
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->recyclerViewState:Landroid/os/Parcelable;

    if-eqz v0, :cond_0

    .line 902
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->recyclerViewState:Landroid/os/Parcelable;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    :cond_0
    return-void
.end method

.method private final saveScrollPosition()V
    .locals 1

    .line 1256
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz v0, :cond_1

    .line 1257
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->recyclerViewState:Landroid/os/Parcelable;

    :cond_1
    return-void
.end method

.method private final selectCategoryAndLoad(Ljava/lang/String;)V
    .locals 3

    .line 410
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 411
    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    .line 413
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v0

    iget v1, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->isHidden(Ljava/lang/String;ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 414
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 416
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/gunes/tv/HiddenCategoryPinManagerKt;->requireHiddenCategoryPinAccess(Landroidx/fragment/app/Fragment;Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 422
    :cond_1
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    .line 423
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    if-eqz v0, :cond_2

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 424
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 425
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->loadGridContent(Ljava/lang/String;)V

    return-void
.end method

.method private static final selectCategoryAndLoad$lambda$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    .line 417
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    .line 418
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->selectCategoryAndLoad(Ljava/lang/String;)V

    .line 419
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final selectPlatformAndRefresh(Ljava/lang/String;)V
    .locals 1

    .line 261
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    .line 262
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 263
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    check-cast p1, Landroid/view/View;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 264
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->refreshAfterPlatformChange()V

    return-void
.end method

.method private final setupBackPressHandler()V
    .locals 3

    .line 227
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/VodListFragment$setupBackPressHandler$1;

    invoke-direct {v2, p0}, Lcom/gunes/tv/VodListFragment$setupBackPressHandler$1;-><init>(Lcom/gunes/tv/VodListFragment;)V

    check-cast v2, Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {v0, v1, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    return-void
.end method

.method private final setupCategoryButton()V
    .locals 2

    .line 667
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 669
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda32;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    :cond_2
    return-void
.end method

.method private static final setupCategoryButton$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 6

    .line 670
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    const-string v0, "getViewLifecycleOwner(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/gunes/tv/VodListFragment$setupCategoryButton$1$1;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lcom/gunes/tv/VodListFragment$setupCategoryButton$1$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v3, p1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final setupCategoryButton$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 1

    .line 681
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 682
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void

    :cond_0
    const/4 p2, 0x1

    .line 684
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void
.end method

.method private final setupFilterButtons()V
    .locals 2

    .line 959
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->updateFilterButtonStyles()V

    .line 960
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterMovies:Landroid/widget/Button;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 961
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterSeries:Landroid/widget/Button;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method private static final setupFilterButtons$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    .line 960
    const-string p1, "movie"

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->changeFilter(Ljava/lang/String;)V

    return-void
.end method

.method private static final setupFilterButtons$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    .line 961
    const-string/jumbo p1, "series"

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->changeFilter(Ljava/lang/String;)V

    return-void
.end method

.method private final setupPlatformButton()V
    .locals 2

    .line 1050
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 1052
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1059
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    :cond_2
    return-void
.end method

.method private static final setupPlatformButton$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 6

    .line 1053
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    const-string v0, "getViewLifecycleOwner(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/gunes/tv/VodListFragment$setupPlatformButton$1$1;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lcom/gunes/tv/VodListFragment$setupPlatformButton$1$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v3, p1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final setupPlatformButton$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 1

    .line 1060
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedPlatformName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1061
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void

    :cond_0
    const/4 p2, 0x1

    .line 1063
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void
.end method

.method private final setupRecyclerViews()V
    .locals 10

    .line 356
    new-instance v0, Lcom/gunes/tv/VodCategoryAdapter;

    .line 357
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .line 358
    iget-object v2, p0, Lcom/gunes/tv/VodListFragment;->categoryScrollStates:Ljava/util/Map;

    .line 356
    new-instance v3, Lcom/gunes/tv/VodListFragment$setupRecyclerViews$1;

    const/4 v9, 0x0

    invoke-direct {v3, p0, v9}, Lcom/gunes/tv/VodListFragment$setupRecyclerViews$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    new-instance v4, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda22;

    invoke-direct {v4, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/VodListFragment;)V

    new-instance v5, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda33;

    invoke-direct {v5, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda33;-><init>(Lcom/gunes/tv/VodListFragment;)V

    new-instance v6, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda39;

    invoke-direct {v6, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda39;-><init>(Lcom/gunes/tv/VodListFragment;)V

    new-instance v7, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda40;

    invoke-direct {v7, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda40;-><init>(Lcom/gunes/tv/VodListFragment;)V

    new-instance v8, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda41;

    invoke-direct {v8, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda41;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/VodCategoryAdapter;-><init>(Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    .line 397
    new-instance v0, Lcom/gunes/tv/VodGridAdapter;

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda42;-><init>(Lcom/gunes/tv/VodListFragment;)V

    new-instance v2, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda43;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/VodGridAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v0, p0, Lcom/gunes/tv/VodListFragment;->vodGridAdapter:Lcom/gunes/tv/VodGridAdapter;

    .line 402
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 403
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v1, :cond_0

    const-string/jumbo v1, "vodCategoryAdapter"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v9, v1

    :goto_0
    check-cast v9, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v9}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 404
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 405
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    return-void
.end method

.method private static final setupRecyclerViews$lambda$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 1

    const-string v0, "cacheKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->categoryDataCache:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$1(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 366
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->navigateToDetail(Lcom/gunes/tv/VodListSummary;)V

    .line 367
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$2(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    const-string v0, "categoryName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 370
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v0

    iget v1, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->isHidden(Ljava/lang/String;ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 371
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/gunes/tv/HiddenCategoryPinManagerKt;->requireHiddenCategoryPinAccess(Landroidx/fragment/app/Fragment;Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    .line 376
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->selectCategoryAndLoad(Ljava/lang/String;)V

    .line 378
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$2$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    .line 372
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    .line 373
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->selectCategoryAndLoad(Ljava/lang/String;)V

    .line 374
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$3(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "categoryName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 381
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/gunes/tv/HiddenCategoryPinManagerKt;->requireHiddenCategoryPinAccess(Landroidx/fragment/app/Fragment;Lkotlin/jvm/functions/Function0;)V

    .line 392
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$3$0(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 5

    .line 382
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v0

    iget v1, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->toggleHidden(Ljava/lang/String;ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 384
    sget v0, Lcom/gunes/tv/R$string;->toast_category_hidden_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/gunes/tv/VodListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 386
    :cond_0
    sget v0, Lcom/gunes/tv/R$string;->toast_category_shown_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/gunes/tv/VodListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 383
    :goto_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 388
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 389
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    const/4 v0, 0x0

    const-string/jumbo v1, "vodCategoryAdapter"

    if-nez p1, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v2

    iget v3, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/gunes/tv/CategoryPreferenceManager;->getHiddenCategories(ILjava/lang/String;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/gunes/tv/VodCategoryAdapter;->setHiddenCategories(Ljava/util/Set;)V

    .line 390
    iget-object p0, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez p0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v0, p0

    :goto_1
    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter;->notifyDataSetChanged()V

    .line 391
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$4(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 394
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->handleVodLongClick(Lcom/gunes/tv/VodListSummary;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$5(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 398
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->navigateToDetail(Lcom/gunes/tv/VodListSummary;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecyclerViews$lambda$6(Lcom/gunes/tv/VodListFragment;Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 399
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->handleVodLongClick(Lcom/gunes/tv/VodListSummary;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupScrollMenuBehavior()V
    .locals 2

    .line 319
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;-><init>(Lcom/gunes/tv/VodListFragment;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method private final setupSearchButton()V
    .locals 3

    .line 907
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 908
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 909
    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda29;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 910
    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private static final setupSearchButton$lambda$0$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 0

    .line 909
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void
.end method

.method private static final setupSearchButton$lambda$0$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 1

    .line 911
    sget-object p1, Lcom/gunes/tv/VodSearchFragment;->Companion:Lcom/gunes/tv/VodSearchFragment$Companion;

    iget v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodSearchFragment$Companion;->newInstance(I)Lcom/gunes/tv/VodSearchFragment;

    move-result-object p1

    .line 912
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 913
    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 914
    const-string/jumbo p1, "search"

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 915
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final setupSortButton()V
    .locals 2

    .line 921
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnSort:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 922
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnSort:Landroid/widget/Button;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 923
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnSort:Landroid/widget/Button;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda37;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    :cond_1
    return-void
.end method

.method private static final setupSortButton$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/View;)V
    .locals 0

    .line 922
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->showSortMenu(Landroid/view/View;)V

    return-void
.end method

.method private static final setupSortButton$lambda$1(Lcom/gunes/tv/VodListFragment;Landroid/view/View;Z)V
    .locals 0

    .line 923
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void
.end method

.method private final showCategorySelectionDialog(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 690
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 691
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_category_not_found:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 695
    :cond_0
    sget v0, Lcom/gunes/tv/R$string;->ui_show_all:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "getString(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 696
    check-cast p1, Ljava/lang/Iterable;

    .line 1614
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1615
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 696
    invoke-direct {p0, v4}, Lcom/gunes/tv/VodListFragment;->isShowAllSelection(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1615
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1616
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 697
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p1

    iget v3, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-virtual {p1, v2, v3, v4}, Lcom/gunes/tv/CategoryPreferenceManager;->sortCategories(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    .line 698
    invoke-interface {v3, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 700
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$layout;->dialog_category_sort:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 701
    sget v0, Lcom/gunes/tv/R$id;->recycler_categories:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 702
    sget v2, Lcom/gunes/tv/R$id;->btn_close_dialog:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/Button;

    .line 704
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    const-string v2, "create(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 706
    new-instance v9, Landroidx/recyclerview/widget/ItemTouchHelper;

    new-instance v2, Lcom/gunes/tv/VodListFragment$showCategorySelectionDialog$touchHelper$1;

    invoke-direct {v2}, Lcom/gunes/tv/VodListFragment$showCategorySelectionDialog$touchHelper$1;-><init>()V

    check-cast v2, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;

    invoke-direct {v9, v2}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    .line 726
    new-instance v2, Lcom/gunes/tv/CategorySortAdapter;

    new-instance v4, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda8;

    invoke-direct {v4, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;)V

    new-instance v5, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda9;

    invoke-direct {v5, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/VodListFragment;)V

    new-instance v6, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda10;

    invoke-direct {v6, v9}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda10;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper;)V

    new-instance v7, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda12;

    invoke-direct {v7, v0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda12;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/CategorySortAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 754
    new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 755
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 756
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 757
    invoke-virtual {v9, v0}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 759
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda13;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 760
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showCategorySelectionDialog$lambda$1(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "selected"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 729
    invoke-direct {p0, p2}, Lcom/gunes/tv/VodListFragment;->isShowAllSelection(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 730
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->clearCategorySelection()V

    goto :goto_0

    .line 732
    :cond_0
    invoke-direct {p0, p2}, Lcom/gunes/tv/VodListFragment;->selectCategoryAndLoad(Ljava/lang/String;)V

    .line 734
    :goto_0
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 735
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$2(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Lkotlin/Unit;
    .locals 3

    const-string v0, "newList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 737
    check-cast p1, Ljava/lang/Iterable;

    .line 1629
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1630
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 737
    invoke-direct {p0, v2}, Lcom/gunes/tv/VodListFragment;->isShowAllSelection(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1630
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1631
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 738
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p1

    iget v1, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v2, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->saveCategoryOrder(Ljava/util/List;ILjava/lang/String;)V

    .line 739
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-nez p1, :cond_2

    .line 740
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    .line 742
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$3(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "viewHolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 744
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;->startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 745
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$4(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 1

    .line 747
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 748
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda4;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 751
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showCategorySelectionDialog$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 749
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

    .line 759
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private final showError(Z)V
    .locals 10

    .line 1092
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_4

    .line 1094
    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    const-string v2, "getStackTrace(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, [Ljava/lang/Object;

    const/4 v2, 0x1

    invoke-static {p1, v2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/StackTraceElement;

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    .line 1097
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, v2

    .line 1098
    :goto_1
    iget v4, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    iget-object v5, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    .line 1099
    iget-boolean v6, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    iget-boolean v7, p0, Lcom/gunes/tv/VodListFragment;->isBackgroundRefreshing:Z

    .line 1100
    iget-object v8, p0, Lcom/gunes/tv/VodListFragment;->vodCategoryAdapter:Lcom/gunes/tv/VodCategoryAdapter;

    if-nez v8, :cond_3

    const-string/jumbo v8, "vodCategoryAdapter"

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    move-object v2, v8

    :goto_2
    invoke-virtual {v2}, Lcom/gunes/tv/VodCategoryAdapter;->getItemCount()I

    move-result v2

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "showError(true) caller="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", sourceId="

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", selectedCategory="

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", isDataLoaded="

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", isBackgroundRefreshing="

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", adapterCount="

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1095
    const-string v2, "VOD_UI_ERROR"

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1103
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    .line 1104
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1105
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 1106
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 1107
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorTextView:Landroid/widget/TextView;

    sget v0, Lcom/gunes/tv/R$string;->vod_list_error_or_empty:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1109
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1110
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 1111
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    return-void
.end method

.method private final showLoading(Z)V
    .locals 2

    .line 1234
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_1

    .line 1236
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 1237
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    .line 1238
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1239
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 1241
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 1242
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 1243
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_2

    .line 1244
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1246
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private final showMenu()V
    .locals 3

    .line 345
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->chipsContainer:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 346
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 347
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 348
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    check-cast v1, Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x12c

    .line 349
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 350
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    const/4 v0, 0x1

    .line 351
    iput-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isMenuVisible:Z

    return-void
.end method

.method private final showPlatformSelectionDialog(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 764
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 765
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_platform_not_found:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 769
    :cond_0
    sget v0, Lcom/gunes/tv/R$string;->ui_show_all:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "getString(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 770
    check-cast p1, Ljava/lang/Iterable;

    .line 1617
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1618
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 770
    invoke-direct {p0, v4}, Lcom/gunes/tv/VodListFragment;->isShowAllSelection(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1618
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1619
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 771
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p1

    iget v3, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->platformPreferenceKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v2, v3, v4}, Lcom/gunes/tv/CategoryPreferenceManager;->sortCategories(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    .line 772
    invoke-interface {v3, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 774
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$layout;->dialog_category_sort:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 775
    sget v0, Lcom/gunes/tv/R$id;->recycler_categories:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 776
    sget v2, Lcom/gunes/tv/R$id;->btn_close_dialog:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/Button;

    .line 778
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    const-string v2, "create(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 780
    new-instance v9, Landroidx/recyclerview/widget/ItemTouchHelper;

    new-instance v2, Lcom/gunes/tv/VodListFragment$showPlatformSelectionDialog$touchHelper$1;

    invoke-direct {v2}, Lcom/gunes/tv/VodListFragment$showPlatformSelectionDialog$touchHelper$1;-><init>()V

    check-cast v2, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;

    invoke-direct {v9, v2}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    .line 800
    new-instance v2, Lcom/gunes/tv/CategorySortAdapter;

    new-instance v4, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda15;

    invoke-direct {v4, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;)V

    new-instance v5, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda16;

    invoke-direct {v5, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/VodListFragment;)V

    new-instance v6, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda17;

    invoke-direct {v6, v9}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda17;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper;)V

    new-instance v7, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda18;

    invoke-direct {v7, v0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda18;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/CategorySortAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 828
    new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 829
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 830
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 831
    invoke-virtual {v9, v0}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 833
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda19;

    invoke-direct {v0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda19;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 834
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showPlatformSelectionDialog$lambda$1(Lcom/gunes/tv/VodListFragment;Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "selected"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 803
    invoke-direct {p0, p2}, Lcom/gunes/tv/VodListFragment;->isShowAllSelection(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 804
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->clearPlatformSelection()V

    goto :goto_0

    .line 806
    :cond_0
    invoke-direct {p0, p2}, Lcom/gunes/tv/VodListFragment;->selectPlatformAndRefresh(Ljava/lang/String;)V

    .line 808
    :goto_0
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 809
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showPlatformSelectionDialog$lambda$2(Lcom/gunes/tv/VodListFragment;Ljava/util/List;)Lkotlin/Unit;
    .locals 3

    const-string v0, "newList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 811
    check-cast p1, Ljava/lang/Iterable;

    .line 1632
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1633
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 811
    invoke-direct {p0, v2}, Lcom/gunes/tv/VodListFragment;->isShowAllSelection(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1633
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1634
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 812
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getPrefsManager()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p1

    iget v1, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->platformPreferenceKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->saveCategoryOrder(Ljava/util/List;ILjava/lang/String;)V

    .line 813
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-nez p1, :cond_2

    .line 814
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    .line 816
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showPlatformSelectionDialog$lambda$3(Landroidx/recyclerview/widget/ItemTouchHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "viewHolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 818
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;->startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 819
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showPlatformSelectionDialog$lambda$4(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 1

    .line 821
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 822
    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda6;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 825
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showPlatformSelectionDialog$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 823
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final showPlatformSelectionDialog$lambda$5(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 833
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private final showRefreshIndicator(Z)V
    .locals 1

    .line 1251
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-nez v0, :cond_0

    return-void

    .line 1252
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->refreshStatusTextView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private final showSortMenu(Landroid/view/View;)V
    .locals 4

    .line 927
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 928
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v1, Lcom/gunes/tv/R$string;->ui_a_z_s_rala:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {p1, v2, v3, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 929
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v1, Lcom/gunes/tv/R$string;->ui_z_a_s_rala:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    invoke-interface {p1, v2, v3, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 930
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v1, Lcom/gunes/tv/R$string;->ui_son_eklenenler:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x3

    invoke-interface {p1, v2, v3, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 931
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v1, Lcom/gunes/tv/R$string;->ui_lk_eklenenler:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x4

    invoke-interface {p1, v2, v3, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 933
    new-instance p1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda44;

    invoke-direct {p1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda44;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 942
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method private static final showSortMenu$lambda$0(Lcom/gunes/tv/VodListFragment;Landroid/view/MenuItem;)Z
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 934
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 938
    :cond_0
    const-string p1, "date_asc"

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->applySort(Ljava/lang/String;)V

    goto :goto_0

    .line 937
    :cond_1
    const-string p1, "date_desc"

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->applySort(Ljava/lang/String;)V

    goto :goto_0

    .line 936
    :cond_2
    const-string p1, "name_desc"

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->applySort(Ljava/lang/String;)V

    goto :goto_0

    .line 935
    :cond_3
    const-string p1, "name_asc"

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->applySort(Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method private final startBackgroundRefresh()V
    .locals 7

    .line 1069
    iget v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isBackgroundRefreshing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1070
    iput-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->isBackgroundRefreshing:Z

    .line 1071
    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->showRefreshIndicator(Z)V

    .line 1072
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->hideRefreshIndicatorRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1073
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->hideRefreshIndicatorRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/gunes/tv/VodListFragment;->refreshIndicatorMaxVisibleMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1075
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/VodListFragment$startBackgroundRefresh$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/gunes/tv/VodListFragment$startBackgroundRefresh$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method private final updateFilterButtonStyles()V
    .locals 3

    .line 314
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterMovies:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    const-string v2, "movie"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    .line 315
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterSeries:Landroid/widget/Button;

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    const-string/jumbo v2, "series"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/VodListFragment;->updateViewStyle(Landroid/view/View;Z)V

    return-void
.end method

.method private final updateViewStyle(Landroid/view/View;Z)V
    .locals 4

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 284
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 286
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v2, "category_action_active_bg"

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 287
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v2, "category_action_inactive_bg"

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 288
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v2, "category_action_text"

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 306
    :cond_1
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v0

    .line 307
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v1

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 309
    :goto_0
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-void

    .line 291
    :cond_3
    :goto_1
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->categoryActionActiveBackground(Landroid/content/Context;)I

    move-result v1

    .line 292
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/AppColors;->categoryActionInactiveBackground(Landroid/content/Context;)I

    move-result v2

    .line 293
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3, v0}, Lcom/gunes/tv/AppColors;->categoryActionText(Landroid/content/Context;)I

    move-result v0

    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    .line 295
    :goto_2
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 296
    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_5

    .line 297
    move-object p2, p1

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 299
    :cond_5
    instance-of p2, p1, Landroid/widget/ImageView;

    if-eqz p2, :cond_6

    .line 300
    move-object p2, p1

    check-cast p2, Landroid/widget/ImageView;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 302
    :cond_6
    instance-of p2, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz p2, :cond_7

    .line 303
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/material/button/MaterialButton;->setIconTint(Landroid/content/res/ColorStateList;)V

    :cond_7
    :goto_3
    return-void
.end method

.method private static final vodDao_delegate$lambda$0(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getMainActivity()Lcom/gunes/tv/MainActivity;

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
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1328
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1330
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_1

    .line 1331
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 p1, 0x5

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    .line 1332
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanCount(I)V

    :cond_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 102
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 103
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 104
    const-string/jumbo v0, "source_id"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    .line 105
    const-string v0, "initial_filter_type"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 106
    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->currentFilterType:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 115
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentVodListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    .line 116
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentVodListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 3

    .line 1319
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->saveScrollPosition()V

    .line 1320
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->dataJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 1321
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->progressRefreshJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_1

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 1322
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment;->hideRefreshIndicatorRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1323
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 1324
    iput-object v2, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 1

    .line 174
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_0

    .line 175
    iget-boolean p1, p0, Lcom/gunes/tv/VodListFragment;->shouldRestoreFocusOnReturn:Z

    if-eqz p1, :cond_0

    .line 176
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentVodListBinding;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_0

    new-instance v0, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 4

    .line 155
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 159
    const-string v0, "onResume"

    invoke-direct {p0, v0}, Lcom/gunes/tv/VodListFragment;->forceRefreshProgress(Ljava/lang/String;)V

    .line 160
    iget-boolean v0, p0, Lcom/gunes/tv/VodListFragment;->shouldRestoreFocusOnReturn:Z

    if-eqz v0, :cond_0

    .line 161
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->restorePendingFocus()V

    .line 163
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodListFragment;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 6

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 122
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupRecyclerViews()V

    .line 123
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupFilterButtons()V

    .line 124
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupSearchButton()V

    .line 125
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupSortButton()V

    .line 126
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupCategoryButton()V

    .line 127
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupPlatformButton()V

    .line 128
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupScrollMenuBehavior()V

    .line 129
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnGridBack:Landroid/widget/ImageButton;

    if-eqz p1, :cond_0

    new-instance p2, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0}, Lcom/gunes/tv/VodListFragment$$ExternalSyntheticLambda35;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->setupBackPressHandler()V

    .line 134
    iget-boolean p1, p0, Lcom/gunes/tv/VodListFragment;->isDataLoaded:Z

    if-nez p1, :cond_1

    .line 135
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->startBackgroundRefresh()V

    .line 138
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    const-string v0, "initial_filter_type"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, p2

    :goto_0
    if-nez p1, :cond_3

    iget p1, p0, Lcom/gunes/tv/VodListFragment;->sourceId:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    .line 139
    invoke-virtual {p0}, Lcom/gunes/tv/VodListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    const-string v0, "getViewLifecycleOwner(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/gunes/tv/VodListFragment$onViewCreated$2;

    invoke-direct {p1, p0, p2}, Lcom/gunes/tv/VodListFragment$onViewCreated$2;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v3, p1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 147
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment;->selectedCategoryName:Ljava/lang/String;

    if-eqz p1, :cond_4

    .line 148
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/VodListFragment;->loadGridContent(Ljava/lang/String;)V

    return-void

    .line 150
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment;->observeCategories()V

    return-void
.end method
