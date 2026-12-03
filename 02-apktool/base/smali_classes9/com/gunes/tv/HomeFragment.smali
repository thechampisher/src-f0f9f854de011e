.class public final Lcom/gunes/tv/HomeFragment;
.super Landroidx/fragment/app/Fragment;
.source "HomeFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/HomeFragment$Companion;,
        Lcom/gunes/tv/HomeFragment$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2331:1\n295#2,2:2332\n1563#2:2335\n1634#2,3:2336\n1563#2:2339\n1634#2,3:2340\n1563#2:2343\n1634#2,3:2344\n774#2:2347\n865#2,2:2348\n1617#2,9:2350\n1869#2:2359\n1870#2:2361\n1626#2:2362\n1617#2,9:2363\n1869#2:2372\n1870#2:2374\n1626#2:2375\n774#2:2376\n865#2,2:2377\n1617#2,9:2379\n1869#2:2388\n1870#2:2390\n1626#2:2391\n1869#2,2:2392\n360#2,7:2394\n1761#2,3:2401\n1563#2:2404\n1634#2,3:2405\n1563#2:2408\n1634#2,3:2409\n1563#2:2412\n1634#2,3:2413\n1563#2:2416\n1634#2,3:2417\n360#2,7:2420\n1563#2:2427\n1634#2,3:2428\n774#2:2431\n865#2,2:2432\n360#2,7:2434\n1#3:2334\n1#3:2360\n1#3:2373\n1#3:2389\n*S KotlinDebug\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment\n*L\n184#1:2332,2\n627#1:2335\n627#1:2336,3\n673#1:2339\n673#1:2340,3\n699#1:2343\n699#1:2344,3\n1189#1:2347\n1189#1:2348,2\n1190#1:2350,9\n1190#1:2359\n1190#1:2361\n1190#1:2362\n1202#1:2363,9\n1202#1:2372\n1202#1:2374\n1202#1:2375\n1213#1:2376\n1213#1:2377,2\n1214#1:2379,9\n1214#1:2388\n1214#1:2390\n1214#1:2391\n1304#1:2392,2\n1713#1:2394,7\n1960#1:2401,3\n2069#1:2404\n2069#1:2405,3\n2081#1:2408\n2081#1:2409,3\n2091#1:2412\n2091#1:2413,3\n2101#1:2416\n2101#1:2417,3\n2128#1:2420,7\n2143#1:2427\n2143#1:2428,3\n1130#1:2431\n1130#1:2432,2\n1243#1:2434,7\n1190#1:2360\n1202#1:2373\n1214#1:2389\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00d4\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0011\u0008\u0007\u0018\u0000 \u0092\u00012\u00020\u0001:\u0002\u0092\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J&\u0010)\u001a\u0004\u0018\u00010*2\u0006\u0010+\u001a\u00020,2\u0008\u0010-\u001a\u0004\u0018\u00010.2\u0008\u0010/\u001a\u0004\u0018\u000100H\u0016J\u001a\u00101\u001a\u0002022\u0006\u00103\u001a\u00020*2\u0008\u0010/\u001a\u0004\u0018\u000100H\u0016J\u0008\u00104\u001a\u000202H\u0016J\u0010\u00105\u001a\u0002022\u0006\u00106\u001a\u000207H\u0016J\u0006\u00108\u001a\u000202J\u0010\u00109\u001a\u0002072\u0006\u0010:\u001a\u00020\u0007H\u0002J\u0010\u0010;\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010<\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010=\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010>\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010?\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010@\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010A\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010B\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0008\u0010C\u001a\u000202H\u0002J\u0010\u0010D\u001a\u0002022\u0006\u0010E\u001a\u00020FH\u0002J\u0010\u0010G\u001a\u0002022\u0006\u0010E\u001a\u00020FH\u0002J\u0010\u0010H\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0010\u0010K\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0003J\u0008\u0010L\u001a\u000202H\u0003J\u0008\u0010M\u001a\u000202H\u0003J\u001c\u0010N\u001a\u0008\u0012\u0004\u0012\u00020P0O2\u0006\u0010Q\u001a\u00020RH\u0083@\u00a2\u0006\u0002\u0010SJ\u0010\u0010T\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0008\u0010U\u001a\u000202H\u0016J\u0010\u0010V\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010W\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010X\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\"\u0010Y\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020[\u0012\u0004\u0012\u00020\\0Z0O2\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010]\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010^\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010_\u001a\u0002022\u0006\u0010`\u001a\u00020[H\u0002J\u0010\u0010a\u001a\u00020\n2\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010b\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J&\u0010c\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\u000c\u0010e\u001a\u0008\u0012\u0004\u0012\u00020J0O2\u0006\u0010f\u001a\u000207H\u0002J\u001e\u0010g\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\u000c\u0010h\u001a\u0008\u0012\u0004\u0012\u00020P0OH\u0003J\u001e\u0010i\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\u000c\u0010h\u001a\u0008\u0012\u0004\u0012\u00020j0OH\u0003J\u001e\u0010k\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\u000c\u0010h\u001a\u0008\u0012\u0004\u0012\u00020F0OH\u0002J\u0008\u0010l\u001a\u000202H\u0002J\u0010\u0010m\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010n\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010o\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010p\u001a\u0002022\u0006\u0010q\u001a\u00020\u0007H\u0002J\u0018\u0010r\u001a\u0002022\u0006\u0010I\u001a\u00020J2\u0006\u0010f\u001a\u000207H\u0002J\u0010\u0010s\u001a\u0002022\u0006\u0010t\u001a\u00020PH\u0003J.\u0010u\u001a\u00020[2\u0006\u0010v\u001a\u00020R2\u0006\u0010q\u001a\u00020\u00072\u0006\u0010w\u001a\u00020\n2\u000c\u0010x\u001a\u0008\u0012\u0004\u0012\u0002020yH\u0002J\u0010\u0010z\u001a\u0002022\u0006\u0010t\u001a\u00020PH\u0003J\u001a\u0010{\u001a\u0002022\u0006\u0010|\u001a\u00020j2\u0008\u0008\u0002\u0010}\u001a\u000207H\u0003J\u0010\u0010~\u001a\u0002022\u0006\u0010|\u001a\u00020jH\u0003J\u0010\u0010\u007f\u001a\u0002022\u0006\u0010|\u001a\u00020jH\u0003J\u0013\u0010\u0080\u0001\u001a\u0002022\u0008\u0010\u0081\u0001\u001a\u00030\u0082\u0001H\u0002J\u0019\u0010\u0083\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020J2\u0006\u0010f\u001a\u000207H\u0002J\u0011\u0010\u0084\u0001\u001a\u0002022\u0006\u0010t\u001a\u00020PH\u0003J\u0012\u0010\u0085\u0001\u001a\u0002022\u0007\u0010\u0086\u0001\u001a\u00020\u0007H\u0003J\t\u0010\u0087\u0001\u001a\u000202H\u0002J\t\u0010\u0088\u0001\u001a\u000202H\u0002J\u000f\u0010\u0089\u0001\u001a\u0008\u0012\u0004\u0012\u00020J0OH\u0002J\u000f\u0010\u008a\u0001\u001a\u0008\u0012\u0004\u0012\u00020J0OH\u0002J\u0011\u0010\u008b\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0011\u0010\u008c\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0011\u0010\u008d\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0011\u0010\u008e\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0017\u0010\u008f\u0001\u001a\u0008\u0012\u0004\u0012\u00020J0O2\u0006\u0010f\u001a\u000207H\u0002J\"\u0010\u0090\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020J2\u0007\u0010\u0091\u0001\u001a\u0002072\u0006\u0010f\u001a\u000207H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082D\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000b\u001a\u00020\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000f\u0010\u0010\u001a\u0004\u0008\r\u0010\u000eR\u001d\u0010\u0011\u001a\u0004\u0018\u00010\u00128BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0015\u0010\u0010\u001a\u0004\u0008\u0013\u0010\u0014R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010\u001fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010&X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0093\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/HomeFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "gson",
        "Lcom/google/gson/Gson;",
        "RECENTLY_WATCHED_TV_KEY",
        "",
        "RECENTLY_WATCHED_RADIO_KEY",
        "MAX_RECENT_ITEMS",
        "",
        "playerViewModel",
        "Lcom/gunes/tv/PlayerViewModel;",
        "getPlayerViewModel",
        "()Lcom/gunes/tv/PlayerViewModel;",
        "playerViewModel$delegate",
        "Lkotlin/Lazy;",
        "vodDao",
        "Lcom/gunes/tv/VodDao;",
        "getVodDao",
        "()Lcom/gunes/tv/VodDao;",
        "vodDao$delegate",
        "recentlyWatchedMoviesAdapter",
        "Lcom/gunes/tv/VodItemAdapter;",
        "recentlyWatchedSeriesAdapter",
        "webWatchedAdapter",
        "Lcom/gunes/tv/WebWatchAdapter;",
        "webGridAdapter",
        "favoriteChannelsAdapter",
        "Lcom/gunes/tv/ChannelAdapter;",
        "watchlistAdapter",
        "Lcom/gunes/tv/HomeWatchlistAdapter;",
        "watchlistGridAdapter",
        "gridBackCallback",
        "Landroidx/activity/OnBackPressedCallback;",
        "homeScrollLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "loadVodJob",
        "Lkotlinx/coroutines/Job;",
        "loadWebJob",
        "loadWatchlistJob",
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
        "onResume",
        "onHiddenChanged",
        "hidden",
        "",
        "refreshSections",
        "isSectionEnabled",
        "sectionId",
        "setupTopBarAndFilterChips",
        "setupWindowInsetsAndNotch",
        "setupHeroBanner",
        "setupRecentlyWatchedTv",
        "setupFavoriteChannels",
        "setupRecentlyWatchedRadio",
        "setupRecentlyWatchedVod",
        "setupWatchlist",
        "loadAndDisplayWatchlistItems",
        "handleWatchlistItemClick",
        "item",
        "Lcom/gunes/tv/WatchlistItem;",
        "showRemoveWatchlistDialog",
        "showRemoveFavoriteChannelDialog",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "setupRecentlyWatchedWeb",
        "loadAndDisplayRecentlyWatchedWebItems",
        "loadAndDisplayRecentlyWatchedVodItems",
        "loadRecentlyWatchedVodItems",
        "",
        "Lcom/gunes/tv/VodItemWithProgress;",
        "appContext",
        "Landroid/content/Context;",
        "(Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "setupKeyListeners",
        "onDestroyView",
        "setupBottomNavigationFocus",
        "setupInitialFocus",
        "applyHomeSectionsOrderAndVisibility",
        "getVisibleSections",
        "Lkotlin/Pair;",
        "Landroid/widget/TextView;",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "setupSectionNavigation",
        "setupTitleFocusAnimations",
        "applyCategoryFocusAnimation",
        "textView",
        "resolveThemeTextColor",
        "setupGridOverlay",
        "showChannelGrid",
        "title",
        "channels",
        "isRadio",
        "showVodGrid",
        "items",
        "showWebGrid",
        "Lcom/gunes/tv/WebWatchItem;",
        "showWatchlistGrid",
        "hideGrid",
        "applyAnnouncementColors",
        "setupAnnouncementFocus",
        "fetchAnnouncement",
        "showAnnouncementDialog",
        "text",
        "handleChannelClick",
        "handleVodItemClick",
        "vodItemWithProgress",
        "createOptionTextView",
        "context",
        "color",
        "onClick",
        "Lkotlin/Function0;",
        "showRemoveVodItemDialog",
        "playWebItem",
        "webItem",
        "forceFromStart",
        "handleWebWatchItemClick",
        "showRemoveWebWatchItemDialog",
        "addVodToWatchlist",
        "vodItem",
        "Lcom/gunes/tv/VodItem;",
        "showRemoveDialog",
        "removeRecentlyWatchedVodItem",
        "clearAllVodHistory",
        "type",
        "clearAllTvHistory",
        "clearAllRadioHistory",
        "loadRecentlyWatchedTvChannels",
        "loadRecentlyWatchedRadioChannels",
        "saveRecentlyWatchedTvChannel",
        "saveRecentlyWatchedRadioChannel",
        "removeRecentlyWatchedTvChannel",
        "removeRecentlyWatchedRadioChannel",
        "loadFavoriteChannels",
        "toggleFavoriteChannel",
        "isFavorite",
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

.field public static final Companion:Lcom/gunes/tv/HomeFragment$Companion;

.field private static volatile cachedFavoriteChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedMovies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItemWithProgress;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedSeries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItemWithProgress;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedWatchlistItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/WatchlistItem;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedWebItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/WebWatchItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final MAX_RECENT_ITEMS:I

.field private final RECENTLY_WATCHED_RADIO_KEY:Ljava/lang/String;

.field private final RECENTLY_WATCHED_TV_KEY:Ljava/lang/String;

.field private favoriteChannelsAdapter:Lcom/gunes/tv/ChannelAdapter;

.field private gridBackCallback:Landroidx/activity/OnBackPressedCallback;

.field private final gson:Lcom/google/gson/Gson;

.field private homeScrollLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field private loadVodJob:Lkotlinx/coroutines/Job;

.field private loadWatchlistJob:Lkotlinx/coroutines/Job;

.field private loadWebJob:Lkotlinx/coroutines/Job;

.field private final playerViewModel$delegate:Lkotlin/Lazy;

.field private recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

.field private recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

.field private final vodDao$delegate:Lkotlin/Lazy;

.field private watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

.field private watchlistGridAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

.field private webGridAdapter:Lcom/gunes/tv/WebWatchAdapter;

.field private webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;


# direct methods
.method public static synthetic $r8$lambda$-YQGdnru2olLcdVtfo4EVtuK1es(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedVod$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$-ePAVhI065pVekMy5gURAeoSaw4(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$-iEK347JMyHbFqhEE-3aUeDbE_4(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->showWebGrid$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$0i0HFLUpZ53WPhjjA8u7xIGYrcg(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;ZZ)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->showRemoveDialog$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;ZZ)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$0kmq-A3W_LmVJ3KIuq0sLFg_uV0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio$lambda$1$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$17AzONGH5b6Vjd7KtASq-DMSzBY(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$6(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1ci6z6PKfjPAvt1VBnSkxLtTEn0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$7(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2Jfby-A9exyZ_hSPfuRXoVxVYe0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$2KqV68qdGyd31AWYDtGgV9XZzD0(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showChannelGrid$lambda$2(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3y9q7SzIe7wuKYajiKlRiYPhbYU(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->showAnnouncementDialog$lambda$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$414xR6pf0Yexh0CbKq0f2-vqBKc(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv$lambda$1$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$4AEr1gZUqdsZo5wQPgasp3X6QaY(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->showRemoveFavoriteChannelDialog$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4wiKCqopVr6qUFsBF_ojDqtxONI(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->showWatchlistGrid$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$4xnyLUCQGTsMKzaLuJsz7m03WPs(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->showVodGrid$lambda$2(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5-gTANDZJMA9imhtCwn45CVq2Yc(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedVod$lambda$3(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$51ZH9si57Dge3748240Z7HLcmnw(Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/HomeFragment;->setupSectionNavigation$lambda$2(Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$5u2_2B3wS2VZMLHF0284vcP7sBc(Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$2$2(Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$68ftlEy6v9Ta3OR8JjjaT-x6tPA(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->showVodGrid$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6sEK-mYzQJbVbhgQKS8RirXc-8s(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$11$1(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$7-CR5PWKxStsVYf8vNa12oCQwj8(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedVod$lambda$5(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7GBwzdK3-gKaJg6XMh8nnUQzyVA(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$3(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7cr-5g1Z4RjvDPUznznHzAx29HA(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->createOptionTextView$lambda$0$0(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8PKbFoSTMQeSDPTyIaUW92iLZnY(Lcom/gunes/tv/HomeFragment;Landroid/view/View;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupKeyListeners$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8x0fAJFfqqljhysUeUAKOYesooM(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->setupAnnouncementFocus$lambda$2$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$9Zo-mY7sqYTWuo6Fkt7cbRHZ2J4(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$9(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AtLJeOycffMrIxcpsQapnU2Uxxw(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$0$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$E0VUzsMsxDlHFDS8nAedwZWbM5E(Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/HomeFragment;->setupAnnouncementFocus$lambda$2$2(Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$F0eArGdeSf9PxnNuAsiXAKfbuy8(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv$lambda$1$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GBsjyzZlwkFPqPr_dLQmx-DKY3c(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$0$2(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$GOk-vigpOKr2REBdvGskk8XDOEE(FIILandroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/HomeFragment;->setupAnnouncementFocus$lambda$0(FIILandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$HOlNinYT6dM6maH3lFtKYV_mm1U(ZLcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveDialog$lambda$2(ZLcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$IozeLwxkaVYAcJ0c5W4oUq5MX2M(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->showChannelGrid$lambda$3(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$J5XnzNkt8MAJSOg0hy3k6uE7AXE(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->applyCategoryFocusAnimation$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$JAnQvlndJt9nHFdS8scULz8aFFo(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog$lambda$3(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$KDOIdFU0zifD64k402xpZTjfcD0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$4(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LO-6KZNtWXu88xKbyQWvUJQs9Hw(FLandroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$12$0(FLandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$LRf_-Je1_nJCuwetrepCDbDdQW8(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupBottomNavigationFocus$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LjlJ8222wdohCoree1E39kEIQrI(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedWeb$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LnxvasU9-w8Zvwv6I0b6vaamPhE(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedVod$lambda$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$M8bZRApmwFypeSP4N3JKYTxgIvY(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->removeRecentlyWatchedTvChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$M_pdQ_t9nqhDejnZMb71PFaBz54(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->showWebGrid$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Mjo64Zs7LAN-kQpUz2elKjFcZDs(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio$lambda$1$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Ms25ZShw0at7ZYfod_gxzSWt-sg(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->showWatchlistGrid$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OYsDM421i4SQt7lb8Lg03U1CcjQ(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->saveRecentlyWatchedTvChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Rbzy6eUyrXaXSW0dIlJkJHAInlc(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels$lambda$4(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RqybxqvDd8_bKv1qNfy23QpOT7c(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->setupSectionNavigation$lambda$2$0(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Tr5w_ARyxVoNG7S-J-wqMgw45rY(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$3(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$V14j75vA53GFqSLzl1OmgKjTO5k(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$4$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$VUKljdUlfjThwxgeAckqT2JvmLY(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedVod$lambda$4(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Va-wrOrQNtAvpERKhrbEQZMtVAY(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->playerViewModel_delegate$lambda$0(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Vr2qgJahpfr_OpXNjyQ9J-o5OYI(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog$lambda$4(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WJ9Hq8MPdQyhMAvrAF2IfOeaAfM(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->showChannelGrid$lambda$1(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$X-9kyNrm6q2ZsqmeQpISW9Ik-pM(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/HomeFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog$lambda$6(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/HomeFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZKNi1ww-J-rr9G72zGc4AhNL3QE(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupInitialFocus$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_M_kTqCPoSWl5W12EZZiJG9jv0U(Landroid/view/View;IIIILandroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/HomeFragment;->setupWindowInsetsAndNotch$lambda$0(Landroid/view/View;IIIILandroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$a5BxcxpRUGKLWCHQVZFQeUfKaeI(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$4$2(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$cnLn3jRnRb5Yf7o7ulgcqv2TGDM(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showChannelGrid$lambda$0(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dBmaVqZDFh--gHsNQqhpjvVS-tY(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedWeb$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$e3UbjNZZheSdxMRlqe1ggslZPFY(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveVodItemDialog$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$eDuZpunWNry5NaIv4bdSLFBY2lY(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$12$1(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$eqF1IMkKNfonwSNOD5-vLhrmi0k(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->showWatchlistGrid$lambda$2(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fIKd7Zc1tECcbF95_3ljaZMluoY(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$10(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gUBd-i8xqWDF2CaLQnd7ISaItdE(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->showVodGrid$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gc0nnXtKoFIwygrKaqq4MMTQ3Vc(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->vodDao_delegate$lambda$0(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gq-UehwL2KrZyrfkA0jAUs1aBH8(ZLcom/gunes/tv/HomeFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveDialog$lambda$3(ZLcom/gunes/tv/HomeFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$h70hFCmvh1kTi8SvgfnkfDn6PFU(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$2$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$hPPIHAsekRwtc63Fsht6m9XlHPg(Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog$lambda$7(Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hVGsklxM6hHNE2mg4u8-lDcUzOY(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog$lambda$1(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$i3CsI7BkzAPIvZcP0_vLhZMxL5c(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$1(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ifRvUJ076PxQ3vdvYZDrLzjgnfA(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog$lambda$2(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jclogUARiZ9MTDPFpgadzq1tJjE(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedVod$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lFBRosAG7QjeHD4j3_zuMaRc-Ds(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroid/content/Context;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/HomeFragment;->showRemoveVodItemDialog$lambda$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroid/content/Context;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lNn2iPQZl_zjht77jpf3DTTkeMo(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupGridOverlay$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lisZsKK5iIFHogNZraSCg3Z4QTQ(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$lambda$5(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mPWjfUNtkE5KPYaylmU-dq_6Acw(FLandroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$11$0(FLandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$neh9NsO0rze50IhyMAmDPMutKhU(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nf4hKYBYTbVghB8eNM-p1TWWJsU(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupWatchlist$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nj-RAGFfkS3KzRTR85E2mLqaLaQ(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedWeb$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pqrKML5HEwmBgFHRlJzHI-4scjI(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$8(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r1AQc2poWjXHqr5ClSVTW1zMB4k(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->showRemoveWatchlistDialog$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$rIpcw7264raUuCSGM_rffommG6E(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroidx/core/widget/NestedScrollView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/HomeFragment;->setupKeyListeners$lambda$1(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroidx/core/widget/NestedScrollView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rNCVTBT0lx74lyTB6_8oviFcXGc(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner$lambda$5(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rWpQFFyy1zDArtxwM1IcBozBP9Y(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv$lambda$1$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rsa0ZYbBC6zB4THhWXKIcy_7D4Q(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupWatchlist$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sbQ15yjSl-iFH4tkZDq6L-r7tr4(Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->showRemoveVodItemDialog$lambda$3(Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tAxXRyoFYee4nL02FJddN491nXw(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/HomeFragment;->setupAnnouncementFocus$lambda$1(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uQvs4nC0z7UgvudQ-4m52pAwqe0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio$lambda$1$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ujFVGUYEpfJFYUOeC6_cMoOoXNg(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->setupSectionNavigation$lambda$2$2(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vLbL9YXWAUlSDD60BHUTcP3rEuU(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->removeRecentlyWatchedRadioChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$wob1VqWCTtrPNh1hV7OZ6WHWLIU(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels$lambda$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xW7aQIkHXSusBKkpD5usDst4-8o(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->saveRecentlyWatchedRadioChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$xbJF8RBaF2BnWIZ6fJa2KHsIcXA(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/WebWatchItem;Lcom/gunes/tv/HomeFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog$lambda$5(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/WebWatchItem;Lcom/gunes/tv/HomeFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yJms--ICf-qeea0SyZtJ56_HTTo(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupWatchlist$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yqt7iqaONXb4oFNUkfTi3sE2Bks(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeFragment;->showWebGrid$lambda$2(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zQ9YoSLAmbVOK_uNd5ZmJigv_QQ(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zcfBnVYujtqQ_y9x4qAgBjyfuMk(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/content/Context;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/HomeFragment;->showRemoveVodItemDialog$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/content/Context;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/HomeFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/HomeFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/HomeFragment;->Companion:Lcom/gunes/tv/HomeFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/HomeFragment;->$stable:I

    .line 62
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HomeFragment;->cachedMovies:Ljava/util/List;

    .line 64
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HomeFragment;->cachedSeries:Ljava/util/List;

    .line 66
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HomeFragment;->cachedWebItems:Ljava/util/List;

    .line 68
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HomeFragment;->cachedFavoriteChannels:Ljava/util/List;

    .line 70
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HomeFragment;->cachedWatchlistItems:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 73
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    .line 74
    const-string/jumbo v0, "recently_watched_channels"

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_TV_KEY:Ljava/lang/String;

    .line 75
    const-string/jumbo v0, "recently_watched_radios"

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_RADIO_KEY:Ljava/lang/String;

    const/16 v0, 0x14

    .line 76
    iput v0, p0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    .line 78
    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda80;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda80;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    .line 82
    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda81;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda81;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->vodDao$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getCachedMovies$cp()Ljava/util/List;
    .locals 1

    .line 56
    sget-object v0, Lcom/gunes/tv/HomeFragment;->cachedMovies:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getCachedSeries$cp()Ljava/util/List;
    .locals 1

    .line 56
    sget-object v0, Lcom/gunes/tv/HomeFragment;->cachedSeries:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getRecentlyWatchedMoviesAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/VodItemAdapter;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

    return-object p0
.end method

.method public static final synthetic access$getRecentlyWatchedSeriesAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/VodItemAdapter;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

    return-object p0
.end method

.method public static final synthetic access$getVisibleSections(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)Ljava/util/List;
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->getVisibleSections(Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getVodDao(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/VodDao;
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getWatchlistAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/HomeWatchlistAdapter;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/HomeFragment;->watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    return-object p0
.end method

.method public static final synthetic access$getWatchlistGridAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/HomeWatchlistAdapter;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/HomeFragment;->watchlistGridAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    return-object p0
.end method

.method public static final synthetic access$getWebGridAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/WebWatchAdapter;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/HomeFragment;->webGridAdapter:Lcom/gunes/tv/WebWatchAdapter;

    return-object p0
.end method

.method public static final synthetic access$getWebWatchedAdapter$p(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/WebWatchAdapter;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/HomeFragment;->webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;

    return-object p0
.end method

.method public static final synthetic access$hideGrid(Lcom/gunes/tv/HomeFragment;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->hideGrid()V

    return-void
.end method

.method public static final synthetic access$isSectionEnabled(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;)Z
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$loadAndDisplayRecentlyWatchedVodItems(Lcom/gunes/tv/HomeFragment;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedVodItems()V

    return-void
.end method

.method public static final synthetic access$loadAndDisplayWatchlistItems(Lcom/gunes/tv/HomeFragment;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayWatchlistItems()V

    return-void
.end method

.method public static final synthetic access$loadRecentlyWatchedVodItems(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedVodItems(Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setCachedMovies$cp(Ljava/util/List;)V
    .locals 0

    .line 56
    sput-object p0, Lcom/gunes/tv/HomeFragment;->cachedMovies:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setCachedSeries$cp(Ljava/util/List;)V
    .locals 0

    .line 56
    sput-object p0, Lcom/gunes/tv/HomeFragment;->cachedSeries:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setCachedWatchlistItems$cp(Ljava/util/List;)V
    .locals 0

    .line 56
    sput-object p0, Lcom/gunes/tv/HomeFragment;->cachedWatchlistItems:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setCachedWebItems$cp(Ljava/util/List;)V
    .locals 0

    .line 56
    sput-object p0, Lcom/gunes/tv/HomeFragment;->cachedWebItems:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setupHeroBanner(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner(Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$showAnnouncementDialog(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showAnnouncementDialog(Ljava/lang/String;)V

    return-void
.end method

.method private final addVodToWatchlist(Lcom/gunes/tv/VodItem;)V
    .locals 7

    .line 1927
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/HomeFragment$addVodToWatchlist$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/HomeFragment$addVodToWatchlist$1;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final applyAnnouncementColors(Landroid/view/View;)V
    .locals 5

    .line 1483
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1484
    sget v1, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/card/MaterialCardView;

    if-nez v1, :cond_0

    return-void

    .line 1485
    :cond_0
    sget v2, Lcom/gunes/tv/R$id;->announcement_text:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1486
    sget v3, Lcom/gunes/tv/R$id;->announcement_badge:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1488
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, v0}, Lcom/gunes/tv/AppColors;->announcementBackground(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/google/android/material/card/MaterialCardView;->setCardBackgroundColor(I)V

    .line 1489
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v0}, Lcom/gunes/tv/AppColors;->announcementBorder(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    if-eqz v2, :cond_1

    .line 1490
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->announcementText(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    if-eqz v3, :cond_2

    .line 1492
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->announcementBadgeText(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1493
    sget-object v1, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    .line 1495
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/AppColors;->announcementBadgeBackground(Landroid/content/Context;)I

    move-result v2

    const/high16 v4, 0x40c00000    # 6.0f

    .line 1493
    invoke-virtual {v1, v0, v2, v4}, Lcom/gunes/tv/UiColorDrawables;->buildRoundedRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1499
    :cond_2
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupAnnouncementFocus(Landroid/view/View;)V

    return-void
.end method

.method private final applyCategoryFocusAnimation(Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    .line 1308
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPivotX(F)V

    .line 1309
    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method private static final applyCategoryFocusAnimation$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Z)V
    .locals 3

    .line 1310
    const-string v0, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    const-wide/16 v0, 0xc8

    if-eqz p2, :cond_0

    .line 1312
    sget-object p0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v2, "getContext(...)"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1313
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f933333    # 1.15f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 1315
    :cond_0
    move-object p2, p1

    check-cast p2, Landroid/view/View;

    invoke-direct {p0, p2}, Lcom/gunes/tv/HomeFragment;->resolveThemeTextColor(Landroid/view/View;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1316
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private final applyHomeSectionsOrderAndVisibility(Landroid/view/View;)V
    .locals 5

    .line 1159
    sget v0, Lcom/gunes/tv/R$id;->home_content_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1160
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 1161
    :cond_1
    sget-object v2, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->getSections()Ljava/util/List;

    move-result-object v1

    .line 1163
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/HomeSectionConfig;

    .line 1164
    invoke-virtual {v2}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string/jumbo v4, "recent_channels"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto/16 :goto_1

    .line 1165
    :cond_3
    sget v3, Lcom/gunes/tv/R$id;->section_container_recent_channels:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto/16 :goto_2

    .line 1164
    :sswitch_1
    const-string/jumbo v4, "recent_series"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_1

    .line 1168
    :cond_4
    sget v3, Lcom/gunes/tv/R$id;->section_container_recent_series:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    .line 1164
    :sswitch_2
    const-string/jumbo v4, "recent_radios"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_1

    .line 1170
    :cond_5
    sget v3, Lcom/gunes/tv/R$id;->section_container_recent_radios:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    .line 1164
    :sswitch_3
    const-string/jumbo v4, "recent_movies"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_1

    .line 1167
    :cond_6
    sget v3, Lcom/gunes/tv/R$id;->section_container_recent_movies:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    .line 1164
    :sswitch_4
    const-string/jumbo v4, "recent_web"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_1

    .line 1171
    :cond_7
    sget v3, Lcom/gunes/tv/R$id;->section_container_recent_web:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    .line 1164
    :sswitch_5
    const-string/jumbo v4, "watchlist"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_1

    .line 1169
    :cond_8
    sget v3, Lcom/gunes/tv/R$id;->section_container_watchlist:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    .line 1164
    :sswitch_6
    const-string v4, "favorite_channels"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_1

    .line 1166
    :cond_9
    sget v3, Lcom/gunes/tv/R$id;->section_container_favorite_channels:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    :goto_1
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_2

    .line 1164
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1175
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_a

    goto/16 :goto_0

    .line 1176
    :cond_a
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1177
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1179
    invoke-virtual {v2}, Lcom/gunes/tv/HomeSectionConfig;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_2

    const/16 v2, 0x8

    .line 1180
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_0

    :cond_b
    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x782564ed -> :sswitch_6
        -0x10af8a13 -> :sswitch_5
        0x14e29b70 -> :sswitch_4
        0x5e0d91a7 -> :sswitch_3
        0x65c8563c -> :sswitch_2
        0x67bbe8db -> :sswitch_1
        0x6c4d0534 -> :sswitch_0
    .end sparse-switch
.end method

.method private final clearAllRadioHistory()V
    .locals 3

    .line 2033
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched_radios"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2034
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_RADIO_KEY:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2035
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final clearAllTvHistory()V
    .locals 3

    .line 2027
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2028
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_TV_KEY:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2029
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final clearAllVodHistory(Ljava/lang/String;)V
    .locals 8

    .line 2011
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2012
    :cond_0
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;

    const/4 v4, 0x0

    invoke-direct {v1, p0, v0, p1, v4}, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method private final createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "I",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/widget/TextView;"
        }
    .end annotation

    .line 1757
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1758
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1759
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41800000    # 16.0f

    .line 1760
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const p2, 0x800003

    .line 1761
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p2, 0x1e

    const/16 p3, 0x46

    const/16 v1, 0x32

    .line 1762
    invoke-virtual {v0, v1, p2, p3, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1763
    new-instance p2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda41;

    invoke-direct {p2, p4}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda41;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1764
    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    .line 1765
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const p3, 0x101030e

    const/4 p4, 0x1

    invoke-virtual {p1, p3, p2, p4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 1766
    iget p1, p2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    return-object v0
.end method

.method private static final createOptionTextView$lambda$0$0(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    .line 1763
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final fetchAnnouncement(Landroid/view/View;)V
    .locals 13

    .line 1614
    sget v0, Lcom/gunes/tv/R$id;->announcement_text:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    .line 1615
    sget v0, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 1616
    sget v0, Lcom/gunes/tv/R$id;->btn_dismiss_announcement:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const/4 v0, 0x1

    .line 1619
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 1623
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1;

    const/4 v8, 0x0

    const-string v3, "https://raw.githubusercontent.com/Oktay2617/gunestv/refs/heads/main/duyuru.txt"

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1;-><init>(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object v8, v9

    const/4 v9, 0x0

    move-object v7, v0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/PlayerViewModel;

    return-object v0
.end method

.method private final getVisibleSections(Landroid/view/View;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Landroid/widget/TextView;",
            "Landroidx/recyclerview/widget/RecyclerView;",
            ">;>;"
        }
    .end annotation

    .line 1188
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 1189
    :cond_0
    sget-object v1, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->getSections()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2347
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 2348
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/HomeSectionConfig;

    .line 1189
    invoke-virtual {v3}, Lcom/gunes/tv/HomeSectionConfig;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2348
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2349
    :cond_2
    check-cast v1, Ljava/util/List;

    .line 1190
    check-cast v1, Ljava/lang/Iterable;

    .line 2350
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 2359
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 2358
    check-cast v2, Lcom/gunes/tv/HomeSectionConfig;

    .line 1191
    invoke-virtual {v2}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string/jumbo v4, "recent_channels"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto/16 :goto_2

    .line 1192
    :cond_4
    new-instance v3, Lkotlin/Pair;

    sget v2, Lcom/gunes/tv/R$id;->recent_channels_title:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$id;->featured_channels_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 1191
    :sswitch_1
    const-string/jumbo v4, "recent_series"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto/16 :goto_2

    .line 1195
    :cond_5
    new-instance v3, Lkotlin/Pair;

    sget v2, Lcom/gunes/tv/R$id;->series_title:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$id;->series_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 1191
    :sswitch_2
    const-string/jumbo v4, "recent_radios"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto/16 :goto_2

    .line 1197
    :cond_6
    new-instance v3, Lkotlin/Pair;

    sget v2, Lcom/gunes/tv/R$id;->radio_title:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$id;->recently_watched_radios_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 1191
    :sswitch_3
    const-string/jumbo v4, "recent_movies"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_2

    .line 1194
    :cond_7
    new-instance v3, Lkotlin/Pair;

    sget v2, Lcom/gunes/tv/R$id;->movies_title:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$id;->movies_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 1191
    :sswitch_4
    const-string/jumbo v4, "recent_web"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_2

    .line 1198
    :cond_8
    new-instance v3, Lkotlin/Pair;

    sget v2, Lcom/gunes/tv/R$id;->web_watched_title:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$id;->web_watched_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 1191
    :sswitch_5
    const-string/jumbo v4, "watchlist"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_2

    .line 1196
    :cond_9
    new-instance v3, Lkotlin/Pair;

    sget v2, Lcom/gunes/tv/R$id;->watchlist_title:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$id;->watchlist_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 1191
    :sswitch_6
    const-string v4, "favorite_channels"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_2

    .line 1193
    :cond_a
    new-instance v3, Lkotlin/Pair;

    sget v2, Lcom/gunes/tv/R$id;->favorite_channels_title:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$id;->featured_favorites_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2
    if-eqz v3, :cond_3

    .line 2358
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 2362
    :cond_b
    check-cast v0, Ljava/util/List;

    .line 1202
    check-cast v0, Ljava/lang/Iterable;

    .line 2363
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 2372
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 2371
    check-cast v2, Lkotlin/Pair;

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 1203
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1204
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v4, :cond_f

    .line 1205
    invoke-virtual {v4}, Landroid/widget/TextView;->getVisibility()I

    move-result v5

    if-nez v5, :cond_f

    invoke-virtual {v4}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_d

    check-cast v5, Landroid/view/View;

    goto :goto_4

    :cond_d
    move-object v5, v3

    :goto_4
    if-eqz v5, :cond_e

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-ne v5, v6, :cond_e

    goto :goto_5

    :cond_e
    new-instance v5, Lkotlin/Pair;

    invoke-direct {v5, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6

    :cond_f
    :goto_5
    move-object v5, v3

    :goto_6
    if-eqz v5, :cond_c

    .line 2371
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 2375
    :cond_10
    check-cast v1, Ljava/util/List;

    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x782564ed -> :sswitch_6
        -0x10af8a13 -> :sswitch_5
        0x14e29b70 -> :sswitch_4
        0x5e0d91a7 -> :sswitch_3
        0x65c8563c -> :sswitch_2
        0x67bbe8db -> :sswitch_1
        0x6c4d0534 -> :sswitch_0
    .end sparse-switch
.end method

.method private final getVodDao()Lcom/gunes/tv/VodDao;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->vodDao$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VodDao;

    return-object v0
.end method

.method private final handleChannelClick(Lcom/gunes/tv/Channel;Z)V
    .locals 12

    .line 1693
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    :cond_1
    if-eqz p2, :cond_2

    .line 1696
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->saveRecentlyWatchedRadioChannel(Lcom/gunes/tv/Channel;)V

    goto :goto_1

    .line 1698
    :cond_2
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->saveRecentlyWatchedTvChannel(Lcom/gunes/tv/Channel;)V

    .line 1701
    :goto_1
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getStream_type()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "youtube"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_2

    .line 1702
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lcom/gunes/tv/MainActivity;->fetchAndPlayYouTubeLiveStream(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1704
    :cond_4
    :goto_2
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v3, v4}, Lcom/gunes/tv/MainActivityNotificationKt;->showPlaybackNotification(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1706
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1707
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUserAgent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    move-object v3, v0

    check-cast v3, Ljava/util/Map;

    const-string v4, "User-Agent"

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1708
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getReferrer()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    move-object v3, v0

    check-cast v3, Ljava/util/Map;

    const-string v4, "Referer"

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1709
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getOrigin()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    move-object v3, v0

    check-cast v3, Ljava/util/Map;

    const-string v4, "Origin"

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    if-eqz p2, :cond_8

    .line 1711
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedRadioChannels()Ljava/util/List;

    move-result-object v1

    goto :goto_3

    :cond_8
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedTvChannels()Ljava/util/List;

    move-result-object v1

    .line 1712
    :goto_3
    new-instance v3, Ljava/util/ArrayList;

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1713
    check-cast v3, Ljava/util/List;

    .line 2395
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    move v5, v4

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, -0x1

    if-eqz v6, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 2396
    check-cast v6, Lcom/gunes/tv/Channel;

    .line 1713
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_5

    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_a
    move v5, v7

    :goto_5
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-eq v1, v7, :cond_b

    goto :goto_6

    :cond_b
    move-object p1, v2

    :goto_6
    if-eqz p1, :cond_c

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1715
    :cond_c
    new-instance v6, Lcom/gunes/tv/ChannelGenerator;

    invoke-direct {v6, v3, v4}, Lcom/gunes/tv/ChannelGenerator;-><init>(Ljava/util/List;I)V

    .line 1716
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v5

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_d

    move-object v7, v2

    goto :goto_7

    :cond_d
    move-object v7, v0

    :goto_7
    const/16 v10, 0x8

    const/4 v11, 0x0

    const/4 v9, 0x0

    move v8, p2

    invoke-static/range {v5 .. v11}, Lcom/gunes/tv/PlayerViewModel;->load$default(Lcom/gunes/tv/PlayerViewModel;Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;ILjava/lang/Object;)V

    .line 1718
    sget-object p1, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    const/4 p2, 0x1

    invoke-static {p1, v2, p2, v2}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstance$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object p1

    .line 1720
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    .line 1721
    invoke-virtual {p2, v0, v1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    .line 1722
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p2, v0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    .line 1723
    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p2, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 1724
    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 1725
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final handleVodItemClick(Lcom/gunes/tv/VodItemWithProgress;)V
    .locals 16

    .line 1731
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getSourceId()I

    move-result v2

    .line 1732
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v3

    .line 1733
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodItemWithProgress;->getLastPositionMs()J

    move-result-wide v4

    .line 1734
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeNumber()Ljava/lang/Integer;

    move-result-object v6

    .line 1735
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeTitle()Ljava/lang/String;

    move-result-object v7

    .line 1737
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v8, "VOD \u00f6\u011fesi t\u0131kland\u0131: "

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HomeFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1739
    sget-object v1, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    const/16 v14, 0x3e0

    const/4 v15, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v13, "origin_vod"

    invoke-static/range {v1 .. v15}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstanceForVod$default(Lcom/gunes/tv/PlayerFragment$Companion;ILjava/lang/String;JLjava/lang/Integer;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v0

    .line 1748
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/HomeFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    const/high16 v2, 0x10a0000

    const v3, 0x10a0001

    .line 1749
    invoke-virtual {v1, v2, v3, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 1750
    move-object/from16 v2, p0

    check-cast v2, Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 1751
    sget v2, Lcom/gunes/tv/R$id;->main_content:I

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const/4 v1, 0x0

    .line 1752
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 1753
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final handleWatchlistItemClick(Lcom/gunes/tv/WatchlistItem;)V
    .locals 2

    .line 851
    sget-object v0, Lcom/gunes/tv/VodDetailFragment;->Companion:Lcom/gunes/tv/VodDetailFragment$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getSourceId()I

    move-result v1

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getStreamId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/VodDetailFragment$Companion;->newInstance(ILjava/lang/String;)Lcom/gunes/tv/VodDetailFragment;

    move-result-object p1

    .line 852
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 853
    sget v1, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const/4 v0, 0x0

    .line 854
    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 855
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final handleWebWatchItemClick(Lcom/gunes/tv/WebWatchItem;)V
    .locals 1

    const/4 v0, 0x0

    .line 1858
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/HomeFragment;->playWebItem(Lcom/gunes/tv/WebWatchItem;Z)V

    return-void
.end method

.method private final hideGrid()V
    .locals 3

    .line 1473
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    sget v1, Lcom/gunes/tv/R$id;->home_grid_overlay:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1474
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    sget v2, Lcom/gunes/tv/R$id;->home_scroll_view:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 1475
    iput-object v2, p0, Lcom/gunes/tv/HomeFragment;->webGridAdapter:Lcom/gunes/tv/WebWatchAdapter;

    .line 1476
    iput-object v2, p0, Lcom/gunes/tv/HomeFragment;->watchlistGridAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    const/16 v2, 0x8

    .line 1477
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    .line 1478
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1479
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->gridBackCallback:Landroidx/activity/OnBackPressedCallback;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v0}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private final isSectionEnabled(Ljava/lang/String;)Z
    .locals 4

    .line 182
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 183
    :cond_0
    sget-object v2, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->getSections()Ljava/util/List;

    move-result-object v0

    .line 184
    check-cast v0, Ljava/lang/Iterable;

    .line 2332
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/HomeSectionConfig;

    .line 184
    invoke-virtual {v3}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    check-cast v2, Lcom/gunes/tv/HomeSectionConfig;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/gunes/tv/HomeSectionConfig;->isEnabled()Z

    move-result p1

    return p1

    :cond_3
    return v1
.end method

.method private final loadAndDisplayRecentlyWatchedVodItems()V
    .locals 9

    .line 969
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 970
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->loadVodJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 971
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v3, "getViewLifecycleOwner(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedVodItems$1;

    invoke-direct {v1, p0, v0, v2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedVodItems$1;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->loadVodJob:Lkotlinx/coroutines/Job;

    :cond_2
    :goto_0
    return-void
.end method

.method private final loadAndDisplayRecentlyWatchedWebItems()V
    .locals 9

    .line 931
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 932
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->loadWebJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 933
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v3, "getViewLifecycleOwner(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;

    invoke-direct {v1, p0, v0, v2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->loadWebJob:Lkotlinx/coroutines/Job;

    :cond_2
    :goto_0
    return-void
.end method

.method private final loadAndDisplayWatchlistItems()V
    .locals 9

    .line 821
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 822
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->loadWatchlistJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 823
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v3, "getViewLifecycleOwner(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;

    invoke-direct {v1, p0, v0, v2}, Lcom/gunes/tv/HomeFragment$loadAndDisplayWatchlistItems$1;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->loadWatchlistJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final loadFavoriteChannels(Z)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 2105
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 2106
    const-string p1, "global_radio_favorites"

    goto :goto_0

    :cond_0
    const-string p1, "global_tv_favorites"

    :goto_0
    const/4 v1, 0x0

    .line 2107
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2111
    :try_start_0
    new-instance v1, Lcom/gunes/tv/HomeFragment$loadFavoriteChannels$type$1;

    invoke-direct {v1}, Lcom/gunes/tv/HomeFragment$loadFavoriteChannels$type$1;-><init>()V

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment$loadFavoriteChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 2112
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, v0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 2114
    const-string v1, "Global favori JSON ayr\u0131\u015ft\u0131rma hatas\u0131: "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast v0, Ljava/lang/Throwable;

    const-string v1, "HomeFragment"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2115
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_1
    :goto_1
    return-object v0

    .line 2118
    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final loadRecentlyWatchedRadioChannels()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 2050
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched_radios"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2051
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_RADIO_KEY:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2054
    :try_start_0
    new-instance v1, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedRadioChannels$type$1;

    invoke-direct {v1}, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedRadioChannels$type$1;-><init>()V

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedRadioChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 2055
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, v0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Iterable;

    iget v1, p0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2056
    :catch_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0

    .line 2057
    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final loadRecentlyWatchedTvChannels()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 2039
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2040
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_TV_KEY:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2043
    :try_start_0
    new-instance v1, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedTvChannels$type$1;

    invoke-direct {v1}, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedTvChannels$type$1;-><init>()V

    invoke-virtual {v1}, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedTvChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 2044
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, v0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Iterable;

    iget v1, p0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2045
    :catch_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0

    .line 2046
    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final loadRecentlyWatchedVodItems(Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItemWithProgress;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;

    iget v3, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v1, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;

    invoke-direct {v2, v0, v1}, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;-><init>(Lcom/gunes/tv/HomeFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1004
    iget v4, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->label:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v4, :cond_4

    if-eq v4, v6, :cond_3

    if-ne v4, v5, :cond_2

    iget-object v4, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$9:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v6, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$8:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/PlaybackState;

    iget-object v7, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$7:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    iget-object v8, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$6:Ljava/lang/Object;

    check-cast v8, Ljava/util/HashSet;

    iget-object v9, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$5:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$4:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$3:Ljava/lang/Object;

    check-cast v11, Lcom/gunes/tv/CategoryPreferenceManager;

    iget-object v12, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$1:Ljava/lang/Object;

    check-cast v13, Lcom/gunes/tv/VodDao;

    iget-object v14, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$0:Ljava/lang/Object;

    check-cast v14, Landroid/content/Context;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    :cond_1
    move-object v15, v8

    move-object/from16 v16, v12

    move-object/from16 v17, v13

    move-object v8, v4

    move-object v4, v7

    move-object v7, v11

    move-object v11, v14

    goto/16 :goto_4

    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    iget-object v4, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$1:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/VodDao;

    iget-object v6, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$0:Ljava/lang/Object;

    check-cast v6, Landroid/content/Context;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v21, v6

    move-object v6, v1

    move-object/from16 v1, v21

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1005
    invoke-direct {v0}, Lcom/gunes/tv/HomeFragment;->getVodDao()Lcom/gunes/tv/VodDao;

    move-result-object v4

    if-nez v4, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    :cond_5
    move-object/from16 v1, p1

    .line 1006
    iput-object v1, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$0:Ljava/lang/Object;

    iput-object v4, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$1:Ljava/lang/Object;

    iput v6, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->label:I

    const/16 v6, 0x28

    invoke-interface {v4, v6, v2}, Lcom/gunes/tv/VodDao;->getRecentValidPlaybackStates(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_6

    goto/16 :goto_3

    .line 1004
    :cond_6
    :goto_1
    check-cast v6, Ljava/util/List;

    .line 1007
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 1009
    :cond_7
    new-instance v7, Lcom/gunes/tv/CategoryPreferenceManager;

    invoke-direct {v7, v1}, Lcom/gunes/tv/CategoryPreferenceManager;-><init>(Landroid/content/Context;)V

    .line 1010
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 1011
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 1012
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 1014
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move-object v12, v11

    move-object v11, v7

    move-object v7, v12

    move-object v12, v10

    move-object v10, v8

    move-object v8, v12

    move-object v14, v1

    move-object v13, v4

    move-object v12, v6

    :cond_8
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/gunes/tv/PlaybackState;

    .line 1015
    invoke-virtual {v6}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object v4

    .line 1016
    invoke-virtual {v8, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1018
    iput-object v14, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$0:Ljava/lang/Object;

    iput-object v13, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$1:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$2:Ljava/lang/Object;

    iput-object v11, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$3:Ljava/lang/Object;

    iput-object v10, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$4:Ljava/lang/Object;

    iput-object v9, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$5:Ljava/lang/Object;

    iput-object v8, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$6:Ljava/lang/Object;

    iput-object v7, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$7:Ljava/lang/Object;

    iput-object v6, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$8:Ljava/lang/Object;

    iput-object v4, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->L$9:Ljava/lang/Object;

    iput v5, v2, Lcom/gunes/tv/HomeFragment$loadRecentlyWatchedVodItems$1;->label:I

    invoke-static {v13, v4, v2}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolveVodItemForPlaybackStream(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_1

    :goto_3
    return-object v3

    :goto_4
    check-cast v1, Lcom/gunes/tv/VodItem;

    if-nez v1, :cond_9

    goto/16 :goto_7

    .line 1019
    :cond_9
    invoke-static {v11, v7, v1}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->isVodItemHiddenForVisibility(Landroid/content/Context;Lcom/gunes/tv/CategoryPreferenceManager;Lcom/gunes/tv/VodItem;)Z

    move-result v12

    if-nez v12, :cond_c

    move-object v12, v6

    .line 1021
    new-instance v6, Lcom/gunes/tv/VodItemWithProgress;

    move-object v14, v9

    move-object v13, v10

    .line 1024
    invoke-virtual {v12}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v9

    move-object/from16 v18, v11

    move-object/from16 v19, v12

    .line 1025
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v11

    move-object/from16 v20, v13

    .line 1026
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/PlaybackState;->getEpisodeNumber()Ljava/lang/Integer;

    move-result-object v13

    .line 1027
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/PlaybackState;->getEpisodeTitle()Ljava/lang/String;

    move-result-object v19

    move-object/from16 p1, v7

    move-object v7, v1

    move-object/from16 v1, p1

    move-object/from16 p1, v14

    move-object/from16 v14, v19

    .line 1021
    invoke-direct/range {v6 .. v14}, Lcom/gunes/tv/VodItemWithProgress;-><init>(Lcom/gunes/tv/VodItem;Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;)V

    .line 1030
    invoke-virtual {v7}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v8

    const-string v9, "movie"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 1031
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v7

    iget v8, v0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    move-object/from16 v13, v20

    if-ge v7, v8, :cond_b

    .line 1032
    invoke-interface {v13, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_a
    move-object/from16 v13, v20

    .line 1034
    invoke-virtual {v7}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "series"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 1035
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v7

    iget v8, v0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    if-ge v7, v8, :cond_b

    move-object/from16 v14, p1

    .line 1036
    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_b
    :goto_5
    move-object/from16 v14, p1

    .line 1040
    :goto_6
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v6

    iget v7, v0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    if-lt v6, v7, :cond_d

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v6

    iget v7, v0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    if-lt v6, v7, :cond_d

    move-object v10, v13

    move-object v9, v14

    goto :goto_8

    :cond_c
    :goto_7
    move-object v1, v7

    move-object v14, v9

    move-object v13, v10

    move-object/from16 v18, v11

    :cond_d
    move-object v11, v1

    move-object v7, v4

    move-object v10, v13

    move-object v9, v14

    move-object v8, v15

    move-object/from16 v12, v16

    move-object/from16 v13, v17

    move-object/from16 v14, v18

    goto/16 :goto_2

    .line 1045
    :cond_e
    :goto_8
    check-cast v10, Ljava/util/Collection;

    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v10, v9}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method private final playWebItem(Lcom/gunes/tv/WebWatchItem;Z)V
    .locals 22

    if-nez p2, :cond_1

    .line 1822
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->isWatched()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getLastPositionMs()J

    move-result-wide v0

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v0, 0x0

    :goto_1
    move-wide v6, v0

    .line 1823
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getPlaybackMode()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Web izlenen \u00f6\u011fe ba\u015flat\u0131l\u0131yor: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " pos="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " mode="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HomeFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1825
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getPlaybackMode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "iframe"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1826
    sget-object v2, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    .line 1827
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getMediaUrl()Ljava/lang/String;

    move-result-object v3

    .line 1828
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 1829
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getExtraHeaders()Ljava/util/Map;

    move-result-object v5

    .line 1831
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v8

    .line 1832
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getId()Ljava/lang/String;

    move-result-object v9

    .line 1833
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getPageUrl()Ljava/lang/String;

    move-result-object v10

    const v20, 0xff80

    const/16 v21, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 1826
    invoke-static/range {v2 .. v21}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstanceForIframe$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v0

    goto :goto_2

    .line 1836
    :cond_2
    sget-object v2, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    .line 1837
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getMediaUrl()Ljava/lang/String;

    move-result-object v3

    .line 1838
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 1839
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getExtraHeaders()Ljava/util/Map;

    move-result-object v5

    move-wide v7, v6

    .line 1840
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getSubtitles()Ljava/util/List;

    move-result-object v6

    .line 1842
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v9

    .line 1843
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getId()Ljava/lang/String;

    move-result-object v10

    .line 1844
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/WebWatchItem;->getPageUrl()Ljava/lang/String;

    move-result-object v11

    const v20, 0xff00

    const/16 v21, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 1836
    invoke-static/range {v2 .. v21}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstanceForDirectMedia$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v0

    .line 1848
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/HomeFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    const/high16 v2, 0x10a0000

    const v3, 0x10a0001

    .line 1849
    invoke-virtual {v1, v2, v3, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 1850
    move-object/from16 v2, p0

    check-cast v2, Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 1851
    sget v2, Lcom/gunes/tv/R$id;->main_content:I

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const/4 v1, 0x0

    .line 1852
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 1853
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method static synthetic playWebItem$default(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 1821
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->playWebItem(Lcom/gunes/tv/WebWatchItem;Z)V

    return-void
.end method

.method private static final playerViewModel_delegate$lambda$0(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 79
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.gunes.tv.MainActivity"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/gunes/tv/MainActivity;

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method private final removeRecentlyWatchedRadioChannel(Lcom/gunes/tv/Channel;)V
    .locals 4

    .line 2095
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched_radios"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2096
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedRadioChannels()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 2097
    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda25;

    invoke-direct {v2, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 2098
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_RADIO_KEY:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2100
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    sget v2, Lcom/gunes/tv/R$id;->recently_watched_radios_recycler:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    instance-of v2, p1, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v2, :cond_1

    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/ChannelAdapter;

    :cond_1
    if-eqz v0, :cond_3

    const/4 p1, 0x1

    .line 2101
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 2416
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 2417
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2418
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 2101
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    .line 2418
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2419
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 2416
    check-cast v2, Ljava/lang/Iterable;

    .line 2101
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    :cond_3
    return-void
.end method

.method private static final removeRecentlyWatchedRadioChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2097
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final removeRecentlyWatchedTvChannel(Lcom/gunes/tv/Channel;)V
    .locals 4

    .line 2085
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2086
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedTvChannels()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 2087
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda40;

    invoke-direct {v3, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda40;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 2088
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_TV_KEY:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v3, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2090
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    sget v3, Lcom/gunes/tv/R$id;->featured_channels_recycler:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    instance-of v3, p1, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v3, :cond_1

    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/ChannelAdapter;

    :cond_1
    if-eqz v0, :cond_3

    .line 2091
    invoke-direct {p0, v2}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 2412
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 2413
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2414
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 2091
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    .line 2414
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2415
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 2412
    check-cast v2, Ljava/lang/Iterable;

    .line 2091
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    :cond_3
    return-void
.end method

.method private static final removeRecentlyWatchedTvChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2087
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final removeRecentlyWatchedVodItem(Lcom/gunes/tv/VodItemWithProgress;)V
    .locals 7

    .line 1999
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/HomeFragment$removeRecentlyWatchedVodItem$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/HomeFragment$removeRecentlyWatchedVodItem$1;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final resolveThemeTextColor(Landroid/view/View;)I
    .locals 2

    .line 1322
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "getContext(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method private final saveRecentlyWatchedRadioChannel(Lcom/gunes/tv/Channel;)V
    .locals 4

    .line 2073
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched_radios"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2074
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedRadioChannels()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 2075
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda27;

    invoke-direct {v3, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 2076
    invoke-interface {v1, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 2077
    check-cast v1, Ljava/lang/Iterable;

    iget p1, p0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    invoke-static {v1, p1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    .line 2078
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_RADIO_KEY:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2080
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget v2, Lcom/gunes/tv/R$id;->recently_watched_radios_recycler:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/ChannelAdapter;

    :cond_1
    if-eqz v1, :cond_3

    const/4 v0, 0x1

    .line 2081
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2408
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 2409
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2410
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 2081
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    .line 2410
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2411
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 2408
    check-cast v2, Ljava/lang/Iterable;

    .line 2081
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    :cond_3
    return-void
.end method

.method private static final saveRecentlyWatchedRadioChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2075
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final saveRecentlyWatchedTvChannel(Lcom/gunes/tv/Channel;)V
    .locals 4

    .line 2061
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2062
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedTvChannels()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 2063
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda13;

    invoke-direct {v3, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 2064
    invoke-interface {v1, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 2065
    check-cast v1, Ljava/lang/Iterable;

    iget p1, p0, Lcom/gunes/tv/HomeFragment;->MAX_RECENT_ITEMS:I

    invoke-static {v1, p1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    .line 2066
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->RECENTLY_WATCHED_TV_KEY:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v3, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2068
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget v3, Lcom/gunes/tv/R$id;->featured_channels_recycler:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v3, v0, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v3, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/ChannelAdapter;

    :cond_1
    if-eqz v1, :cond_3

    .line 2069
    invoke-direct {p0, v2}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2404
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 2405
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2406
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 2069
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    .line 2406
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2407
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 2404
    check-cast v2, Ljava/lang/Iterable;

    .line 2069
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    :cond_3
    return-void
.end method

.method private static final saveRecentlyWatchedTvChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2063
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final setupAnnouncementFocus(Landroid/view/View;)V
    .locals 8

    .line 1503
    sget v0, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/card/MaterialCardView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1504
    :cond_0
    sget v1, Lcom/gunes/tv/R$id;->btn_dismiss_announcement:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1505
    invoke-virtual {v0}, Lcom/google/android/material/card/MaterialCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 1506
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0}, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/gunes/tv/AppColors;->announcementBorder(Landroid/content/Context;)I

    move-result v3

    .line 1507
    const-string v4, "#FFD54F"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    .line 1509
    invoke-virtual {v0, v5}, Lcom/google/android/material/card/MaterialCardView;->setFocusable(Z)V

    const/4 v6, 0x0

    .line 1510
    invoke-virtual {v0, v6}, Lcom/google/android/material/card/MaterialCardView;->setFocusableInTouchMode(Z)V

    .line 1511
    new-instance v7, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda88;

    invoke-direct {v7, v2, v4, v3}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda88;-><init>(FII)V

    invoke-virtual {v0, v7}, Lcom/google/android/material/card/MaterialCardView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1535
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda95;

    invoke-direct {v3, p1, p0, v1, v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda95;-><init>(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Lcom/google/android/material/card/MaterialCardView;)V

    invoke-virtual {v0, v3}, Lcom/google/android/material/card/MaterialCardView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    if-eqz v1, :cond_1

    .line 1565
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1566
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1567
    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x40200000    # 2.5f

    mul-float/2addr v7, v2

    float-to-int v7, v7

    .line 1568
    invoke-virtual {v3, v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1570
    invoke-virtual {v1, v5}, Landroid/view/View;->setFocusable(Z)V

    .line 1571
    invoke-virtual {v1, v6}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 1572
    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda1;

    invoke-direct {v4, v2, v3}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda1;-><init>(FLandroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1582
    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0, p1, p0, v1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static final setupAnnouncementFocus$lambda$0(FIILandroid/view/View;Z)V
    .locals 3

    .line 1512
    instance-of v0, p3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v0, :cond_0

    check-cast p3, Lcom/google/android/material/card/MaterialCardView;

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    if-nez p3, :cond_1

    return-void

    .line 1513
    :cond_1
    invoke-virtual {p3}, Lcom/google/android/material/card/MaterialCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v0, 0x96

    if-eqz p4, :cond_2

    .line 1515
    invoke-virtual {p3}, Lcom/google/android/material/card/MaterialCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const p4, 0x3f833333    # 1.025f

    .line 1516
    invoke-virtual {p2, p4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 1517
    invoke-virtual {p2, p4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 p4, 0x41400000    # 12.0f

    mul-float/2addr p4, p0

    .line 1518
    invoke-virtual {p2, p4}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 1519
    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 1520
    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p0, p2

    float-to-int p0, p0

    .line 1521
    invoke-virtual {p3, p0}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    .line 1522
    invoke-virtual {p3, p1}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    return-void

    .line 1524
    :cond_2
    invoke-virtual {p3}, Lcom/google/android/material/card/MaterialCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p4, 0x3f800000    # 1.0f

    .line 1525
    invoke-virtual {p1, p4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1526
    invoke-virtual {p1, p4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    .line 1527
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1528
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1529
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    mul-float/2addr p0, p4

    float-to-int p0, p0

    .line 1530
    invoke-virtual {p3, p0}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    .line 1531
    invoke-virtual {p3, p2}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    return-void
.end method

.method private static final setupAnnouncementFocus$lambda$1(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1536
    invoke-virtual {p6}, Landroid/view/KeyEvent;->getAction()I

    move-result p4

    if-nez p4, :cond_5

    const/16 p4, 0x13

    const/4 p6, 0x1

    if-eq p5, p4, :cond_3

    const/16 p4, 0x14

    if-eq p5, p4, :cond_2

    const/16 p0, 0x16

    if-eq p5, p0, :cond_1

    const/16 p0, 0x17

    if-eq p5, p0, :cond_0

    const/16 p0, 0x42

    if-eq p5, p0, :cond_0

    goto :goto_0

    .line 1556
    :cond_0
    invoke-virtual {p3}, Lcom/google/android/material/card/MaterialCardView;->performClick()Z

    return p6

    :cond_1
    if-eqz p2, :cond_5

    .line 1550
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_5

    .line 1551
    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    return p6

    .line 1543
    :cond_2
    invoke-direct {p1, p0}, Lcom/gunes/tv/HomeFragment;->getVisibleSections(Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/Pair;

    if-eqz p0, :cond_5

    .line 1545
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    return p6

    .line 1539
    :cond_3
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_4
    return p6

    :cond_5
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupAnnouncementFocus$lambda$2$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 3

    .line 1573
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v0, 0x96

    if-eqz p3, :cond_0

    .line 1575
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const v2, 0x3f99999a    # 1.2f

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr p0, v2

    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1576
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 1578
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p0, 0x0

    .line 1579
    invoke-virtual {p2, p0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static final setupAnnouncementFocus$lambda$2$2(Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1583
    invoke-virtual {p6}, Landroid/view/KeyEvent;->getAction()I

    move-result p4

    if-nez p4, :cond_3

    const/16 p4, 0x17

    const/4 p6, 0x1

    if-eq p5, p4, :cond_2

    const/16 p4, 0x42

    if-eq p5, p4, :cond_2

    packed-switch p5, :pswitch_data_0

    goto :goto_1

    .line 1586
    :pswitch_0
    invoke-virtual {p0}, Lcom/google/android/material/card/MaterialCardView;->requestFocus()Z

    return p6

    .line 1595
    :pswitch_1
    invoke-direct {p2, p1}, Lcom/gunes/tv/HomeFragment;->getVisibleSections(Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/Pair;

    if-eqz p0, :cond_3

    .line 1597
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    return p6

    .line 1590
    :pswitch_2
    sget p0, Lcom/gunes/tv/R$id;->btn_hero_watchlist:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 1591
    :cond_0
    sget p0, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1
    :goto_0
    return p6

    .line 1602
    :cond_2
    invoke-virtual {p3}, Landroid/view/View;->performClick()Z

    return p6

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final setupBottomNavigationFocus(Landroid/view/View;)V
    .locals 1

    .line 1114
    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final setupBottomNavigationFocus$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 1

    .line 1115
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1116
    sget v0, Lcom/gunes/tv/R$id;->bottom_navigation:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 1117
    sget v0, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    .line 1118
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 1119
    sget p1, Lcom/gunes/tv/R$id;->announcement_card:I

    goto :goto_0

    .line 1121
    :cond_0
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_play:I

    .line 1118
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setNextFocusUpId(I)V

    :cond_1
    return-void
.end method

.method private final setupFavoriteChannels(Landroid/view/View;)V
    .locals 14

    .line 652
    sget v0, Lcom/gunes/tv/R$id;->featured_favorites_recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 653
    :cond_0
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 655
    invoke-direct {p0, v3}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v1

    .line 656
    sput-object v1, Lcom/gunes/tv/HomeFragment;->cachedFavoriteChannels:Ljava/util/List;

    .line 657
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->favoriteChannelsAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v2, :cond_1

    .line 658
    new-instance v4, Lcom/gunes/tv/ChannelAdapter;

    .line 659
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v5

    .line 658
    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v7, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda7;

    invoke-direct {v7, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v8, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda8;

    invoke-direct {v8, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/HomeFragment;)V

    const/16 v12, 0x70

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v4, p0, Lcom/gunes/tv/HomeFragment;->favoriteChannelsAdapter:Lcom/gunes/tv/ChannelAdapter;

    .line 666
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    goto :goto_2

    .line 668
    :cond_1
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    iget-object v4, p0, Lcom/gunes/tv/HomeFragment;->favoriteChannelsAdapter:Lcom/gunes/tv/ChannelAdapter;

    const/4 v5, 0x0

    const-string v6, "favoriteChannelsAdapter"

    if-nez v4, :cond_2

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v5

    :cond_2
    if-eq v2, v4, :cond_4

    .line 669
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->favoriteChannelsAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v2, :cond_3

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v5

    :cond_3
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 671
    :cond_4
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->favoriteChannelsAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez v2, :cond_5

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    move-object v5, v2

    .line 673
    :goto_0
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 2339
    new-instance v4, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 2340
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 2341
    check-cast v6, Lcom/gunes/tv/Channel;

    .line 673
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    .line 2341
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2342
    :cond_6
    check-cast v4, Ljava/util/List;

    .line 2339
    check-cast v4, Ljava/lang/Iterable;

    .line 673
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v2

    .line 671
    invoke-virtual {v5, v1, v2}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    .line 677
    :goto_2
    sget v2, Lcom/gunes/tv/R$id;->favorite_channels_title:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 678
    sget v4, Lcom/gunes/tv/R$id;->section_container_favorite_channels:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 679
    const-string v4, "favorite_channels"

    invoke-direct {p0, v4}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result v4

    .line 680
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    const/16 v3, 0x8

    :goto_3
    if-eqz p1, :cond_8

    .line 683
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    if-eqz v2, :cond_9

    .line 684
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 685
    :cond_9
    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    if-eqz v2, :cond_a

    .line 688
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a
    :goto_4
    return-void
.end method

.method private static final setupFavoriteChannels$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 660
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/HomeFragment;->handleChannelClick(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupFavoriteChannels$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 662
    invoke-direct {p0, p1, p2, v0}, Lcom/gunes/tv/HomeFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V

    .line 663
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupFavoriteChannels$lambda$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 664
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveFavoriteChannelDialog(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupFavoriteChannels$lambda$4(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    const/4 p2, 0x0

    .line 689
    invoke-direct {p0, p2}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v0

    .line 690
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p2}, Lcom/gunes/tv/HomeFragment;->showChannelGrid(Ljava/lang/String;Ljava/util/List;Z)V

    :cond_0
    return-void
.end method

.method private final setupGridOverlay(Landroid/view/View;)V
    .locals 3

    .line 1329
    new-instance v0, Lcom/gunes/tv/HomeFragment$setupGridOverlay$1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$setupGridOverlay$1;-><init>(Lcom/gunes/tv/HomeFragment;)V

    check-cast v0, Landroidx/activity/OnBackPressedCallback;

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->gridBackCallback:Landroidx/activity/OnBackPressedCallback;

    .line 1334
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->gridBackCallback:Landroidx/activity/OnBackPressedCallback;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 1337
    sget v0, Lcom/gunes/tv/R$id;->grid_overlay_back:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda64;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda64;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupGridOverlay$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    .line 1337
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->hideGrid()V

    return-void
.end method

.method private final setupHeroBanner(Landroid/view/View;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 405
    sget v2, Lcom/gunes/tv/R$id;->hero_banner_card:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_a

    .line 406
    :cond_0
    sget v3, Lcom/gunes/tv/R$id;->iv_hero_backdrop:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 407
    sget v4, Lcom/gunes/tv/R$id;->tv_hero_eyebrow:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 408
    sget v5, Lcom/gunes/tv/R$id;->tv_hero_title:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 409
    sget v6, Lcom/gunes/tv/R$id;->tv_hero_meta:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 410
    sget v7, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 411
    sget v8, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/google/android/material/button/MaterialButton;

    .line 412
    sget v9, Lcom/gunes/tv/R$id;->btn_hero_watchlist:I

    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 413
    sget v10, Lcom/gunes/tv/R$id;->btn_hero_watchlist:I

    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Lcom/google/android/material/button/MaterialButton;

    .line 415
    sget-object v11, Lcom/gunes/tv/HomeFragment;->cachedSeries:Ljava/util/List;

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gunes/tv/VodItemWithProgress;

    if-nez v11, :cond_1

    sget-object v11, Lcom/gunes/tv/HomeFragment;->cachedMovies:Ljava/util/List;

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gunes/tv/VodItemWithProgress;

    :cond_1
    if-nez v11, :cond_2

    .line 416
    invoke-direct {v0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedTvChannels()Ljava/util/List;

    move-result-object v13

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/gunes/tv/Channel;

    goto :goto_0

    :cond_2
    const/4 v13, 0x0

    .line 418
    :goto_0
    const-string v14, "getString(...)"

    if-eqz v11, :cond_14

    .line 419
    invoke-virtual {v11}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v13

    if-eqz v4, :cond_4

    .line 420
    invoke-virtual {v13}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v15, "series"

    invoke-static {v12, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 421
    sget v12, Lcom/gunes/tv/R$string;->home_hero_continue_series:I

    invoke-virtual {v0, v12}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    goto :goto_1

    .line 423
    :cond_3
    sget v12, Lcom/gunes/tv/R$string;->home_hero_continue_movie:I

    invoke-virtual {v0, v12}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    .line 420
    :goto_1
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    if-eqz v5, :cond_5

    .line 425
    invoke-virtual {v13}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 426
    :cond_5
    invoke-virtual {v11}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeTitle()Ljava/lang/String;

    move-result-object v4

    const-string v5, " \u00b7 "

    if-eqz v4, :cond_6

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_6
    const/4 v4, 0x0

    :goto_2
    const-string v12, ""

    if-nez v4, :cond_7

    move-object v4, v12

    .line 427
    :cond_7
    invoke-virtual {v13}, Lcom/gunes/tv/VodItem;->getYear()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v17, v12

    if-eqz v15, :cond_8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_3

    :cond_8
    const/4 v12, 0x0

    :goto_3
    if-nez v12, :cond_9

    move-object/from16 v12, v17

    .line 428
    :cond_9
    invoke-virtual {v13}, Lcom/gunes/tv/VodItem;->getImdb()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_a

    move-object/from16 v18, v13

    new-instance v13, Ljava/lang/StringBuilder;

    move-object/from16 v19, v9

    const-string/jumbo v9, "\u2605 "

    invoke-direct {v13, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v16, v5

    goto :goto_4

    :cond_a
    move-object/from16 v19, v9

    move-object/from16 v18, v13

    const/16 v16, 0x0

    :goto_4
    if-nez v16, :cond_b

    move-object/from16 v5, v17

    goto :goto_5

    :cond_b
    move-object/from16 v5, v16

    .line 429
    :goto_5
    sget v9, Lcom/gunes/tv/R$string;->home_hero_progress_format:I

    invoke-virtual {v11}, Lcom/gunes/tv/VodItemWithProgress;->getProgressPercentage()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v0, v9, v13}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v6, :cond_c

    .line 430
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_c
    if-eqz v8, :cond_d

    .line 431
    sget v4, Lcom/gunes/tv/R$string;->home_hero_continue_now:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v8, v4}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    :cond_d
    if-eqz v10, :cond_e

    const/4 v4, 0x0

    .line 432
    invoke-virtual {v10, v4}, Lcom/google/android/material/button/MaterialButton;->setVisibility(I)V

    :cond_e
    if-eqz v10, :cond_f

    .line 433
    sget v4, Lcom/gunes/tv/R$string;->home_hero_my_list:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v10, v4}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    if-eqz v3, :cond_11

    .line 435
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/VodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_11

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_10

    goto :goto_6

    .line 436
    :cond_10
    move-object v4, v0

    check-cast v4, Landroidx/fragment/app/Fragment;

    invoke-static {v4}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;

    move-result-object v4

    .line 437
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/VodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v4

    .line 438
    invoke-virtual {v4}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v4

    check-cast v4, Lcom/bumptech/glide/RequestBuilder;

    .line 439
    invoke-virtual {v4, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_11
    :goto_6
    if-eqz v7, :cond_12

    .line 442
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda51;

    invoke-direct {v3, v0, v11}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda51;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)V

    invoke-virtual {v7, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 445
    :cond_12
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda54;

    invoke-direct {v3, v0, v11}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda54;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v19, :cond_13

    .line 448
    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda56;

    invoke-direct {v2, v1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda56;-><init>(Landroid/view/View;)V

    move-object/from16 v9, v19

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_9

    :cond_13
    move-object/from16 v9, v19

    goto/16 :goto_9

    :cond_14
    if-eqz v13, :cond_1f

    if-eqz v4, :cond_15

    .line 455
    sget v11, Lcom/gunes/tv/R$string;->home_hero_live_broadcast:I

    invoke-virtual {v0, v11}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_15
    if-eqz v5, :cond_16

    .line 456
    invoke-virtual {v13}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_16
    if-eqz v6, :cond_18

    .line 457
    invoke-virtual {v13}, Lcom/gunes/tv/Channel;->getCurrentEpg()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_17

    goto :goto_7

    :cond_17
    sget v4, Lcom/gunes/tv/R$string;->home_hero_live_streaming:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_7
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_18
    if-eqz v8, :cond_19

    .line 458
    sget v4, Lcom/gunes/tv/R$string;->home_hero_watch_live:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v8, v4}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    :cond_19
    if-eqz v10, :cond_1a

    const/4 v4, 0x0

    .line 459
    invoke-virtual {v10, v4}, Lcom/google/android/material/button/MaterialButton;->setVisibility(I)V

    :cond_1a
    if-eqz v10, :cond_1b

    .line 460
    sget v4, Lcom/gunes/tv/R$string;->home_hero_favorite:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v10, v4}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    :cond_1b
    if-eqz v3, :cond_1d

    .line 462
    invoke-virtual {v13}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_1d

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_1c

    goto :goto_8

    .line 463
    :cond_1c
    move-object v4, v0

    check-cast v4, Landroidx/fragment/app/Fragment;

    invoke-static {v4}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;

    move-result-object v4

    .line 464
    invoke-virtual {v13}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v4

    .line 465
    invoke-virtual {v4}, Lcom/bumptech/glide/RequestBuilder;->fitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v4

    check-cast v4, Lcom/bumptech/glide/RequestBuilder;

    .line 466
    invoke-virtual {v4, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_1d
    :goto_8
    if-eqz v7, :cond_1e

    .line 468
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda57;

    invoke-direct {v3, v0, v13}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda57;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v7, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 471
    :cond_1e
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda58;

    invoke-direct {v3, v0, v13}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda58;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v9, :cond_29

    .line 474
    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda59;

    invoke-direct {v2, v0, v13}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda59;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_9

    :cond_1f
    if-eqz v4, :cond_20

    .line 484
    sget v11, Lcom/gunes/tv/R$string;->home_hero_welcome:I

    invoke-virtual {v0, v11}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_20
    if-eqz v5, :cond_21

    .line 485
    sget v4, Lcom/gunes/tv/R$string;->home_hero_add_first_list_title:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_21
    if-eqz v6, :cond_22

    .line 486
    sget v4, Lcom/gunes/tv/R$string;->home_hero_add_first_list_desc:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_22
    if-eqz v8, :cond_23

    .line 487
    sget v4, Lcom/gunes/tv/R$string;->home_hero_add_list_btn:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v8, v4}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    :cond_23
    if-eqz v10, :cond_24

    const/4 v4, 0x0

    .line 488
    invoke-virtual {v10, v4}, Lcom/google/android/material/button/MaterialButton;->setVisibility(I)V

    :cond_24
    if-eqz v10, :cond_25

    .line 489
    sget v4, Lcom/gunes/tv/R$string;->home_hero_browse_web_btn:I

    invoke-virtual {v0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v10, v4}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    :cond_25
    if-eqz v3, :cond_26

    .line 491
    sget v4, Lcom/gunes/tv/R$drawable;->bg_zap_banner:I

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_26
    if-eqz v3, :cond_27

    .line 492
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 494
    :cond_27
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda60;

    invoke-direct {v3, v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda60;-><init>(Lcom/gunes/tv/HomeFragment;)V

    if-eqz v7, :cond_28

    .line 502
    invoke-virtual {v7, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 503
    :cond_28
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v9, :cond_29

    .line 505
    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda61;

    invoke-direct {v2, v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda61;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_29
    :goto_9
    const/4 v2, 0x1

    if-eqz v7, :cond_2a

    .line 511
    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 512
    invoke-virtual {v7, v2}, Landroid/view/View;->setFocusable(Z)V

    const/4 v4, 0x0

    .line 513
    invoke-virtual {v7, v4}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 514
    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda62;

    invoke-direct {v4, v3}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda62;-><init>(F)V

    invoke-virtual {v7, v4}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 529
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda63;

    invoke-direct {v3, v1, v0, v7}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda63;-><init>(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    invoke-virtual {v7, v3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_2a
    if-eqz v9, :cond_2b

    .line 567
    invoke-virtual {v9}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 568
    invoke-virtual {v9, v2}, Landroid/view/View;->setFocusable(Z)V

    const/4 v4, 0x0

    .line 569
    invoke-virtual {v9, v4}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 570
    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda52;

    invoke-direct {v2, v3}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda52;-><init>(F)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 586
    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;

    invoke-direct {v2, v1, v0, v9}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;-><init>(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_2b
    :goto_a
    return-void
.end method

.method private static final setupHeroBanner$lambda$10(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    .line 506
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getBottomNavigation$app_release()Lcom/gunes/tv/CustomBottomNavBar;

    move-result-object p0

    if-eqz p0, :cond_1

    sget p1, Lcom/gunes/tv/R$id;->nav_web:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CustomBottomNavBar;->setSelectedItemId(I)V

    :cond_1
    return-void
.end method

.method private static final setupHeroBanner$lambda$11$0(FLandroid/view/View;Z)V
    .locals 3

    .line 515
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v0, 0x96

    if-eqz p2, :cond_0

    .line 517
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const v2, 0x3f8a3d71    # 1.08f

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, p0

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 518
    instance-of p2, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz p2, :cond_1

    .line 519
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p0, p2

    float-to-int p0, p0

    invoke-virtual {p1, p0}, Lcom/google/android/material/button/MaterialButton;->setStrokeWidth(I)V

    const/4 p0, -0x1

    .line 520
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/google/android/material/button/MaterialButton;->setStrokeColor(Landroid/content/res/ColorStateList;)V

    return-void

    .line 523
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 524
    instance-of p0, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz p0, :cond_1

    .line 525
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/google/android/material/button/MaterialButton;->setStrokeWidth(I)V

    :cond_1
    return-void
.end method

.method private static final setupHeroBanner$lambda$11$1(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 530
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_6

    const/16 p3, 0x13

    const/4 p5, 0x1

    if-eq p4, p3, :cond_4

    const/16 p3, 0x14

    if-eq p4, p3, :cond_2

    const/16 p1, 0x16

    if-eq p4, p1, :cond_1

    const/16 p0, 0x17

    if-eq p4, p0, :cond_0

    const/16 p0, 0x42

    if-eq p4, p0, :cond_0

    goto :goto_0

    .line 557
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->performClick()Z

    return p5

    .line 550
    :cond_1
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_watchlist:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 551
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_6

    .line 552
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return p5

    .line 537
    :cond_2
    sget p2, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 538
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-nez p3, :cond_3

    .line 539
    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    return p5

    .line 542
    :cond_3
    invoke-direct {p1, p0}, Lcom/gunes/tv/HomeFragment;->getVisibleSections(Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/Pair;

    if-eqz p0, :cond_6

    .line 544
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    return p5

    .line 533
    :cond_4
    sget p1, Lcom/gunes/tv/R$id;->btn_home_dns_shield:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_5
    return p5

    :cond_6
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupHeroBanner$lambda$12$0(FLandroid/view/View;Z)V
    .locals 4

    .line 571
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v0, 0x96

    if-eqz p2, :cond_0

    .line 573
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const v2, 0x3f8a3d71    # 1.08f

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, p0

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 574
    instance-of p2, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz p2, :cond_1

    .line 575
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p0, p2

    float-to-int p0, p0

    invoke-virtual {p1, p0}, Lcom/google/android/material/button/MaterialButton;->setStrokeWidth(I)V

    .line 576
    const-string p0, "#FFD54F"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/google/android/material/button/MaterialButton;->setStrokeColor(Landroid/content/res/ColorStateList;)V

    return-void

    .line 579
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 580
    instance-of p2, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz p2, :cond_1

    .line 581
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    mul-float/2addr p0, v2

    float-to-int p0, p0

    invoke-virtual {p1, p0}, Lcom/google/android/material/button/MaterialButton;->setStrokeWidth(I)V

    .line 582
    sget-object p0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p1}, Lcom/google/android/material/button/MaterialButton;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "getContext(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/gunes/tv/AppColors;->border(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/google/android/material/button/MaterialButton;->setStrokeColor(Landroid/content/res/ColorStateList;)V

    :cond_1
    return-void
.end method

.method private static final setupHeroBanner$lambda$12$1(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 587
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_5

    const/16 p3, 0x17

    const/4 p5, 0x1

    if-eq p4, p3, :cond_4

    const/16 p3, 0x42

    if-eq p4, p3, :cond_4

    packed-switch p4, :pswitch_data_0

    goto :goto_1

    .line 608
    :pswitch_0
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return p5

    .line 595
    :pswitch_1
    sget p2, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 596
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-nez p3, :cond_1

    .line 597
    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    return p5

    .line 600
    :cond_1
    invoke-direct {p1, p0}, Lcom/gunes/tv/HomeFragment;->getVisibleSections(Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/Pair;

    if-eqz p0, :cond_5

    .line 602
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    return p5

    .line 590
    :pswitch_2
    sget p1, Lcom/gunes/tv/R$id;->btn_home_search:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 591
    :cond_2
    sget p1, Lcom/gunes/tv/R$id;->btn_home_dns_shield:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_3
    :goto_0
    return p5

    .line 612
    :cond_4
    invoke-virtual {p2}, Landroid/view/View;->performClick()Z

    return p5

    :cond_5
    :goto_1
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final setupHeroBanner$lambda$3(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V
    .locals 0

    .line 443
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleVodItemClick(Lcom/gunes/tv/VodItemWithProgress;)V

    return-void
.end method

.method private static final setupHeroBanner$lambda$4(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V
    .locals 0

    .line 446
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleVodItemClick(Lcom/gunes/tv/VodItemWithProgress;)V

    return-void
.end method

.method private static final setupHeroBanner$lambda$5(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 449
    sget p1, Lcom/gunes/tv/R$id;->section_container_watchlist:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 451
    sget v0, Lcom/gunes/tv/R$id;->home_scroll_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/core/widget/NestedScrollView;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroidx/core/widget/NestedScrollView;->smoothScrollTo(II)V

    :cond_0
    return-void
.end method

.method private static final setupHeroBanner$lambda$6(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    const/4 p2, 0x0

    .line 469
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->handleChannelClick(Lcom/gunes/tv/Channel;Z)V

    return-void
.end method

.method private static final setupHeroBanner$lambda$7(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    const/4 p2, 0x0

    .line 472
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HomeFragment;->handleChannelClick(Lcom/gunes/tv/Channel;Z)V

    return-void
.end method

.method private static final setupHeroBanner$lambda$8(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 2

    const/4 p2, 0x1

    const/4 v0, 0x0

    .line 475
    invoke-direct {p0, p1, p2, v0}, Lcom/gunes/tv/HomeFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V

    .line 477
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 478
    sget v1, Lcom/gunes/tv/R$string;->home_toast_added_to_favorites_format:I

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    .line 476
    invoke-static {p2, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 480
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final setupHeroBanner$lambda$9(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 4

    .line 495
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    .line 496
    invoke-virtual {p1, v0, v1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 497
    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, p0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 498
    sget p1, Lcom/gunes/tv/R$id;->main_content:I

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment;->Companion:Lcom/gunes/tv/AddChannelListFragment$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v0, v1, v1, v2, v3}, Lcom/gunes/tv/AddChannelListFragment$Companion;->newInstance$default(Lcom/gunes/tv/AddChannelListFragment$Companion;IZILjava/lang/Object;)Lcom/gunes/tv/AddChannelListFragment;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 499
    invoke-virtual {p0, v3}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 500
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private final setupInitialFocus(Landroid/view/View;)V
    .locals 1

    .line 1128
    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda68;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda68;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final setupInitialFocus$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 3

    .line 1129
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 1130
    :cond_0
    sget-object v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v0, p0}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->getSections()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 2431
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 2432
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/HomeSectionConfig;

    .line 1130
    invoke-virtual {v2}, Lcom/gunes/tv/HomeSectionConfig;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2432
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2433
    :cond_2
    check-cast v0, Ljava/util/List;

    .line 1131
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/HomeSectionConfig;

    .line 1132
    invoke-virtual {v0}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string/jumbo v1, "recent_channels"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_1

    .line 1133
    :cond_4
    sget v0, Lcom/gunes/tv/R$id;->featured_channels_recycler:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1132
    :sswitch_1
    const-string/jumbo v1, "recent_series"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_1

    .line 1136
    :cond_5
    sget v0, Lcom/gunes/tv/R$id;->series_recycler:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 1132
    :sswitch_2
    const-string/jumbo v1, "recent_radios"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_1

    .line 1138
    :cond_6
    sget v0, Lcom/gunes/tv/R$id;->recently_watched_radios_recycler:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 1132
    :sswitch_3
    const-string/jumbo v1, "recent_movies"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1

    .line 1135
    :cond_7
    sget v0, Lcom/gunes/tv/R$id;->movies_recycler:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 1132
    :sswitch_4
    const-string/jumbo v1, "recent_web"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_1

    .line 1139
    :cond_8
    sget v0, Lcom/gunes/tv/R$id;->web_watched_recycler:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 1132
    :sswitch_5
    const-string/jumbo v1, "watchlist"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1

    .line 1137
    :cond_9
    sget v0, Lcom/gunes/tv/R$id;->watchlist_recycler:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 1132
    :sswitch_6
    const-string v1, "favorite_channels"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_1

    .line 1134
    :cond_a
    sget v0, Lcom/gunes/tv/R$id;->featured_favorites_recycler:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    :goto_1
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    .line 1132
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1143
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_3

    .line 1144
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v1

    goto :goto_3

    :cond_b
    move v1, v2

    :goto_3
    if-lez v1, :cond_3

    .line 1145
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_e

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_e

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void

    .line 1149
    :cond_c
    sget p0, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 1150
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_d

    .line 1151
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void

    .line 1153
    :cond_d
    sget p0, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_e

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_e
    :goto_4
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x782564ed -> :sswitch_6
        -0x10af8a13 -> :sswitch_5
        0x14e29b70 -> :sswitch_4
        0x5e0d91a7 -> :sswitch_3
        0x65c8563c -> :sswitch_2
        0x67bbe8db -> :sswitch_1
        0x6c4d0534 -> :sswitch_0
    .end sparse-switch
.end method

.method private final setupKeyListeners(Landroid/view/View;)V
    .locals 4

    .line 1049
    sget v0, Lcom/gunes/tv/R$id;->home_scroll_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/core/widget/NestedScrollView;

    .line 1050
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->homeScrollLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 1051
    :cond_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    const/16 v2, 0x14

    .line 1052
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x13

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 1051
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda65;

    invoke-direct {v3, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda65;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V

    invoke-static {v1, v2, v3}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/HomeFragment;->homeScrollLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    .line 1068
    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda67;

    invoke-direct {v1, p0, p1, v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda67;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroidx/core/widget/NestedScrollView;)V

    invoke-virtual {v0, v1}, Landroidx/core/widget/NestedScrollView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final setupKeyListeners$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;I)Lkotlin/Unit;
    .locals 1

    const/16 v0, 0x13

    if-eq p2, v0, :cond_2

    const/16 p1, 0x14

    if-eq p2, p1, :cond_0

    goto :goto_1

    .line 1056
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    if-eqz p1, :cond_1

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->requestBottomNavFocus()V

    goto :goto_1

    .line 1059
    :cond_2
    sget p0, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 1060
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_3

    .line 1061
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 1063
    :cond_3
    sget p0, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 1067
    :cond_4
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupKeyListeners$lambda$1(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroidx/core/widget/NestedScrollView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 1070
    iget-object p3, p0, Lcom/gunes/tv/HomeFragment;->homeScrollLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    invoke-static {p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p3, p4, p5}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p3

    if-ne p3, v0, :cond_0

    return v0

    .line 1073
    :cond_0
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_a

    .line 1074
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    const/4 v1, 0x0

    const/16 v2, 0x14

    if-lez p3, :cond_7

    .line 1075
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-ne p2, v0, :cond_6

    const/16 p2, 0x13

    if-eq p4, p2, :cond_4

    if-eq p4, v2, :cond_1

    goto :goto_1

    .line 1078
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    if-eqz p1, :cond_2

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/MainActivity;

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/gunes/tv/MainActivity;->requestBottomNavFocus()V

    :cond_3
    return v0

    .line 1082
    :cond_4
    sget p0, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 1083
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_5

    .line 1084
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 1086
    :cond_5
    sget p0, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_6
    :goto_0
    return v0

    :cond_7
    if-ne p4, v2, :cond_a

    .line 1096
    invoke-virtual {p2, v0}, Landroidx/core/widget/NestedScrollView;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_a

    .line 1097
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    if-eqz p1, :cond_8

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/MainActivity;

    :cond_8
    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lcom/gunes/tv/MainActivity;->requestBottomNavFocus()V

    :cond_9
    return v0

    :cond_a
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private final setupRecentlyWatchedRadio(Landroid/view/View;)V
    .locals 14

    .line 695
    sget v0, Lcom/gunes/tv/R$id;->recently_watched_radios_recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 696
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 698
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedRadioChannels()Ljava/util/List;

    move-result-object v1

    .line 699
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    instance-of v4, v2, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v4, :cond_0

    check-cast v2, Lcom/gunes/tv/ChannelAdapter;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    const/4 v4, 0x1

    invoke-direct {p0, v4}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 2343
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 2344
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 2345
    check-cast v6, Lcom/gunes/tv/Channel;

    .line 699
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    .line 2345
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2346
    :cond_1
    check-cast v5, Ljava/util/List;

    .line 699
    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    goto :goto_2

    :cond_2
    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/HomeFragment;

    .line 700
    new-instance v4, Lcom/gunes/tv/ChannelAdapter;

    .line 701
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v5

    .line 700
    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda28;

    invoke-direct {v6, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v7, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda29;

    invoke-direct {v7, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda29;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v8, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda30;

    invoke-direct {v8, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/HomeFragment;)V

    const/16 v12, 0x70

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 707
    :goto_2
    sget v2, Lcom/gunes/tv/R$id;->radio_title:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 708
    const-string/jumbo v4, "recent_radios"

    invoke-direct {p0, v4}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result v4

    .line 709
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    const/16 v3, 0x8

    .line 712
    :goto_3
    sget v1, Lcom/gunes/tv/R$id;->section_container_recent_radios:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 713
    :cond_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 714
    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 717
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda31;

    invoke-direct {p1, p0, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupRecentlyWatchedRadio$lambda$1$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 702
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/HomeFragment;->handleChannelClick(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedRadio$lambda$1$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 703
    invoke-direct {p0, p1, p2, v0}, Lcom/gunes/tv/HomeFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedRadio$lambda$1$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 704
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/HomeFragment;->showRemoveDialog(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedRadio$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 718
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedRadioChannels()Ljava/util/List;

    move-result-object p2

    .line 719
    move-object v0, p2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/gunes/tv/HomeFragment;->showChannelGrid(Ljava/lang/String;Ljava/util/List;Z)V

    :cond_0
    return-void
.end method

.method private final setupRecentlyWatchedTv(Landroid/view/View;)V
    .locals 14

    .line 623
    sget v0, Lcom/gunes/tv/R$id;->featured_channels_recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 624
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 626
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedTvChannels()Ljava/util/List;

    move-result-object v1

    .line 627
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    instance-of v4, v2, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v4, :cond_0

    check-cast v2, Lcom/gunes/tv/ChannelAdapter;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    invoke-direct {p0, v3}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 2335
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 2336
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 2337
    check-cast v6, Lcom/gunes/tv/Channel;

    .line 627
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    .line 2337
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2338
    :cond_1
    check-cast v5, Ljava/util/List;

    .line 627
    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    goto :goto_2

    :cond_2
    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/HomeFragment;

    .line 628
    new-instance v4, Lcom/gunes/tv/ChannelAdapter;

    .line 629
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v5

    .line 628
    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda14;

    invoke-direct {v6, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v7, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda15;

    invoke-direct {v7, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v8, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda16;

    invoke-direct {v8, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/HomeFragment;)V

    const/16 v12, 0x70

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 635
    :goto_2
    sget v2, Lcom/gunes/tv/R$id;->recent_channels_title:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 636
    const-string/jumbo v4, "recent_channels"

    invoke-direct {p0, v4}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result v4

    .line 637
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    const/16 v3, 0x8

    .line 640
    :goto_3
    sget v1, Lcom/gunes/tv/R$id;->section_container_recent_channels:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 641
    :cond_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 642
    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 645
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupRecentlyWatchedTv$lambda$1$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 630
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/HomeFragment;->handleChannelClick(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedTv$lambda$1$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 631
    invoke-direct {p0, p1, p2, v0}, Lcom/gunes/tv/HomeFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedTv$lambda$1$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 632
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/HomeFragment;->showRemoveDialog(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedTv$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 646
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedTvChannels()Ljava/util/List;

    move-result-object p2

    .line 647
    move-object v0, p2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/gunes/tv/HomeFragment;->showChannelGrid(Ljava/lang/String;Ljava/util/List;Z)V

    :cond_0
    return-void
.end method

.method private final setupRecentlyWatchedVod(Landroid/view/View;)V
    .locals 7

    .line 724
    sget v0, Lcom/gunes/tv/R$id;->movies_recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 725
    sget v1, Lcom/gunes/tv/R$id;->series_recycler:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    .line 727
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 728
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 730
    :cond_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    if-nez v2, :cond_1

    .line 731
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 734
    :cond_1
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez v2, :cond_2

    .line 735
    new-instance v2, Lcom/gunes/tv/VodItemAdapter;

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda71;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda71;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v5, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda72;

    invoke-direct {v5, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda72;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {v2, v4, v5}, Lcom/gunes/tv/VodItemAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v2, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

    .line 740
    :cond_2
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    iget-object v4, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

    const-string/jumbo v5, "recentlyWatchedMoviesAdapter"

    const/4 v6, 0x0

    if-nez v4, :cond_3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v6

    :cond_3
    if-eq v2, v4, :cond_5

    .line 741
    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez v2, :cond_4

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v6

    :cond_4
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 744
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez v0, :cond_6

    .line 745
    new-instance v0, Lcom/gunes/tv/VodItemAdapter;

    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda73;

    invoke-direct {v2, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda73;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda74;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda74;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {v0, v2, v4}, Lcom/gunes/tv/VodItemAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

    .line 750
    :cond_6
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

    const-string/jumbo v4, "recentlyWatchedSeriesAdapter"

    if-nez v2, :cond_7

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v6

    :cond_7
    if-eq v0, v2, :cond_9

    .line 751
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez v0, :cond_8

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v6

    :cond_8
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 755
    :cond_9
    const-string/jumbo v0, "recent_movies"

    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result v0

    .line 756
    sget-object v1, Lcom/gunes/tv/HomeFragment;->cachedMovies:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/16 v2, 0x8

    if-nez v1, :cond_f

    if-eqz v0, :cond_a

    move v0, v3

    goto :goto_0

    :cond_a
    move v0, v2

    .line 758
    :goto_0
    sget v1, Lcom/gunes/tv/R$id;->section_container_recent_movies:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 759
    :cond_b
    sget v1, Lcom/gunes/tv/R$id;->movies_title:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_c

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 760
    :cond_c
    sget v1, Lcom/gunes/tv/R$id;->movies_recycler:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_d

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 761
    :cond_d
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez v0, :cond_e

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v6

    :cond_e
    sget-object v1, Lcom/gunes/tv/HomeFragment;->cachedMovies:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodItemAdapter;->submitList(Ljava/util/List;)V

    .line 763
    :cond_f
    const-string/jumbo v0, "recent_series"

    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result v0

    .line 764
    sget-object v1, Lcom/gunes/tv/HomeFragment;->cachedSeries:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    if-eqz v0, :cond_10

    goto :goto_1

    :cond_10
    move v3, v2

    .line 766
    :goto_1
    sget v0, Lcom/gunes/tv/R$id;->section_container_recent_series:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 767
    :cond_11
    sget v0, Lcom/gunes/tv/R$id;->series_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_12

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 768
    :cond_12
    sget v0, Lcom/gunes/tv/R$id;->series_recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_13

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 769
    :cond_13
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez v0, :cond_14

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_14
    move-object v6, v0

    :goto_2
    sget-object v0, Lcom/gunes/tv/HomeFragment;->cachedSeries:Ljava/util/List;

    invoke-virtual {v6, v0}, Lcom/gunes/tv/VodItemAdapter;->submitList(Ljava/util/List;)V

    .line 773
    :cond_15
    sget v0, Lcom/gunes/tv/R$id;->movies_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda75;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 777
    sget v0, Lcom/gunes/tv/R$id;->series_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda76;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda76;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 782
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedVodItems()V

    return-void
.end method

.method private static final setupRecentlyWatchedVod$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItemWithProgress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 736
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleVodItemClick(Lcom/gunes/tv/VodItemWithProgress;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedVod$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItemWithProgress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 737
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveVodItemDialog(Lcom/gunes/tv/VodItemWithProgress;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedVod$lambda$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItemWithProgress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 746
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleVodItemClick(Lcom/gunes/tv/VodItemWithProgress;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedVod$lambda$3(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "vodItemWithProgress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 747
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveVodItemDialog(Lcom/gunes/tv/VodItemWithProgress;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedVod$lambda$4(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 2

    .line 774
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedMoviesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez p1, :cond_0

    const-string/jumbo p1, "recentlyWatchedMoviesAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemAdapter;->getItems()Ljava/util/List;

    move-result-object p1

    .line 775
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/gunes/tv/R$string;->movies_title:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/HomeFragment;->showVodGrid(Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method private static final setupRecentlyWatchedVod$lambda$5(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 2

    .line 778
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment;->recentlyWatchedSeriesAdapter:Lcom/gunes/tv/VodItemAdapter;

    if-nez p1, :cond_0

    const-string/jumbo p1, "recentlyWatchedSeriesAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemAdapter;->getItems()Ljava/util/List;

    move-result-object p1

    .line 779
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/gunes/tv/R$string;->series_title:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/HomeFragment;->showVodGrid(Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method private final setupRecentlyWatchedWeb(Landroid/view/View;)V
    .locals 6

    .line 893
    sget v0, Lcom/gunes/tv/R$id;->web_watched_recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 894
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 895
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3, v2, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 898
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;

    if-nez v1, :cond_1

    .line 899
    new-instance v1, Lcom/gunes/tv/WebWatchAdapter;

    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda42;

    invoke-direct {v3, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda42;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda43;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda43;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {v1, v3, v4}, Lcom/gunes/tv/WebWatchAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v1, p0, Lcom/gunes/tv/HomeFragment;->webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;

    .line 904
    :cond_1
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    iget-object v3, p0, Lcom/gunes/tv/HomeFragment;->webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;

    const/4 v4, 0x0

    const-string/jumbo v5, "webWatchedAdapter"

    if-nez v3, :cond_2

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v4

    :cond_2
    if-eq v1, v3, :cond_4

    .line 905
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;

    if-nez v1, :cond_3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v4

    :cond_3
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 909
    :cond_4
    const-string/jumbo v1, "recent_web"

    invoke-direct {p0, v1}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result v1

    .line 910
    sget-object v3, Lcom/gunes/tv/HomeFragment;->cachedWebItems:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    const/16 v2, 0x8

    .line 912
    :goto_0
    sget v1, Lcom/gunes/tv/R$id;->section_container_recent_web:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 913
    :cond_6
    sget v1, Lcom/gunes/tv/R$id;->web_watched_title:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_7

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 914
    :cond_7
    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 915
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;

    if-nez v0, :cond_8

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    move-object v4, v0

    :goto_1
    sget-object v0, Lcom/gunes/tv/HomeFragment;->cachedWebItems:Ljava/util/List;

    invoke-virtual {v4, v0}, Lcom/gunes/tv/WebWatchAdapter;->submitList(Ljava/util/List;)V

    .line 919
    :cond_9
    sget v0, Lcom/gunes/tv/R$id;->web_watched_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_a

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda45;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda45;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 926
    :cond_a
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedWebItems()V

    return-void
.end method

.method private static final setupRecentlyWatchedWeb$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "webItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 900
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleWebWatchItemClick(Lcom/gunes/tv/WebWatchItem;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedWeb$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "webItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 901
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog(Lcom/gunes/tv/WebWatchItem;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupRecentlyWatchedWeb$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 2

    .line 920
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment;->webWatchedAdapter:Lcom/gunes/tv/WebWatchAdapter;

    if-nez p1, :cond_0

    const-string/jumbo p1, "webWatchedAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchAdapter;->getItems()Ljava/util/List;

    move-result-object p1

    .line 921
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 922
    sget v0, Lcom/gunes/tv/R$string;->web_watched_title:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/HomeFragment;->showWebGrid(Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method private final setupSectionNavigation(Landroid/view/View;)V
    .locals 7

    .line 1210
    sget v0, Lcom/gunes/tv/R$id;->announcement_card:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 1211
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    move-object v3, p0

    goto/16 :goto_5

    .line 1213
    :cond_1
    sget-object v1, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->getSections()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2376
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 2377
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/HomeSectionConfig;

    .line 1213
    invoke-virtual {v3}, Lcom/gunes/tv/HomeSectionConfig;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2377
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2378
    :cond_3
    check-cast v1, Ljava/util/List;

    .line 1214
    check-cast v1, Ljava/lang/Iterable;

    .line 2379
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 2388
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 2387
    check-cast v2, Lcom/gunes/tv/HomeSectionConfig;

    .line 1215
    invoke-virtual {v2}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string/jumbo v3, "recent_channels"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto/16 :goto_2

    .line 1216
    :cond_5
    new-instance v2, Lkotlin/Pair;

    sget v3, Lcom/gunes/tv/R$id;->recent_channels_title:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$id;->featured_channels_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 1215
    :sswitch_1
    const-string/jumbo v3, "recent_series"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto/16 :goto_2

    .line 1219
    :cond_6
    new-instance v2, Lkotlin/Pair;

    sget v3, Lcom/gunes/tv/R$id;->series_title:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$id;->series_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 1215
    :sswitch_2
    const-string/jumbo v3, "recent_radios"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto/16 :goto_2

    .line 1221
    :cond_7
    new-instance v2, Lkotlin/Pair;

    sget v3, Lcom/gunes/tv/R$id;->radio_title:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$id;->recently_watched_radios_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 1215
    :sswitch_3
    const-string/jumbo v3, "recent_movies"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_2

    .line 1218
    :cond_8
    new-instance v2, Lkotlin/Pair;

    sget v3, Lcom/gunes/tv/R$id;->movies_title:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$id;->movies_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 1215
    :sswitch_4
    const-string/jumbo v3, "recent_web"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_2

    .line 1222
    :cond_9
    new-instance v2, Lkotlin/Pair;

    sget v3, Lcom/gunes/tv/R$id;->web_watched_title:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$id;->web_watched_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 1215
    :sswitch_5
    const-string/jumbo v3, "watchlist"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_2

    .line 1220
    :cond_a
    new-instance v2, Lkotlin/Pair;

    sget v3, Lcom/gunes/tv/R$id;->watchlist_title:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$id;->watchlist_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 1215
    :sswitch_6
    const-string v3, "favorite_channels"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_2

    .line 1217
    :cond_b
    new-instance v2, Lkotlin/Pair;

    sget v3, Lcom/gunes/tv/R$id;->favorite_channels_title:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$id;->featured_favorites_recycler:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    :goto_2
    const/4 v2, 0x0

    :goto_3
    if-eqz v2, :cond_4

    .line 2387
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 2391
    :cond_c
    check-cast v0, Ljava/util/List;

    .line 1227
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 1228
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/TextView;

    if-nez v6, :cond_d

    goto :goto_4

    .line 1229
    :cond_d
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_e

    goto :goto_4

    .line 1232
    :cond_e
    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1265
    new-instance p1, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;

    invoke-direct {p1, p0, v4, v6}, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/widget/TextView;)V

    check-cast p1, Landroid/view/ViewGroup$OnHierarchyChangeListener;

    invoke-virtual {v2, p1}, Landroidx/recyclerview/widget/RecyclerView;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    move-object p1, v4

    goto :goto_4

    :goto_5
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x782564ed -> :sswitch_6
        -0x10af8a13 -> :sswitch_5
        0x14e29b70 -> :sswitch_4
        0x5e0d91a7 -> :sswitch_3
        0x65c8563c -> :sswitch_2
        0x67bbe8db -> :sswitch_1
        0x6c4d0534 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final setupSectionNavigation$lambda$2(Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1233
    invoke-virtual {p7}, Landroid/view/KeyEvent;->getAction()I

    move-result p5

    const/4 p7, 0x0

    if-nez p5, :cond_7

    const/16 p5, 0x13

    const/4 v0, 0x1

    if-eq p6, p5, :cond_1

    const/16 p1, 0x14

    if-eq p6, p1, :cond_0

    goto :goto_3

    .line 1237
    :cond_0
    invoke-virtual {p0, p7}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 1238
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda69;

    invoke-direct {p1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda69;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return v0

    .line 1242
    :cond_1
    invoke-direct {p1, p2}, Lcom/gunes/tv/HomeFragment;->getVisibleSections(Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    .line 2435
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move p5, p7

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-eqz p6, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    .line 2436
    check-cast p6, Lkotlin/Pair;

    .line 1243
    invoke-virtual {p6}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p6

    if-ne p6, p4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_3
    const/4 p5, -0x1

    :goto_1
    if-lez p5, :cond_4

    sub-int/2addr p5, v0

    .line 1246
    invoke-interface {p0, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/Pair;

    invoke-virtual {p0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    .line 1247
    invoke-virtual {p0, p7}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 1248
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda70;

    invoke-direct {p1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda70;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    :cond_4
    if-eqz p3, :cond_5

    .line 1251
    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_5

    .line 1252
    invoke-virtual {p3}, Landroid/view/View;->requestFocus()Z

    goto :goto_2

    .line 1254
    :cond_5
    sget p0, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p2, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_6
    :goto_2
    return v0

    :cond_7
    :goto_3
    return p7
.end method

.method private static final setupSectionNavigation$lambda$2$0(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const/4 v0, 0x0

    .line 1238
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final setupSectionNavigation$lambda$2$2(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const/4 v0, 0x0

    .line 1248
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final setupTitleFocusAnimations(Landroid/view/View;)V
    .locals 8

    .line 1297
    sget v0, Lcom/gunes/tv/R$id;->recent_channels_title:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1298
    sget v0, Lcom/gunes/tv/R$id;->favorite_channels_title:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1299
    sget v0, Lcom/gunes/tv/R$id;->radio_title:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1300
    sget v0, Lcom/gunes/tv/R$id;->movies_title:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1301
    sget v0, Lcom/gunes/tv/R$id;->series_title:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1302
    sget v0, Lcom/gunes/tv/R$id;->watchlist_title:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1303
    sget v0, Lcom/gunes/tv/R$id;->web_watched_title:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Integer;

    move-result-object v0

    .line 1296
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 2392
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 1304
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    invoke-direct {p0, v1}, Lcom/gunes/tv/HomeFragment;->applyCategoryFocusAnimation(Landroid/widget/TextView;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final setupTopBarAndFilterChips(Landroid/view/View;)V
    .locals 11

    .line 189
    sget v0, Lcom/gunes/tv/R$id;->btn_home_dns_shield:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 190
    sget v1, Lcom/gunes/tv/R$id;->btn_home_search:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 191
    sget v2, Lcom/gunes/tv/R$id;->btn_home_settings:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 206
    invoke-static {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$refreshDnsState(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;)V

    .line 208
    const-string v3, "#FFD54F"

    const/high16 v4, 0x40200000    # 2.5f

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {v0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    .line 210
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 211
    invoke-virtual {v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 212
    invoke-virtual {v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v9, 0x41000000    # 8.0f

    mul-float/2addr v9, v7

    .line 213
    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    mul-float v9, v7, v4

    float-to-int v9, v9

    .line 214
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 216
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 217
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setFocusableInTouchMode(Z)V

    .line 218
    new-instance v9, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda82;

    invoke-direct {v9, v7, v8}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda82;-><init>(FLandroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 228
    new-instance v7, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda83;

    invoke-direct {v7, p1, v1, v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda83;-><init>(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_0
    if-eqz v0, :cond_1

    .line 249
    new-instance v7, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda84;

    invoke-direct {v7, p0, v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda84;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    if-eqz v1, :cond_2

    .line 281
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    .line 282
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 283
    invoke-virtual {v8, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 284
    invoke-virtual {v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    mul-float v9, v7, v4

    float-to-int v9, v9

    .line 285
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 287
    invoke-virtual {v1, v5}, Landroid/view/View;->setFocusable(Z)V

    .line 288
    invoke-virtual {v1, v6}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 289
    new-instance v9, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda85;

    invoke-direct {v9, v7, v8}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda85;-><init>(FLandroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v1, v9}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 299
    new-instance v7, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda86;

    invoke-direct {v7, p1, v0, v2, v1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda86;-><init>(Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v1, v7}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_2
    if-eqz v1, :cond_3

    .line 324
    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda87;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda87;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    if-eqz v2, :cond_4

    .line 336
    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 337
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 338
    invoke-virtual {v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 339
    invoke-virtual {v7, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    mul-float/2addr v4, v0

    float-to-int v4, v4

    .line 340
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v7, v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 342
    invoke-virtual {v2, v5}, Landroid/view/View;->setFocusable(Z)V

    .line 343
    invoke-virtual {v2, v6}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 344
    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda89;

    invoke-direct {v3, v0, v7}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda89;-><init>(FLandroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 354
    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda90;

    invoke-direct {v0, p1, v1, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda90;-><init>(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_4
    if-eqz v2, :cond_5

    .line 376
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda91;

    invoke-direct {p1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda91;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    return-void
.end method

.method private static final setupTopBarAndFilterChips$lambda$0$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 3

    .line 219
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v0, 0x96

    if-eqz p3, :cond_0

    .line 221
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const v2, 0x3f8ccccd    # 1.1f

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr p0, v2

    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 222
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 224
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p0, 0x0

    .line 225
    invoke-virtual {p2, p0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static final setupTopBarAndFilterChips$lambda$0$2(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 229
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_5

    const/16 p3, 0x14

    const/4 p5, 0x1

    if-eq p4, p3, :cond_3

    const/16 p0, 0x42

    if-eq p4, p0, :cond_2

    const/16 p0, 0x16

    if-eq p4, p0, :cond_0

    const/16 p0, 0x17

    if-eq p4, p0, :cond_2

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 236
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    :cond_1
    return p5

    .line 240
    :cond_2
    invoke-virtual {p2}, Landroid/widget/TextView;->performClick()Z

    return p5

    .line 232
    :cond_3
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_4
    return p5

    :cond_5
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupTopBarAndFilterChips$lambda$1(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 250
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 251
    :cond_0
    invoke-static {p2}, Lcom/gunes/tv/VpnHelperKt;->isVpnActivatedInPrefs(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-static {p2}, Lcom/gunes/tv/VpnHelperKt;->getVpnControlAvailability(Landroid/content/Context;)Lcom/gunes/tv/VpnControlAvailability;

    move-result-object v0

    sget-object v3, Lcom/gunes/tv/VpnControlAvailability;->READY:Lcom/gunes/tv/VpnControlAvailability;

    if-ne v0, v3, :cond_1

    .line 253
    invoke-static {p2, v1}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 254
    sget-object v0, Lcom/gunes/tv/VpnConnectionManager;->INSTANCE:Lcom/gunes/tv/VpnConnectionManager;

    invoke-virtual {v0, p2, v2}, Lcom/gunes/tv/VpnConnectionManager;->unbindVpn(Landroid/content/Context;Z)Z

    .line 255
    sget v0, Lcom/gunes/tv/R$string;->home_dns_toast_disabled:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 257
    :cond_1
    invoke-static {p2}, Lcom/gunes/tv/VpnHelperKt;->getVpnControlAvailability(Landroid/content/Context;)Lcom/gunes/tv/VpnControlAvailability;

    move-result-object v0

    sget-object v3, Lcom/gunes/tv/HomeFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/VpnControlAvailability;->ordinal()I

    move-result v0

    aget v0, v3, v0

    if-eq v0, v2, :cond_5

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 272
    sget v0, Lcom/gunes/tv/R$string;->home_dns_toast_unsupported:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 257
    :cond_2
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 268
    :cond_3
    sget v0, Lcom/gunes/tv/R$string;->home_dns_toast_app_missing:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p2, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 269
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    instance-of v0, p2, Lcom/gunes/tv/MainActivity;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    check-cast p2, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_4
    move-object p2, v1

    :goto_0
    if-eqz p2, :cond_7

    invoke-static {p2, v1, v2, v1}, Lcom/gunes/tv/MainActivity;->openSettings$default(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;ILjava/lang/Object;)V

    goto :goto_1

    .line 259
    :cond_5
    invoke-static {p2, v2}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 260
    sget-object v0, Lcom/gunes/tv/VpnConnectionManager;->INSTANCE:Lcom/gunes/tv/VpnConnectionManager;

    invoke-virtual {v0, p2, v2}, Lcom/gunes/tv/VpnConnectionManager;->bindVpn(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 262
    sget v0, Lcom/gunes/tv/R$string;->home_dns_toast_enabled:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 264
    :cond_6
    invoke-static {p2, v1}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 276
    :cond_7
    :goto_1
    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips$refreshDnsState(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;)V

    return-void
.end method

.method private static final setupTopBarAndFilterChips$lambda$2$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 3

    .line 290
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v0, 0x96

    if-eqz p3, :cond_0

    .line 292
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const v2, 0x3f8f5c29    # 1.12f

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr p0, v2

    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 293
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 295
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p0, 0x0

    .line 296
    invoke-virtual {p2, p0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static final setupTopBarAndFilterChips$lambda$2$2(Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 300
    invoke-virtual {p6}, Landroid/view/KeyEvent;->getAction()I

    move-result p4

    if-nez p4, :cond_4

    const/16 p4, 0x42

    const/4 p6, 0x1

    if-eq p5, p4, :cond_3

    packed-switch p5, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-eqz p2, :cond_0

    .line 311
    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return p6

    :pswitch_1
    if-eqz p1, :cond_1

    .line 307
    invoke-virtual {p1}, Landroid/widget/TextView;->requestFocus()Z

    :cond_1
    return p6

    .line 303
    :pswitch_2
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return p6

    .line 315
    :cond_3
    :pswitch_3
    invoke-virtual {p3}, Landroid/view/View;->performClick()Z

    return p6

    :cond_4
    :goto_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private static final setupTopBarAndFilterChips$lambda$3(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 6

    .line 325
    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment;->Companion:Lcom/gunes/tv/ChannelSearchFragment$Companion;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-string v1, "all"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/ChannelSearchFragment$Companion;->newInstance$default(Lcom/gunes/tv/ChannelSearchFragment$Companion;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Lcom/gunes/tv/ChannelSearchFragment;

    move-result-object p1

    .line 326
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const/high16 v1, 0x10a0000

    const v2, 0x10a0001

    .line 327
    invoke-virtual {v0, v1, v2, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 328
    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 329
    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const/4 p1, 0x0

    .line 330
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 331
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private static final setupTopBarAndFilterChips$lambda$4$1(FLandroid/graphics/drawable/GradientDrawable;Landroid/view/View;Z)V
    .locals 3

    .line 345
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v0, 0x96

    if-eqz p3, :cond_0

    .line 347
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const v2, 0x3f8f5c29    # 1.12f

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr p0, v2

    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 348
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 350
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p0, 0x0

    .line 351
    invoke-virtual {p2, p0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static final setupTopBarAndFilterChips$lambda$4$2(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 355
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_6

    const/16 p3, 0x14

    const/4 p5, 0x1

    if-eq p4, p3, :cond_3

    const/16 p0, 0x15

    if-eq p4, p0, :cond_1

    const/16 p0, 0x17

    if-eq p4, p0, :cond_0

    const/16 p0, 0x42

    if-eq p4, p0, :cond_0

    goto :goto_1

    .line 367
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->performClick()Z

    return p5

    :cond_1
    if-eqz p1, :cond_2

    .line 363
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return p5

    .line 358
    :cond_3
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_watchlist:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 359
    :cond_4
    sget p1, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_5
    :goto_0
    return p5

    :cond_6
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static final setupTopBarAndFilterChips$lambda$5(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 1

    .line 377
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    const/4 p1, 0x1

    invoke-static {p0, v0, p1, v0}, Lcom/gunes/tv/MainActivity;->openSettings$default(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;ILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private static final setupTopBarAndFilterChips$refreshDnsState(Lcom/gunes/tv/HomeFragment;Landroid/widget/TextView;)V
    .locals 2

    .line 194
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 195
    :cond_0
    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isVpnActivatedInPrefs(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->getVpnControlAvailability(Landroid/content/Context;)Lcom/gunes/tv/VpnControlAvailability;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/VpnControlAvailability;->READY:Lcom/gunes/tv/VpnControlAvailability;

    if-ne v0, v1, :cond_3

    if-eqz p1, :cond_1

    .line 197
    sget v0, Lcom/gunes/tv/R$string;->home_dns_on:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz p1, :cond_2

    .line 198
    const-string p0, "#81C784"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2
    if-eqz p1, :cond_6

    .line 199
    const-string p0, "#2E4CAF50"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_3
    if-eqz p1, :cond_4

    .line 201
    sget v0, Lcom/gunes/tv/R$string;->home_dns_off:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    if-eqz p1, :cond_5

    .line 202
    const-string p0, "#B0B0C0"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5
    if-eqz p1, :cond_6

    .line 203
    const-string p0, "#26FFFFFF"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_6
    :goto_0
    return-void
.end method

.method private final setupWatchlist(Landroid/view/View;)V
    .locals 6

    .line 786
    sget v0, Lcom/gunes/tv/R$id;->watchlist_recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    return-void

    .line 787
    :cond_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 788
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3, v2, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 791
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    if-nez v1, :cond_2

    .line 792
    new-instance v1, Lcom/gunes/tv/HomeWatchlistAdapter;

    new-instance v3, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda92;

    invoke-direct {v3, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda92;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda93;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda93;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {v1, v3, v4}, Lcom/gunes/tv/HomeWatchlistAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v1, p0, Lcom/gunes/tv/HomeFragment;->watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    .line 797
    :cond_2
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    iget-object v3, p0, Lcom/gunes/tv/HomeFragment;->watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    const/4 v4, 0x0

    const-string/jumbo v5, "watchlistAdapter"

    if-nez v3, :cond_3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v4

    :cond_3
    if-eq v1, v3, :cond_5

    .line 798
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment;->watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    if-nez v1, :cond_4

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v4

    :cond_4
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 801
    :cond_5
    const-string/jumbo v1, "watchlist"

    invoke-direct {p0, v1}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result v1

    .line 802
    sget-object v3, Lcom/gunes/tv/HomeFragment;->cachedWatchlistItems:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    if-eqz v1, :cond_6

    goto :goto_0

    :cond_6
    const/16 v2, 0x8

    .line 804
    :goto_0
    sget v1, Lcom/gunes/tv/R$id;->section_container_watchlist:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 805
    :cond_7
    sget v1, Lcom/gunes/tv/R$id;->watchlist_title:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 806
    :cond_8
    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 807
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    if-nez v0, :cond_9

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_9
    move-object v4, v0

    :goto_1
    sget-object v0, Lcom/gunes/tv/HomeFragment;->cachedWatchlistItems:Ljava/util/List;

    invoke-virtual {v4, v0}, Lcom/gunes/tv/HomeWatchlistAdapter;->submitList(Ljava/util/List;)V

    .line 810
    :cond_a
    sget v0, Lcom/gunes/tv/R$id;->watchlist_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_b

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda94;

    invoke-direct {v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda94;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 817
    :cond_b
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayWatchlistItems()V

    return-void
.end method

.method private static final setupWatchlist$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 793
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleWatchlistItemClick(Lcom/gunes/tv/WatchlistItem;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupWatchlist$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 794
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveWatchlistDialog(Lcom/gunes/tv/WatchlistItem;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupWatchlist$lambda$2(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 2

    .line 811
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment;->watchlistAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    if-nez p1, :cond_0

    const-string/jumbo p1, "watchlistAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/HomeWatchlistAdapter;->getItems()Ljava/util/List;

    move-result-object p1

    .line 812
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 813
    sget v0, Lcom/gunes/tv/R$string;->home_section_watchlist:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/HomeFragment;->showWatchlistGrid(Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method private final setupWindowInsetsAndNotch(Landroid/view/View;)V
    .locals 7

    .line 382
    sget v0, Lcom/gunes/tv/R$id;->home_content_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 383
    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    .line 384
    invoke-virtual {v2}, Landroid/view/View;->getPaddingStart()I

    move-result v3

    .line 385
    invoke-virtual {v2}, Landroid/view/View;->getPaddingEnd()I

    move-result v5

    .line 386
    invoke-virtual {v2}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    .line 388
    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;-><init>(Landroid/view/View;IIII)V

    invoke-static {p1, v1}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 401
    invoke-static {p1}, Landroidx/core/view/ViewCompat;->requestApplyInsets(Landroid/view/View;)V

    return-void
.end method

.method private static final setupWindowInsetsAndNotch$lambda$0(Landroid/view/View;IIIILandroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 1

    const-string v0, "<unused var>"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "insets"

    invoke-static {p6, p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 390
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result p5

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->statusBars()I

    move-result v0

    or-int/2addr p5, v0

    .line 389
    invoke-virtual {p6, p5}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p5

    const-string v0, "getInsets(...)"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 394
    iget v0, p5, Landroidx/core/graphics/Insets;->left:I

    add-int/2addr p1, v0

    .line 395
    iget v0, p5, Landroidx/core/graphics/Insets;->top:I

    add-int/2addr p2, v0

    .line 396
    iget p5, p5, Landroidx/core/graphics/Insets;->right:I

    add-int/2addr p3, p5

    .line 393
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/View;->setPaddingRelative(IIII)V

    return-object p6
.end method

.method private final showAnnouncementDialog(Ljava/lang/String;)V
    .locals 2

    .line 1672
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1673
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1674
    sget v0, Lcom/gunes/tv/R$string;->dialog_announcement_title:I

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1675
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1677
    sget p1, Lcom/gunes/tv/R$string;->common_close:I

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda77;

    invoke-direct {v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda77;-><init>()V

    invoke-virtual {v1, p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1681
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    const-string v0, "create(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1682
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    const v0, 0x102000b

    .line 1685
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 1687
    invoke-static {p1, v0}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 1688
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    :cond_0
    return-void
.end method

.method private static final showAnnouncementDialog$lambda$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1678
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private final showChannelGrid(Ljava/lang/String;Ljava/util/List;Z)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p3

    .line 1342
    invoke-virtual {v0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_5

    sget v3, Lcom/gunes/tv/R$id;->home_grid_overlay:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 1343
    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_5

    sget v4, Lcom/gunes/tv/R$id;->grid_overlay_title:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-nez v3, :cond_1

    goto/16 :goto_0

    .line 1344
    :cond_1
    invoke-virtual {v0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_5

    sget v5, Lcom/gunes/tv/R$id;->home_grid_recycler:I

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v4, :cond_2

    goto/16 :goto_0

    .line 1345
    :cond_2
    invoke-virtual {v0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_5

    sget v6, Lcom/gunes/tv/R$id;->home_scroll_view:I

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_0

    .line 1347
    :cond_3
    move-object/from16 v6, p1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1349
    invoke-virtual {v0}, Lcom/gunes/tv/HomeFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 1350
    iget v6, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v6, v6

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v6, v3

    const/16 v3, 0x8c

    int-to-float v3, v3

    div-float/2addr v6, v3

    float-to-int v3, v6

    const/4 v6, 0x2

    invoke-static {v3, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 1351
    new-instance v6, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7, v3}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v4, v6}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1352
    new-instance v7, Lcom/gunes/tv/ChannelAdapter;

    .line 1353
    move-object/from16 v3, p2

    check-cast v3, Ljava/util/Collection;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v8

    .line 1352
    new-instance v9, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda46;

    invoke-direct {v9, v0, v1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda46;-><init>(Lcom/gunes/tv/HomeFragment;Z)V

    new-instance v10, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda47;

    invoke-direct {v10, v0, v1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda47;-><init>(Lcom/gunes/tv/HomeFragment;Z)V

    new-instance v11, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda48;

    invoke-direct {v11, v0, v1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda48;-><init>(Lcom/gunes/tv/HomeFragment;Z)V

    const/16 v15, 0x70

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v7 .. v16}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v4, v7}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/16 v1, 0x8

    .line 1362
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0

    .line 1363
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1364
    iget-object v1, v0, Lcom/gunes/tv/HomeFragment;->gridBackCallback:Landroidx/activity/OnBackPressedCallback;

    if-eqz v1, :cond_4

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    .line 1366
    :cond_4
    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda49;

    invoke-direct {v1, v4}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda49;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    :goto_0
    return-void
.end method

.method private static final showChannelGrid$lambda$0(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1355
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->hideGrid()V

    .line 1356
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/HomeFragment;->handleChannelClick(Lcom/gunes/tv/Channel;Z)V

    .line 1357
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showChannelGrid$lambda$1(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1358
    invoke-direct {p0, p2, p3, p1}, Lcom/gunes/tv/HomeFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showChannelGrid$lambda$2(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1359
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveDialog(Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showChannelGrid$lambda$3(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 1367
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final showRemoveDialog(Lcom/gunes/tv/Channel;Z)V
    .locals 14

    move-object v1, p1

    move/from16 v0, p2

    if-eqz v0, :cond_0

    .line 1956
    sget v2, Lcom/gunes/tv/R$string;->history_category_radio:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1958
    :cond_0
    sget v2, Lcom/gunes/tv/R$string;->history_category_tv_channels:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1955
    :goto_0
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1960
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 2401
    instance-of v4, v3, Ljava/util/Collection;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_2

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    move v4, v6

    goto :goto_1

    .line 2402
    :cond_2
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 1960
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    move v4, v5

    .line 1961
    :goto_1
    move-object v3, p0

    check-cast v3, Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_4

    .line 1963
    const-string/jumbo v7, "radio"

    goto :goto_2

    :cond_4
    const-string/jumbo v7, "tv"

    :goto_2
    move v8, v5

    .line 1961
    new-instance v5, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda21;

    invoke-direct {v5, p0, p1, v0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Z)V

    const/4 v9, 0x2

    .line 1969
    new-array v9, v9, [Lcom/gunes/tv/ChannelActionMenuExtra;

    new-instance v10, Lcom/gunes/tv/ChannelActionMenuExtra;

    sget v11, Lcom/gunes/tv/R$string;->common_remove:I

    invoke-virtual {p0, v11}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "getString(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1968
    new-instance v13, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda23;

    invoke-direct {v13, v0, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda23;-><init>(ZLcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)V

    .line 1969
    invoke-direct {v10, v11, v13}, Lcom/gunes/tv/ChannelActionMenuExtra;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v10, v9, v6

    .line 1981
    new-instance v6, Lcom/gunes/tv/ChannelActionMenuExtra;

    sget v10, Lcom/gunes/tv/R$string;->dialog_history_delete_all:I

    invoke-virtual {p0, v10}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1968
    new-instance v11, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda24;

    invoke-direct {v11, v0, p0, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda24;-><init>(ZLcom/gunes/tv/HomeFragment;Ljava/lang/String;)V

    .line 1981
    invoke-direct {v6, v10, v11}, Lcom/gunes/tv/ChannelActionMenuExtra;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v6, v9, v8

    .line 1968
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    move-object v2, v7

    const/4 v7, 0x4

    const/4 v8, 0x0

    move-object v0, v3

    const/4 v3, 0x0

    .line 1961
    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/ChannelActionMenuKt;->showLiveChannelActionMenu$default(Landroidx/fragment/app/Fragment;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Ljava/util/List;ILjava/lang/Object;)V

    return-void
.end method

.method private static final showRemoveDialog$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;ZZ)Lkotlin/Unit;
    .locals 0

    .line 1966
    invoke-direct {p0, p1, p3, p2}, Lcom/gunes/tv/HomeFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V

    .line 1967
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveDialog$lambda$2(ZLcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    if-eqz p0, :cond_0

    .line 1971
    invoke-direct {p1, p2}, Lcom/gunes/tv/HomeFragment;->removeRecentlyWatchedRadioChannel(Lcom/gunes/tv/Channel;)V

    goto :goto_0

    .line 1973
    :cond_0
    invoke-direct {p1, p2}, Lcom/gunes/tv/HomeFragment;->removeRecentlyWatchedTvChannel(Lcom/gunes/tv/Channel;)V

    .line 1976
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    .line 1977
    sget v0, Lcom/gunes/tv/R$string;->toast_item_removed_format:I

    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 1975
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1979
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1980
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveDialog$lambda$3(ZLcom/gunes/tv/HomeFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    if-eqz p0, :cond_0

    .line 1983
    invoke-direct {p1}, Lcom/gunes/tv/HomeFragment;->clearAllRadioHistory()V

    goto :goto_0

    .line 1985
    :cond_0
    invoke-direct {p1}, Lcom/gunes/tv/HomeFragment;->clearAllTvHistory()V

    .line 1988
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    .line 1989
    sget v0, Lcom/gunes/tv/R$string;->toast_all_history_cleared_format:I

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 1987
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1991
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1992
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showRemoveFavoriteChannelDialog(Lcom/gunes/tv/Channel;)V
    .locals 3

    .line 881
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 882
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 883
    sget v1, Lcom/gunes/tv/R$string;->channel_action_remove_from_favorites:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 884
    sget v1, Lcom/gunes/tv/R$string;->common_remove:I

    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda50;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda50;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 887
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 888
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showRemoveFavoriteChannelDialog$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/Channel;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x0

    .line 885
    invoke-direct {p0, p1, p2, p2}, Lcom/gunes/tv/HomeFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V

    return-void
.end method

.method private final showRemoveVodItemDialog(Lcom/gunes/tv/VodItemWithProgress;)V
    .locals 11

    .line 1772
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v2

    .line 1773
    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "movie"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1774
    sget v0, Lcom/gunes/tv/R$string;->vod_remove_target_movie:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1776
    :cond_0
    sget v0, Lcom/gunes/tv/R$string;->vod_remove_target_series:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1773
    :goto_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1778
    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1779
    sget v1, Lcom/gunes/tv/R$string;->history_category_movies:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 1781
    :cond_1
    sget v1, Lcom/gunes/tv/R$string;->history_category_series:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    move-object v6, v1

    .line 1778
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1783
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1784
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v7

    .line 1786
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1787
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1789
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1790
    sget v4, Lcom/gunes/tv/R$string;->dialog_remove_movie_series_title:I

    invoke-virtual {v1, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1791
    sget v4, Lcom/gunes/tv/R$string;->dialog_remove_recent_vod_message_format:I

    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v4, v0}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1793
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v5

    const-string v0, "create(...)"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1795
    sget v0, Lcom/gunes/tv/R$string;->common_remove:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "getString(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda36;

    move-object v1, p0

    move-object v4, v2

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/content/Context;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)V

    move-object v2, v4

    invoke-direct {p0, v3, v9, v7, v0}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v8, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1801
    sget p1, Lcom/gunes/tv/R$string;->dialog_watchlist_add_action_pin:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0, v2, v5}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda37;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)V

    invoke-direct {p0, v3, p1, v7, v0}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v8, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1806
    sget p1, Lcom/gunes/tv/R$string;->dialog_history_delete_all:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda38;

    move-object v4, v6

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroid/content/Context;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)V

    invoke-direct {p0, v3, p1, v7, v0}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v8, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1812
    sget p1, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda39;

    invoke-direct {v0, v5}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda39;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-direct {p0, v3, p1, v7, v0}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v8, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1816
    check-cast v8, Landroid/view/View;

    invoke-virtual {v5, v8}, Landroidx/appcompat/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 1817
    invoke-virtual {v5}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showRemoveVodItemDialog$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;Landroid/content/Context;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    .line 1796
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->removeRecentlyWatchedVodItem(Lcom/gunes/tv/VodItemWithProgress;)V

    .line 1797
    sget p1, Lcom/gunes/tv/R$string;->toast_item_removed_format:I

    invoke-virtual {p3}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1798
    invoke-virtual {p4}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1799
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveVodItemDialog$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    .line 1802
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->addVodToWatchlist(Lcom/gunes/tv/VodItem;)V

    .line 1803
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1804
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveVodItemDialog$lambda$2(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItem;Landroid/content/Context;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    .line 1807
    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->clearAllVodHistory(Ljava/lang/String;)V

    .line 1808
    sget p1, Lcom/gunes/tv/R$string;->toast_all_history_cleared_format:I

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1809
    invoke-virtual {p4}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1810
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveVodItemDialog$lambda$3(Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    .line 1813
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1814
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showRemoveWatchlistDialog(Lcom/gunes/tv/WatchlistItem;)V
    .locals 3

    .line 859
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 860
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 861
    sget v1, Lcom/gunes/tv/R$string;->dialog_watchlist_remove_confirm:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 862
    sget v1, Lcom/gunes/tv/R$string;->common_remove:I

    new-instance v2, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda79;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda79;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 876
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 877
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showRemoveWatchlistDialog$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;Landroid/content/DialogInterface;I)V
    .locals 6

    .line 863
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p2

    const-string p3, "getViewLifecycleOwner(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance p2, Lcom/gunes/tv/HomeFragment$showRemoveWatchlistDialog$1$1;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p1, p3}, Lcom/gunes/tv/HomeFragment$showRemoveWatchlistDialog$1$1;-><init>(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;Lkotlin/coroutines/Continuation;)V

    move-object v3, p2

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final showRemoveWebWatchItemDialog(Lcom/gunes/tv/WebWatchItem;)V
    .locals 8

    .line 1863
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1864
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v1

    .line 1866
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 1867
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1870
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1871
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 1873
    invoke-virtual {v3}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v3

    const-string v4, "create(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1876
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getLastPositionMs()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    const-string v5, "getString(...)"

    if-lez v4, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->isWatched()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1877
    sget v4, Lcom/gunes/tv/R$string;->ui_browser_resume_play:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda0;

    invoke-direct {v6, v3, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda0;-><init>(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)V

    invoke-direct {p0, v0, v4, v1, v6}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1881
    sget v4, Lcom/gunes/tv/R$string;->ui_browser_play_from_start:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda11;

    invoke-direct {v6, v3, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda11;-><init>(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)V

    invoke-direct {p0, v0, v4, v1, v6}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 1886
    :cond_0
    sget v4, Lcom/gunes/tv/R$string;->ui_browser_play_from_start:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda22;

    invoke-direct {v6, v3, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda22;-><init>(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)V

    invoke-direct {p0, v0, v4, v1, v6}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1893
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getPageUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getPageUrl()Ljava/lang/String;

    move-result-object v4

    const-string v6, "about:blank"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1894
    sget v4, Lcom/gunes/tv/R$string;->ui_browser_open_in_browser:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda33;

    invoke-direct {v6, v3, p0, p1}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda33;-><init>(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)V

    invoke-direct {p0, v0, v4, v1, v6}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1901
    :cond_1
    sget v4, Lcom/gunes/tv/R$string;->common_remove:I

    invoke-virtual {p0, v4}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda44;

    invoke-direct {v6, v3, v0, p1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda44;-><init>(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/WebWatchItem;Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {p0, v0, v4, v1, v6}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1909
    sget p1, Lcom/gunes/tv/R$string;->dialog_history_delete_all:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda55;

    invoke-direct {v4, v3, v0, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda55;-><init>(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {p0, v0, p1, v1, v4}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1917
    sget p1, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda66;

    invoke-direct {v4, v3}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda66;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-direct {p0, v0, p1, v1, v4}, Lcom/gunes/tv/HomeFragment;->createOptionTextView(Landroid/content/Context;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1921
    check-cast v2, Landroid/view/View;

    invoke-virtual {v3, v2}, Landroidx/appcompat/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 1922
    invoke-virtual {v3}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showRemoveWebWatchItemDialog$lambda$1(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    .line 1878
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const/4 p0, 0x0

    .line 1879
    invoke-direct {p1, p2, p0}, Lcom/gunes/tv/HomeFragment;->playWebItem(Lcom/gunes/tv/WebWatchItem;Z)V

    .line 1880
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveWebWatchItemDialog$lambda$2(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    .line 1882
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const/4 p0, 0x1

    .line 1883
    invoke-direct {p1, p2, p0}, Lcom/gunes/tv/HomeFragment;->playWebItem(Lcom/gunes/tv/WebWatchItem;Z)V

    .line 1884
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveWebWatchItemDialog$lambda$3(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 0

    .line 1887
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const/4 p0, 0x1

    .line 1888
    invoke-direct {p1, p2, p0}, Lcom/gunes/tv/HomeFragment;->playWebItem(Lcom/gunes/tv/WebWatchItem;Z)V

    .line 1889
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveWebWatchItemDialog$lambda$4(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 2

    .line 1895
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1896
    invoke-virtual {p1}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p2}, Lcom/gunes/tv/WebWatchItem;->getPageUrl()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, p2, v1, v0}, Lcom/gunes/tv/MainActivity;->openWebBrowser$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 1897
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveWebWatchItemDialog$lambda$5(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/WebWatchItem;Lcom/gunes/tv/HomeFragment;)Lkotlin/Unit;
    .locals 1

    .line 1902
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1903
    sget-object p0, Lcom/gunes/tv/WebWatchHistoryManager;->Companion:Lcom/gunes/tv/WebWatchHistoryManager$Companion;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/WebWatchHistoryManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/WebWatchHistoryManager;

    move-result-object p0

    invoke-virtual {p2}, Lcom/gunes/tv/WebWatchItem;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/gunes/tv/WebWatchHistoryManager;->removeItem(Ljava/lang/String;)Z

    .line 1904
    invoke-direct {p3}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedWebItems()V

    .line 1905
    sget p0, Lcom/gunes/tv/R$string;->toast_item_removed_format:I

    invoke-virtual {p2}, Lcom/gunes/tv/WebWatchItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p3, p0, p2}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1906
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveWebWatchItemDialog$lambda$6(Landroidx/appcompat/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/HomeFragment;)Lkotlin/Unit;
    .locals 1

    .line 1910
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1911
    sget-object p0, Lcom/gunes/tv/WebWatchHistoryManager;->Companion:Lcom/gunes/tv/WebWatchHistoryManager$Companion;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/WebWatchHistoryManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/WebWatchHistoryManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/gunes/tv/WebWatchHistoryManager;->clearAll()V

    .line 1912
    invoke-direct {p2}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedWebItems()V

    .line 1913
    sget p0, Lcom/gunes/tv/R$string;->toast_all_history_cleared_format:I

    sget v0, Lcom/gunes/tv/R$string;->web_watched_title:I

    invoke-virtual {p2, v0}, Lcom/gunes/tv/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, p0, v0}, Lcom/gunes/tv/HomeFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1914
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showRemoveWebWatchItemDialog$lambda$7(Landroidx/appcompat/app/AlertDialog;)Lkotlin/Unit;
    .locals 0

    .line 1918
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1919
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showVodGrid(Ljava/lang/String;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItemWithProgress;",
            ">;)V"
        }
    .end annotation

    .line 1374
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    sget v1, Lcom/gunes/tv/R$id;->home_grid_overlay:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1375
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    sget v2, Lcom/gunes/tv/R$id;->grid_overlay_title:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 1376
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_5

    sget v3, Lcom/gunes/tv/R$id;->home_grid_recycler:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_2

    goto :goto_0

    .line 1377
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_5

    sget v4, Lcom/gunes/tv/R$id;->home_scroll_view:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 1379
    :cond_3
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1381
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 1382
    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, p1

    const/16 p1, 0x82

    int-to-float p1, p1

    div-float/2addr v1, p1

    float-to-int p1, v1

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 1383
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4, p1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1385
    new-instance p1, Lcom/gunes/tv/VodItemAdapter;

    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {p1, v1, v4}, Lcom/gunes/tv/VodItemAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 1392
    move-object v1, p1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1393
    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodItemAdapter;->submitList(Ljava/util/List;)V

    const/16 p1, 0x8

    .line 1395
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    .line 1396
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1397
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment;->gridBackCallback:Landroidx/activity/OnBackPressedCallback;

    if-eqz p1, :cond_4

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    .line 1399
    :cond_4
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda5;

    invoke-direct {p1, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda5;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v2, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    :goto_0
    return-void
.end method

.method private static final showVodGrid$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1387
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->hideGrid()V

    .line 1388
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleVodItemClick(Lcom/gunes/tv/VodItemWithProgress;)V

    .line 1389
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showVodGrid$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/VodItemWithProgress;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1390
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveVodItemDialog(Lcom/gunes/tv/VodItemWithProgress;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showVodGrid$lambda$2(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 1400
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final showWatchlistGrid(Ljava/lang/String;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/WatchlistItem;",
            ">;)V"
        }
    .end annotation

    .line 1440
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    sget v1, Lcom/gunes/tv/R$id;->home_grid_overlay:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1441
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    sget v2, Lcom/gunes/tv/R$id;->grid_overlay_title:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 1442
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_5

    sget v3, Lcom/gunes/tv/R$id;->home_grid_recycler:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_2

    goto :goto_0

    .line 1443
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_5

    sget v4, Lcom/gunes/tv/R$id;->home_scroll_view:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 1445
    :cond_3
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1447
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 1448
    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, p1

    const/16 p1, 0x82

    int-to-float p1, p1

    div-float/2addr v1, p1

    float-to-int p1, v1

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 1449
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4, p1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1451
    new-instance p1, Lcom/gunes/tv/HomeWatchlistAdapter;

    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda32;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda34;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {p1, v1, v4}, Lcom/gunes/tv/HomeWatchlistAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 1458
    iput-object p1, p0, Lcom/gunes/tv/HomeFragment;->watchlistGridAdapter:Lcom/gunes/tv/HomeWatchlistAdapter;

    .line 1459
    move-object v1, p1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1460
    invoke-virtual {p1, p2}, Lcom/gunes/tv/HomeWatchlistAdapter;->submitList(Ljava/util/List;)V

    const/16 p1, 0x8

    .line 1462
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    .line 1463
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1464
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment;->gridBackCallback:Landroidx/activity/OnBackPressedCallback;

    if-eqz p1, :cond_4

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    .line 1466
    :cond_4
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda35;

    invoke-direct {p1, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda35;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v2, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    :goto_0
    return-void
.end method

.method private static final showWatchlistGrid$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1453
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->hideGrid()V

    .line 1454
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleWatchlistItemClick(Lcom/gunes/tv/WatchlistItem;)V

    .line 1455
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showWatchlistGrid$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WatchlistItem;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1456
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveWatchlistDialog(Lcom/gunes/tv/WatchlistItem;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showWatchlistGrid$lambda$2(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 1467
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final showWebGrid(Ljava/lang/String;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/WebWatchItem;",
            ">;)V"
        }
    .end annotation

    .line 1407
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    sget v1, Lcom/gunes/tv/R$id;->home_grid_overlay:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1408
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    sget v2, Lcom/gunes/tv/R$id;->grid_overlay_title:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 1409
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_5

    sget v3, Lcom/gunes/tv/R$id;->home_grid_recycler:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_2

    goto :goto_0

    .line 1410
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_5

    sget v4, Lcom/gunes/tv/R$id;->home_scroll_view:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 1412
    :cond_3
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1414
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 1415
    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, p1

    const/16 p1, 0x82

    int-to-float p1, p1

    div-float/2addr v1, p1

    float-to-int p1, v1

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 1416
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4, p1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1418
    new-instance p1, Lcom/gunes/tv/WebWatchAdapter;

    new-instance v1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/HomeFragment;)V

    new-instance v4, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/HomeFragment;)V

    invoke-direct {p1, v1, v4}, Lcom/gunes/tv/WebWatchAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 1425
    iput-object p1, p0, Lcom/gunes/tv/HomeFragment;->webGridAdapter:Lcom/gunes/tv/WebWatchAdapter;

    .line 1426
    move-object v1, p1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1427
    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebWatchAdapter;->submitList(Ljava/util/List;)V

    const/16 p1, 0x8

    .line 1429
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    .line 1430
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1431
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment;->gridBackCallback:Landroidx/activity/OnBackPressedCallback;

    if-eqz p1, :cond_4

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    .line 1433
    :cond_4
    new-instance p1, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda20;

    invoke-direct {p1, v2}, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda20;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v2, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    :goto_0
    return-void
.end method

.method private static final showWebGrid$lambda$0(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1420
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->hideGrid()V

    .line 1421
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->handleWebWatchItemClick(Lcom/gunes/tv/WebWatchItem;)V

    .line 1422
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showWebGrid$lambda$1(Lcom/gunes/tv/HomeFragment;Lcom/gunes/tv/WebWatchItem;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1423
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->showRemoveWebWatchItemDialog(Lcom/gunes/tv/WebWatchItem;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showWebGrid$lambda$2(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 1434
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final toggleFavoriteChannel(Lcom/gunes/tv/Channel;ZZ)V
    .locals 9

    .line 2123
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz p3, :cond_0

    .line 2124
    const-string v1, "global_radio_favorites"

    goto :goto_0

    :cond_0
    const-string v1, "global_tv_favorites"

    .line 2126
    :goto_0
    invoke-direct {p0, p3}, Lcom/gunes/tv/HomeFragment;->loadFavoriteChannels(Z)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    .line 2421
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v2

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, -0x1

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 2422
    check-cast v6, Lcom/gunes/tv/Channel;

    .line 2128
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    move v5, v7

    :goto_2
    if-eqz p2, :cond_3

    if-ne v5, v7, :cond_3

    .line 2132
    invoke-interface {v3, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_3

    :cond_3
    if-nez p2, :cond_4

    if-eq v5, v7, :cond_4

    .line 2135
    invoke-interface {v3, v5}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 2140
    :goto_3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/HomeFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {p2, v3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2143
    :cond_4
    move-object p1, v3

    check-cast p1, Ljava/lang/Iterable;

    .line 2427
    new-instance p2, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 2428
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 2429
    check-cast v0, Lcom/gunes/tv/Channel;

    .line 2143
    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    .line 2429
    invoke-interface {p2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 2430
    :cond_5
    check-cast p2, Ljava/util/List;

    .line 2427
    check-cast p2, Ljava/lang/Iterable;

    .line 2143
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 2144
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    sget v1, Lcom/gunes/tv/R$id;->featured_channels_recycler:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_5

    :cond_6
    move-object p2, v0

    .line 2145
    :goto_5
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_7

    sget v4, Lcom/gunes/tv/R$id;->recently_watched_radios_recycler:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_6

    :cond_7
    move-object v1, v0

    :goto_6
    if-eqz p3, :cond_a

    if-eqz v1, :cond_8

    .line 2148
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p2

    goto :goto_7

    :cond_8
    move-object p2, v0

    :goto_7
    instance-of v1, p2, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v1, :cond_9

    check-cast p2, Lcom/gunes/tv/ChannelAdapter;

    goto :goto_8

    :cond_9
    move-object p2, v0

    :goto_8
    if-eqz p2, :cond_12

    .line 2149
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedRadioChannels()Ljava/util/List;

    move-result-object v1

    .line 2148
    invoke-virtual {p2, v1, p1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    goto/16 :goto_c

    :cond_a
    if-eqz p2, :cond_b

    .line 2153
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p2

    goto :goto_9

    :cond_b
    move-object p2, v0

    :goto_9
    instance-of v1, p2, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v1, :cond_c

    check-cast p2, Lcom/gunes/tv/ChannelAdapter;

    goto :goto_a

    :cond_c
    move-object p2, v0

    :goto_a
    if-eqz p2, :cond_d

    .line 2154
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadRecentlyWatchedTvChannels()Ljava/util/List;

    move-result-object v1

    .line 2153
    invoke-virtual {p2, v1, p1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    .line 2157
    :cond_d
    iget-object p2, p0, Lcom/gunes/tv/HomeFragment;->favoriteChannelsAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz p2, :cond_12

    if-nez p2, :cond_e

    .line 2158
    const-string p2, "favoriteChannelsAdapter"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_e
    invoke-virtual {p2, v3, p1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    .line 2162
    const-string p1, "favorite_channels"

    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->isSectionEnabled(Ljava/lang/String;)Z

    move-result p1

    .line 2163
    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_f

    if-eqz p1, :cond_f

    goto :goto_b

    :cond_f
    const/16 v2, 0x8

    .line 2165
    :goto_b
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_10

    sget p2, Lcom/gunes/tv/R$id;->section_container_favorite_channels:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_10

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2166
    :cond_10
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_11

    sget p2, Lcom/gunes/tv/R$id;->favorite_channels_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_11

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2167
    :cond_11
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_12

    sget p2, Lcom/gunes/tv/R$id;->featured_favorites_recycler:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_12

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    :cond_12
    :goto_c
    if-nez p3, :cond_14

    .line 2172
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    instance-of p2, p1, Lcom/gunes/tv/MainActivity;

    if-eqz p2, :cond_13

    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/MainActivity;

    :cond_13
    if-eqz v0, :cond_14

    invoke-static {v0}, Lcom/gunes/tv/MainActivityTvHomeKt;->refreshFavoritesChannel(Lcom/gunes/tv/MainActivity;)V

    :cond_14
    return-void
.end method

.method private static final vodDao_delegate$lambda$0(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/VodDao;
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    sget p3, Lcom/gunes/tv/R$layout;->fragment_home:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 1108
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment;->homeScrollLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 1109
    iput-object v0, p0, Lcom/gunes/tv/HomeFragment;->homeScrollLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    .line 1110
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 1

    .line 151
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_2

    .line 153
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 154
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner(Landroid/view/View;)V

    .line 155
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv(Landroid/view/View;)V

    .line 156
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels(Landroid/view/View;)V

    .line 157
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio(Landroid/view/View;)V

    .line 158
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedVodItems()V

    .line 159
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayWatchlistItems()V

    .line 160
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedWebItems()V

    .line 161
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->applyHomeSectionsOrderAndVisibility(Landroid/view/View;)V

    .line 162
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupSectionNavigation(Landroid/view/View;)V

    .line 164
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    instance-of v0, p1, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    invoke-static {p1}, Lcom/gunes/tv/MainActivityTvHomeKt;->refreshWatchNext(Lcom/gunes/tv/MainActivity;)V

    :cond_2
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 133
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 134
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 135
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips(Landroid/view/View;)V

    .line 136
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner(Landroid/view/View;)V

    .line 137
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv(Landroid/view/View;)V

    .line 138
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels(Landroid/view/View;)V

    .line 139
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio(Landroid/view/View;)V

    .line 140
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedVodItems()V

    .line 141
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayWatchlistItems()V

    .line 142
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedWebItems()V

    .line 143
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->applyHomeSectionsOrderAndVisibility(Landroid/view/View;)V

    .line 144
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupSectionNavigation(Landroid/view/View;)V

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/gunes/tv/MainActivityTvHomeKt;->refreshWatchNext(Lcom/gunes/tv/MainActivity;)V

    :cond_2
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 110
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupWindowInsetsAndNotch(Landroid/view/View;)V

    .line 111
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupTopBarAndFilterChips(Landroid/view/View;)V

    .line 112
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupHeroBanner(Landroid/view/View;)V

    .line 114
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->applyAnnouncementColors(Landroid/view/View;)V

    .line 115
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->fetchAnnouncement(Landroid/view/View;)V

    .line 117
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv(Landroid/view/View;)V

    .line 118
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels(Landroid/view/View;)V

    .line 119
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio(Landroid/view/View;)V

    .line 120
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedVod(Landroid/view/View;)V

    .line 121
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupWatchlist(Landroid/view/View;)V

    .line 122
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedWeb(Landroid/view/View;)V

    .line 123
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->applyHomeSectionsOrderAndVisibility(Landroid/view/View;)V

    .line 124
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupTitleFocusAnimations(Landroid/view/View;)V

    .line 125
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupSectionNavigation(Landroid/view/View;)V

    .line 126
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupKeyListeners(Landroid/view/View;)V

    .line 127
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupBottomNavigationFocus(Landroid/view/View;)V

    .line 128
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupInitialFocus(Landroid/view/View;)V

    .line 129
    invoke-direct {p0, p1}, Lcom/gunes/tv/HomeFragment;->setupGridOverlay(Landroid/view/View;)V

    return-void
.end method

.method public final refreshSections()V
    .locals 1

    .line 169
    invoke-virtual {p0}, Lcom/gunes/tv/HomeFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 170
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedTv(Landroid/view/View;)V

    .line 171
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupFavoriteChannels(Landroid/view/View;)V

    .line 172
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupRecentlyWatchedRadio(Landroid/view/View;)V

    .line 173
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedVodItems()V

    .line 174
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayWatchlistItems()V

    .line 175
    invoke-direct {p0}, Lcom/gunes/tv/HomeFragment;->loadAndDisplayRecentlyWatchedWebItems()V

    .line 176
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->applyHomeSectionsOrderAndVisibility(Landroid/view/View;)V

    .line 177
    invoke-direct {p0, v0}, Lcom/gunes/tv/HomeFragment;->setupSectionNavigation(Landroid/view/View;)V

    :cond_0
    return-void
.end method
