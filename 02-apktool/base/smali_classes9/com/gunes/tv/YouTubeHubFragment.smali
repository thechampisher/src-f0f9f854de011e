.class public final Lcom/gunes/tv/YouTubeHubFragment;
.super Landroidx/fragment/app/Fragment;
.source "YouTubeHubFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/YouTubeHubFragment$Companion;,
        Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;,
        Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubeHubFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1047:1\n1563#2:1048\n1634#2,3:1049\n543#2,6:1052\n2746#2,3:1058\n295#2,2:1061\n1563#2:1063\n1634#2,3:1064\n1563#2:1067\n1634#2,3:1068\n2746#2,3:1071\n774#2:1074\n865#2,2:1075\n774#2:1077\n865#2,2:1078\n774#2:1080\n865#2,2:1081\n774#2:1084\n865#2,2:1085\n1869#2,2:1087\n1#3:1083\n*S KotlinDebug\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment\n*L\n371#1:1048\n371#1:1049,3\n401#1:1052,6\n435#1:1058,3\n480#1:1061,2\n560#1:1063\n560#1:1064,3\n582#1:1067\n582#1:1068,3\n631#1:1071,3\n672#1:1074\n672#1:1075,2\n757#1:1077\n757#1:1078,2\n770#1:1080\n770#1:1081,2\n796#1:1084\n796#1:1085,2\n802#1:1087,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a4\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0007\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 a2\u00020\u0001:\u0003abcB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J&\u00106\u001a\u0004\u0018\u00010\u000e2\u0006\u00107\u001a\u0002082\u0008\u00109\u001a\u0004\u0018\u00010:2\u0008\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u001a\u0010=\u001a\u00020>2\u0006\u0010?\u001a\u00020\u000e2\u0008\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u0018\u0010@\u001a\u00020A2\u0006\u0010B\u001a\u00020\u000e2\u0006\u0010C\u001a\u00020\u000eH\u0002J\u0008\u0010D\u001a\u00020>H\u0016J\u0008\u0010E\u001a\u00020>H\u0002J\u0010\u0010F\u001a\u00020>2\u0006\u0010G\u001a\u00020/H\u0002J\u0016\u0010H\u001a\u00020>2\u000c\u0010I\u001a\u0008\u0012\u0004\u0012\u00020K0JH\u0002J\u0016\u0010L\u001a\u00020>2\u000c\u0010M\u001a\u0008\u0012\u0004\u0012\u00020N0JH\u0002J\u0008\u0010O\u001a\u00020>H\u0002J\u0010\u0010P\u001a\u00020>2\u0006\u0010Q\u001a\u00020/H\u0002J\u0010\u0010R\u001a\u00020>2\u0006\u0010S\u001a\u00020AH\u0002J\u0008\u0010T\u001a\u00020>H\u0002J\u0010\u0010U\u001a\u00020>2\u0006\u0010V\u001a\u00020WH\u0002J\u0010\u0010X\u001a\u00020>2\u0006\u0010S\u001a\u00020AH\u0002J\u0008\u0010Y\u001a\u00020>H\u0002J\u0008\u0010Z\u001a\u00020>H\u0002J\u0010\u0010[\u001a\u00020>2\u0006\u0010\\\u001a\u00020/H\u0002J\u0008\u0010]\u001a\u00020>H\u0002J\u0010\u0010^\u001a\u00020/2\u0006\u0010_\u001a\u00020`H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020!X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020/X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010/X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010/X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u000103X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u000103X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000103X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006d"
    }
    d2 = {
        "Lcom/gunes/tv/YouTubeHubFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "btnBack",
        "Landroid/widget/ImageButton;",
        "btnExploreChannels",
        "Landroid/widget/Button;",
        "btnBrowseWeb",
        "etSearch",
        "Landroid/widget/EditText;",
        "btnClearSearch",
        "btnSearch",
        "layoutSearchResultsSection",
        "Landroid/view/View;",
        "tvSearchResultsTitle",
        "Landroid/widget/TextView;",
        "btnSearchOnWeb",
        "scrollSearchChannelChips",
        "Landroid/widget/HorizontalScrollView;",
        "layoutSearchChannelChips",
        "Landroid/widget/LinearLayout;",
        "tvSearchEmpty",
        "rvSearchResults",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "layoutContinueSection",
        "rvContinue",
        "tvDiscoverTitle",
        "btnSubscribeCategoryChannel",
        "btnRefreshDiscover",
        "layoutDiscoverCategoryChips",
        "layoutDiscoverChannelChips",
        "progressDiscover",
        "Landroid/widget/ProgressBar;",
        "tvDiscoverEmpty",
        "rvDiscoverVideos",
        "btnCatalogChannels",
        "btnAddChannel",
        "btnRefreshFeed",
        "layoutChannelChips",
        "progressFeed",
        "tvChannelsEmpty",
        "rvChannelVideos",
        "layoutHistorySection",
        "btnClearHistory",
        "rvHistory",
        "selectedDiscoverCategoryId",
        "",
        "selectedDiscoverChannelId",
        "selectedChannelId",
        "discoverFetchJob",
        "Lkotlinx/coroutines/Job;",
        "subscriptionsFetchJob",
        "searchFetchJob",
        "onCreateView",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onViewCreated",
        "",
        "view",
        "isDescendantOf",
        "",
        "child",
        "ancestor",
        "onResume",
        "setupListeners",
        "updateInHubSearchResults",
        "query",
        "renderSearchChannelChips",
        "matchingChannels",
        "",
        "Lcom/gunes/tv/YouTubeCatalogChannel;",
        "bindSearchVideos",
        "videos",
        "Lcom/gunes/tv/YouTubeFeedVideo;",
        "performYouTubeSearchOnWeb",
        "openLightweightYouTubeInBrowser",
        "targetUrl",
        "renderDiscoverSectionAndLoadFeed",
        "forceRefresh",
        "refreshLocalSections",
        "confirmRemoveHistoryItem",
        "item",
        "Lcom/gunes/tv/YouTubeHistoryEntry;",
        "renderChannelChipsAndLoadFeed",
        "showExploreChannelCatalogDialog",
        "showAddChannelDialog",
        "resolveAndSaveChannel",
        "rawInput",
        "hideKeyboard",
        "formatShortTime",
        "sec",
        "",
        "Companion",
        "YouTubeHistoryCardAdapter",
        "YouTubeFeedCardAdapter",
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

.field public static final Companion:Lcom/gunes/tv/YouTubeHubFragment$Companion;

.field public static final FRAGMENT_TAG:Ljava/lang/String; = "youtube_hub_fragment"


# instance fields
.field private btnAddChannel:Landroid/widget/Button;

.field private btnBack:Landroid/widget/ImageButton;

.field private btnBrowseWeb:Landroid/widget/Button;

.field private btnCatalogChannels:Landroid/widget/Button;

.field private btnClearHistory:Landroid/widget/Button;

.field private btnClearSearch:Landroid/widget/Button;

.field private btnExploreChannels:Landroid/widget/Button;

.field private btnRefreshDiscover:Landroid/widget/ImageButton;

.field private btnRefreshFeed:Landroid/widget/ImageButton;

.field private btnSearch:Landroid/widget/Button;

.field private btnSearchOnWeb:Landroid/widget/Button;

.field private btnSubscribeCategoryChannel:Landroid/widget/Button;

.field private discoverFetchJob:Lkotlinx/coroutines/Job;

.field private etSearch:Landroid/widget/EditText;

.field private layoutChannelChips:Landroid/widget/LinearLayout;

.field private layoutContinueSection:Landroid/view/View;

.field private layoutDiscoverCategoryChips:Landroid/widget/LinearLayout;

.field private layoutDiscoverChannelChips:Landroid/widget/LinearLayout;

.field private layoutHistorySection:Landroid/view/View;

.field private layoutSearchChannelChips:Landroid/widget/LinearLayout;

.field private layoutSearchResultsSection:Landroid/view/View;

.field private progressDiscover:Landroid/widget/ProgressBar;

.field private progressFeed:Landroid/widget/ProgressBar;

.field private rvChannelVideos:Landroidx/recyclerview/widget/RecyclerView;

.field private rvContinue:Landroidx/recyclerview/widget/RecyclerView;

.field private rvDiscoverVideos:Landroidx/recyclerview/widget/RecyclerView;

.field private rvHistory:Landroidx/recyclerview/widget/RecyclerView;

.field private rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

.field private scrollSearchChannelChips:Landroid/widget/HorizontalScrollView;

.field private searchFetchJob:Lkotlinx/coroutines/Job;

.field private selectedChannelId:Ljava/lang/String;

.field private selectedDiscoverCategoryId:Ljava/lang/String;

.field private selectedDiscoverChannelId:Ljava/lang/String;

.field private subscriptionsFetchJob:Lkotlinx/coroutines/Job;

.field private tvChannelsEmpty:Landroid/widget/TextView;

.field private tvDiscoverEmpty:Landroid/widget/TextView;

.field private tvDiscoverTitle:Landroid/widget/TextView;

.field private tvSearchEmpty:Landroid/widget/TextView;

.field private tvSearchResultsTitle:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-HLgzsApM9aB_QzPOf-idKeeT7o(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$12(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0m8yDXkkA7AO9ElDYUZNGT3nmjE(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed$lambda$3(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4pOpLmFCFqBvq-vU0P6SvjyfiI0(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$7(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6ON3bPgUe6-yfuQyE2KKL4txcBc(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed$lambda$3(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$6POnVQoVEBgSbIbdfAC5npMtMbw(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6hBlhsc7x8c2jpkvT6wwNTEtl2U(Landroid/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/YouTubeHubFragment;->showAddChannelDialog$lambda$5$1(Landroid/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7gEr-5joWNsuQ6ChKC9p86ZPBuI(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Apt_25FhKq0_Q3HPe5WYSPw7Wm4(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogCategory;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogCategory;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BRfrEPfBMtJrVTVqpGeBgM6qKl8(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$5(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EIsUCuLyABZ44pc8igDwoZxkDYU(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed$lambda$6(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EnVET7ympx2jScd25fNcpF3fFnw(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$H6czxBnNfyZAsqDyyv-dr21bVGc(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$6(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IwXEu7aElbjIxD8t7okBy6hXMeM(Lcom/gunes/tv/YouTubeHubFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/YouTubeHubFragment;->onResume$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LFL6Duaf0VsYYn2EIVEAzPKix1Q(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MtshvnQqrJZGacRO5KEuaUeqGuU(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nrxj8uDsYnvmBMl_6LDg65clQqI(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog$lambda$9(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$PahwFAm0J9G5Hq7F1rPQPMEFr_w(Landroid/content/Context;Lcom/gunes/tv/YouTubeHistoryEntry;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/YouTubeHubFragment;->confirmRemoveHistoryItem$lambda$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeHistoryEntry;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$QuUCTvfc9vC4XmlTXTcNFkbM10A(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$4(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$U_YaDpNIxaKmzWN-p0nspcKtvOY(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VHrYVMcm33VO571HtTzsJqmCq90(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WUPB26m0uLe7SWRsCGzgiTkz3hE(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed$lambda$3$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$XEqiv4RQjqwBDd4jTavdPxpM5Tg(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections$lambda$4(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XsQs2veS4odMWxyIlkk4z2XyoA8(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$10(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZKDBOQDAfK74MJM8P1X81kUSI5A(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections$lambda$5(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$aZlrf_wq099u7TA5YWss_9EYJy0(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$8(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bK2W23mslTGS4mZiMnd5kogzp8s(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeFeedVideo;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->bindSearchVideos$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeFeedVideo;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$g_tzhiP5POh6n8PtXz1uXLQKF-s(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeSavedChannel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeSavedChannel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gwbxosanC3cvf_BQJFN8iZaTR70(Landroid/content/Context;Ljava/util/List;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog$lambda$7(Landroid/content/Context;Ljava/util/List;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jmRVbEkQ3o_-bH0HPneyBvLWIzg(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mmmC_vw65DfDLg2vwrsjkwOQV-U(Landroid/widget/EditText;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->showAddChannelDialog$lambda$4(Landroid/widget/EditText;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$oPzG9_uNdNe0huPqhZDLzbenlkk(Landroid/content/Context;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$12$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$q1S9Fx2SKsJNUIKhT17xxVzE82A(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$3(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qQFSmN66wEDzNqgQGcxkQDyIdPI(Lcom/gunes/tv/YouTubeHubFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$11(Lcom/gunes/tv/YouTubeHubFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rXxuke1YW4Bqfit6SgkXXltsBHU(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed$lambda$4(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rwf8L-5J_4uZ8Il6F4fWTJUN480(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderSearchChannelChips$lambda$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sumNHonamPpsvC_h1YZjENCWJew(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners$lambda$9(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xdZXnWyYHHNpBjHhs3TpnQS_pm0(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog$lambda$6$1(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/YouTubeHubFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/YouTubeHubFragment;->Companion:Lcom/gunes/tv/YouTubeHubFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/YouTubeHubFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 97
    const-string/jumbo v0, "trending"

    iput-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverCategoryId:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$bindSearchVideos(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->bindSearchVideos(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$formatShortTime(Lcom/gunes/tv/YouTubeHubFragment;F)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->formatShortTime(F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getBtnClearSearch$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/Button;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnClearSearch:Landroid/widget/Button;

    return-object p0
.end method

.method public static final synthetic access$getEtSearch$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/EditText;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    return-object p0
.end method

.method public static final synthetic access$getProgressDiscover$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/ProgressBar;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->progressDiscover:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public static final synthetic access$getProgressFeed$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/ProgressBar;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->progressFeed:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public static final synthetic access$getRvChannelVideos$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvChannelVideos:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public static final synthetic access$getRvDiscoverVideos$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvDiscoverVideos:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public static final synthetic access$getTvChannelsEmpty$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/TextView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvChannelsEmpty:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$getTvDiscoverEmpty$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/TextView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvDiscoverEmpty:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$renderChannelChipsAndLoadFeed(Lcom/gunes/tv/YouTubeHubFragment;Z)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    return-void
.end method

.method public static final synthetic access$renderDiscoverSectionAndLoadFeed(Lcom/gunes/tv/YouTubeHubFragment;Z)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method public static final synthetic access$setSelectedChannelId$p(Lcom/gunes/tv/YouTubeHubFragment;Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$updateInHubSearchResults(Lcom/gunes/tv/YouTubeHubFragment;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->updateInHubSearchResults(Ljava/lang/String;)V

    return-void
.end method

.method private final bindSearchVideos(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            ">;)V"
        }
    .end annotation

    .line 364
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const-string/jumbo v2, "tvSearchEmpty"

    const/16 v3, 0x8

    const-string/jumbo v4, "rvSearchResults"

    const/4 v5, 0x0

    if-eqz v0, :cond_3

    .line 365
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvSearchEmpty:Landroid/widget/TextView;

    if-nez p1, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v5

    :cond_0
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 366
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v5

    :cond_1
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 367
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_2

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v5

    :cond_2
    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void

    .line 369
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvSearchEmpty:Landroid/widget/TextView;

    if-nez v0, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v5

    :cond_4
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 370
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_5

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v5

    :cond_5
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 371
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .line 1048
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1049
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1050
    check-cast v2, Lcom/gunes/tv/YouTubeFeedVideo;

    .line 371
    new-instance v3, Lcom/gunes/tv/YouTubeQueueItem;

    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeFeedVideo;->getVideoId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeFeedVideo;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v6, v7, v2}, Lcom/gunes/tv/YouTubeQueueItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1050
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1051
    :cond_6
    check-cast v1, Ljava/util/List;

    .line 372
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_7

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    move-object v5, v0

    :goto_1
    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;

    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v1}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;)V

    invoke-direct {v0, p0, p1, v2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v5, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private static final bindSearchVideos$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeFeedVideo;)Lkotlin/Unit;
    .locals 6

    const-string/jumbo v0, "video"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 373
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move-object v0, p0

    if-eqz v0, :cond_1

    .line 374
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getVideoId()Ljava/lang/String;

    move-result-object v1

    .line 375
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 376
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move-object v4, p1

    .line 373
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/MainActivity;->openYouTubeVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V

    .line 380
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final confirmRemoveHistoryItem(Lcom/gunes/tv/YouTubeHistoryEntry;)V
    .locals 4

    .line 603
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 604
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 605
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 606
    const-string v2, "Bu video ge\u00e7mi\u015ften kald\u0131r\u0131ls\u0131n m\u0131?"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 607
    const-string v2, "Kald\u0131r"

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda33;

    invoke-direct {v3, v0, p1, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda33;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeHistoryEntry;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 611
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/YouTubeHubFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 612
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static final confirmRemoveHistoryItem$lambda$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeHistoryEntry;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 608
    sget-object p3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->removeHistoryItem(Landroid/content/Context;Ljava/lang/String;)V

    .line 609
    invoke-direct {p2}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections()V

    return-void
.end method

.method private final formatShortTime(F)Ljava/lang/String;
    .locals 2

    float-to-int p1, p1

    const/4 v0, 0x0

    .line 913
    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 914
    div-int/lit8 v0, p1, 0x3c

    .line 915
    rem-int/lit8 p1, p1, 0x3c

    .line 916
    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%d:%02d"

    invoke-static {v1, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "format(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final hideKeyboard()V
    .locals 3

    .line 908
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_3

    .line 909
    iget-object v2, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    if-nez v2, :cond_2

    const-string v2, "etSearch"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_3
    return-void
.end method

.method private final isDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    .locals 1

    .line 180
    :goto_0
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    .line 182
    :cond_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private static final onResume$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;)V
    .locals 3

    .line 191
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->isHidden()Z

    move-result v0

    if-nez v0, :cond_4

    .line 192
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 193
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 194
    invoke-direct {p0, v1, v0}, Lcom/gunes/tv/YouTubeHubFragment;->isDescendantOf(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 195
    :cond_2
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnBrowseWeb:Landroid/widget/Button;

    if-nez p0, :cond_3

    const-string p0, "btnBrowseWeb"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object v2, p0

    :goto_1
    invoke-virtual {v2}, Landroid/widget/Button;->requestFocus()Z

    :cond_4
    :goto_2
    return-void
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 2

    .line 169
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->isHidden()Z

    move-result v0

    if-nez v0, :cond_3

    .line 170
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 171
    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->isDescendantOf(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 172
    :cond_1
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnBrowseWeb:Landroid/widget/Button;

    if-nez p0, :cond_2

    const-string p0, "btnBrowseWeb"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v1, p0

    :goto_1
    invoke-virtual {v1}, Landroid/widget/Button;->requestFocus()Z

    :cond_3
    return-void
.end method

.method private final openLightweightYouTubeInBrowser(Ljava/lang/String;)V
    .locals 5

    .line 401
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v0

    const-string v1, "getFragments(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1052
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 1053
    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 1054
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    .line 1055
    move-object v3, v1

    check-cast v3, Landroidx/fragment/app/Fragment;

    .line 401
    instance-of v4, v3, Lcom/gunes/tv/WebBrowserFragment;

    if-eqz v4, :cond_0

    check-cast v3, Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    instance-of v0, v1, Lcom/gunes/tv/WebBrowserFragment;

    if-eqz v0, :cond_2

    check-cast v1, Lcom/gunes/tv/WebBrowserFragment;

    goto :goto_1

    :cond_2
    move-object v1, v2

    .line 402
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    if-eqz v1, :cond_3

    .line 404
    invoke-virtual {v1, p1}, Lcom/gunes/tv/WebBrowserFragment;->loadUrlFromHub(Ljava/lang/String;)V

    return-void

    .line 406
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_4

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/MainActivity;

    :cond_4
    if-eqz v2, :cond_5

    const/4 v0, 0x0

    invoke-virtual {v2, p1, v0}, Lcom/gunes/tv/MainActivity;->openWebBrowser(Ljava/lang/String;Z)V

    :cond_5
    return-void
.end method

.method private final performYouTubeSearchOnWeb()V
    .locals 11

    .line 385
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "etSearch"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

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

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_2

    const-string v0, ""

    .line 386
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->hideKeyboard()V

    .line 387
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 388
    const-string v0, "https://m.youtube.com"

    invoke-direct {p0, v0}, Lcom/gunes/tv/YouTubeHubFragment;->openLightweightYouTubeInBrowser(Ljava/lang/String;)V

    return-void

    .line 391
    :cond_3
    sget-object v2, Lcom/gunes/tv/YouTubeHelper;->INSTANCE:Lcom/gunes/tv/YouTubeHelper;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/YouTubeHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 393
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v2, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v2, :cond_4

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/MainActivity;

    :cond_4
    move-object v3, v1

    if-eqz v3, :cond_5

    const/16 v9, 0xc

    const/4 v10, 0x0

    const-string v5, "YouTube"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v10}, Lcom/gunes/tv/MainActivity;->openYouTubeVideo$default(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZILjava/lang/Object;)V

    :cond_5
    return-void

    .line 396
    :cond_6
    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://m.youtube.com/results?search_query="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 397
    invoke-direct {p0, v0}, Lcom/gunes/tv/YouTubeHubFragment;->openLightweightYouTubeInBrowser(Ljava/lang/String;)V

    return-void
.end method

.method private final refreshLocalSections()V
    .locals 13

    .line 556
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    if-nez v6, :cond_0

    return-void

    .line 557
    :cond_0
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v0, v6}, Lcom/gunes/tv/YouTubeLibraryManager;->getContinueWatching(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 558
    move-object v0, v2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/16 v7, 0xa

    const/4 v8, 0x0

    const-string v3, "layoutContinueSection"

    const/16 v9, 0x8

    const/4 v10, 0x0

    if-nez v0, :cond_4

    .line 559
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutContinueSection:Landroid/view/View;

    if-nez v0, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v10

    :cond_1
    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    .line 560
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .line 1063
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v0, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1064
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1065
    check-cast v4, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 560
    new-instance v5, Lcom/gunes/tv/YouTubeQueueItem;

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v11, v12, v4}, Lcom/gunes/tv/YouTubeQueueItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1065
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1066
    :cond_2
    check-cast v3, Ljava/util/List;

    .line 561
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvContinue:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_3

    const-string/jumbo v0, "rvContinue"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v11, v10

    goto :goto_1

    :cond_3
    move-object v11, v0

    :goto_1
    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;

    new-instance v4, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda18;

    invoke-direct {v4, p0, v3}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;)V

    new-instance v5, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda19;

    invoke-direct {v5, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    const/4 v3, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v11, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    goto :goto_2

    .line 576
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutContinueSection:Landroid/view/View;

    if-nez v0, :cond_5

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v10

    :cond_5
    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 579
    :goto_2
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v0, v6}, Lcom/gunes/tv/YouTubeLibraryManager;->getRecentHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 580
    move-object v0, v2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const-string v3, "layoutHistorySection"

    if-nez v0, :cond_9

    .line 581
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutHistorySection:Landroid/view/View;

    if-nez v0, :cond_6

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v10

    :cond_6
    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    .line 582
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .line 1067
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v0, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1068
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1069
    check-cast v4, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 582
    new-instance v5, Lcom/gunes/tv/YouTubeQueueItem;

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v6, v7, v4}, Lcom/gunes/tv/YouTubeQueueItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1069
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1070
    :cond_7
    check-cast v3, Ljava/util/List;

    .line 583
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvHistory:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_8

    const-string/jumbo v0, "rvHistory"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_8
    move-object v10, v0

    :goto_4
    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;

    new-instance v4, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda20;

    invoke-direct {v4, p0, v3}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;)V

    new-instance v5, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda21;

    invoke-direct {v5, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v10, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void

    .line 598
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutHistorySection:Landroid/view/View;

    if-nez v0, :cond_a

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_5

    :cond_a
    move-object v10, v0

    :goto_5
    invoke-virtual {v10, v9}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private static final refreshLocalSections$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 6

    const-string v0, "item"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 565
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move-object v0, p0

    if-eqz v0, :cond_1

    .line 566
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v1

    .line 567
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 568
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move-object v4, p1

    .line 565
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/MainActivity;->openYouTubeVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V

    .line 572
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final refreshLocalSections$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 573
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->confirmRemoveHistoryItem(Lcom/gunes/tv/YouTubeHistoryEntry;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final refreshLocalSections$lambda$4(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 6

    const-string v0, "item"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 587
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move-object v0, p0

    if-eqz v0, :cond_1

    .line 588
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getVideoId()Ljava/lang/String;

    move-result-object v1

    .line 589
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 590
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move-object v4, p1

    .line 587
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/MainActivity;->openYouTubeVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V

    .line 594
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final refreshLocalSections$lambda$5(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeHistoryEntry;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 595
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->confirmRemoveHistoryItem(Lcom/gunes/tv/YouTubeHistoryEntry;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final renderChannelChipsAndLoadFeed(Z)V
    .locals 16

    move-object/from16 v0, p0

    .line 618
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 619
    :cond_0
    sget-object v2, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->getSavedChannels(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 620
    iget-object v3, v0, Lcom/gunes/tv/YouTubeHubFragment;->layoutChannelChips:Landroid/widget/LinearLayout;

    const-string v4, "layoutChannelChips"

    const/4 v5, 0x0

    if-nez v3, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v5

    :cond_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 622
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-string v6, "progressFeed"

    const-string/jumbo v7, "tvChannelsEmpty"

    const/16 v8, 0x8

    const/4 v9, 0x0

    if-eqz v3, :cond_5

    .line 623
    iput-object v5, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    .line 624
    iget-object v1, v0, Lcom/gunes/tv/YouTubeHubFragment;->tvChannelsEmpty:Landroid/widget/TextView;

    if-nez v1, :cond_2

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v5

    :cond_2
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 625
    iget-object v1, v0, Lcom/gunes/tv/YouTubeHubFragment;->progressFeed:Landroid/widget/ProgressBar;

    if-nez v1, :cond_3

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v5

    :cond_3
    invoke-virtual {v1, v8}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 626
    iget-object v1, v0, Lcom/gunes/tv/YouTubeHubFragment;->rvChannelVideos:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_4

    const-string/jumbo v1, "rvChannelVideos"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v5

    :cond_4
    invoke-virtual {v1, v5}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void

    .line 630
    :cond_5
    iget-object v3, v0, Lcom/gunes/tv/YouTubeHubFragment;->tvChannelsEmpty:Landroid/widget/TextView;

    if-nez v3, :cond_6

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v5

    :cond_6
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 631
    iget-object v3, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    if-eqz v3, :cond_a

    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .line 1071
    instance-of v7, v3, Ljava/util/Collection;

    if-eqz v7, :cond_7

    move-object v7, v3

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_7

    goto :goto_0

    .line 1072
    :cond_7
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 631
    invoke-virtual {v7}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_1

    .line 632
    :cond_9
    :goto_0
    iput-object v5, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    .line 635
    :cond_a
    :goto_1
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    .line 638
    sget v7, Lcom/gunes/tv/R$layout;->item_youtube_channel_chip:I

    iget-object v8, v0, Lcom/gunes/tv/YouTubeHubFragment;->layoutChannelChips:Landroid/widget/LinearLayout;

    if-nez v8, :cond_b

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v8, v5

    :cond_b
    check-cast v8, Landroid/view/ViewGroup;

    invoke-virtual {v3, v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    const-string v8, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Landroid/widget/TextView;

    .line 639
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "T\u00fcm\u00fc ("

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ")"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 640
    iget-object v10, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    const-string v11, "#FF9100"

    const/4 v12, -0x1

    if-nez v10, :cond_c

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    goto :goto_2

    :cond_c
    move v10, v12

    :goto_2
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 641
    new-instance v10, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda30;

    invoke-direct {v10, v0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 645
    iget-object v10, v0, Lcom/gunes/tv/YouTubeHubFragment;->layoutChannelChips:Landroid/widget/LinearLayout;

    if-nez v10, :cond_d

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v10, v5

    :cond_d
    check-cast v7, Landroid/view/View;

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 647
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_11

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 648
    sget v13, Lcom/gunes/tv/R$layout;->item_youtube_channel_chip:I

    iget-object v14, v0, Lcom/gunes/tv/YouTubeHubFragment;->layoutChannelChips:Landroid/widget/LinearLayout;

    if-nez v14, :cond_e

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v14, v5

    :cond_e
    check-cast v14, Landroid/view/ViewGroup;

    invoke-virtual {v3, v13, v14, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v13

    invoke-static {v13, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Landroid/widget/TextView;

    .line 649
    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeSavedChannel;->getName()Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 650
    iget-object v14, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    goto :goto_4

    :cond_f
    move v14, v12

    :goto_4
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 651
    new-instance v14, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda31;

    invoke-direct {v14, v0, v10}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeSavedChannel;)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 655
    new-instance v14, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;

    invoke-direct {v14, v1, v10, v0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 668
    iget-object v10, v0, Lcom/gunes/tv/YouTubeHubFragment;->layoutChannelChips:Landroid/widget/LinearLayout;

    if-nez v10, :cond_10

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v10, v5

    :cond_10
    check-cast v13, Landroid/view/View;

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    .line 671
    :cond_11
    iget-object v1, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    if-eqz v1, :cond_14

    .line 672
    check-cast v2, Ljava/lang/Iterable;

    .line 1074
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1075
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 672
    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 1075
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1076
    :cond_13
    move-object v2, v1

    check-cast v2, Ljava/util/List;

    .line 677
    :cond_14
    iget-object v1, v0, Lcom/gunes/tv/YouTubeHubFragment;->subscriptionsFetchJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_15

    const/4 v3, 0x1

    invoke-static {v1, v5, v3, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 678
    :cond_15
    iget-object v1, v0, Lcom/gunes/tv/YouTubeHubFragment;->progressFeed:Landroid/widget/ProgressBar;

    if-nez v1, :cond_16

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v5

    :cond_16
    invoke-virtual {v1, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 679
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v3, "getViewLifecycleOwner(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;

    move/from16 v3, p1

    invoke-direct {v1, v0, v2, v3, v5}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/coroutines/Continuation;)V

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lcom/gunes/tv/YouTubeHubFragment;->subscriptionsFetchJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final renderChannelChipsAndLoadFeed$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 642
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 643
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    return-void
.end method

.method private static final renderChannelChipsAndLoadFeed$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeSavedChannel;Landroid/view/View;)V
    .locals 0

    .line 652
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 653
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    return-void
.end method

.method private static final renderChannelChipsAndLoadFeed$lambda$3(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)Z
    .locals 2

    .line 656
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 657
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeSavedChannel;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 658
    const-string v0, "Bu kanal aboneliklerinizden kald\u0131r\u0131ls\u0131n m\u0131?"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 659
    const-string v0, "Kald\u0131r"

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 664
    sget p1, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p2, p1}, Lcom/gunes/tv/YouTubeHubFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 665
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p0, 0x1

    return p0
.end method

.method private static final renderChannelChipsAndLoadFeed$lambda$3$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 660
    sget-object p3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->removeChannel(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 661
    invoke-direct {p2, p0}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    .line 662
    invoke-direct {p2, p0}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method private final renderDiscoverSectionAndLoadFeed(Z)V
    .locals 16

    move-object/from16 v1, p0

    .line 413
    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 414
    :cond_0
    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 417
    iget-object v3, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverCategoryChips:Landroid/widget/LinearLayout;

    const-string v4, "layoutDiscoverCategoryChips"

    const/4 v5, 0x0

    if-nez v3, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v5

    :cond_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 418
    sget-object v3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v3}, Lcom/gunes/tv/YouTubeLibraryManager;->getDISCOVER_CATEGORIES()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v8, "null cannot be cast to non-null type android.widget.TextView"

    const/4 v9, 0x0

    if-eqz v6, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/YouTubeCatalogCategory;

    .line 419
    sget v10, Lcom/gunes/tv/R$layout;->item_youtube_channel_chip:I

    iget-object v11, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverCategoryChips:Landroid/widget/LinearLayout;

    if-nez v11, :cond_2

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v11, v5

    :cond_2
    check-cast v11, Landroid/view/ViewGroup;

    invoke-virtual {v0, v10, v11, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v9

    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/widget/TextView;

    .line 420
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeCatalogCategory;->getId()Ljava/lang/String;

    move-result-object v8

    iget-object v10, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverCategoryId:Ljava/lang/String;

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .line 421
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeCatalogCategory;->getTitle()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v8, :cond_3

    .line 422
    const-string v7, "#FF9100"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    goto :goto_1

    :cond_3
    const/4 v7, -0x1

    :goto_1
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 423
    new-instance v7, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda24;

    invoke-direct {v7, v1, v6}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogCategory;)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 430
    iget-object v6, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverCategoryChips:Landroid/widget/LinearLayout;

    if-nez v6, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v5

    :cond_4
    check-cast v9, Landroid/view/View;

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 434
    :cond_5
    sget-object v3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    iget-object v4, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverCategoryId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/gunes/tv/YouTubeLibraryManager;->getChannelsForDiscoverCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 435
    iget-object v4, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    if-eqz v4, :cond_9

    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .line 1058
    instance-of v6, v4, Ljava/util/Collection;

    if-eqz v6, :cond_6

    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_2

    .line 1059
    :cond_6
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 435
    invoke-virtual {v6}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v6

    iget-object v10, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_3

    .line 436
    :cond_8
    :goto_2
    iput-object v5, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    .line 439
    :cond_9
    :goto_3
    iget-object v4, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverChannelChips:Landroid/widget/LinearLayout;

    const-string v6, "layoutDiscoverChannelChips"

    if-nez v4, :cond_a

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v5

    :cond_a
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 440
    sget v4, Lcom/gunes/tv/R$layout;->item_youtube_channel_chip:I

    iget-object v10, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverChannelChips:Landroid/widget/LinearLayout;

    if-nez v10, :cond_b

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v10, v5

    :cond_b
    check-cast v10, Landroid/view/ViewGroup;

    invoke-virtual {v0, v4, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/widget/TextView;

    .line 441
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "T\u00fcm\u00fc ("

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " Kanal)"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    iget-object v10, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    const-string v11, "#00E5FF"

    if-nez v10, :cond_c

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    goto :goto_4

    :cond_c
    const-string v10, "#CBD5E1"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    :goto_4
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 443
    new-instance v10, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda25;

    invoke-direct {v10, v1}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 447
    iget-object v10, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverChannelChips:Landroid/widget/LinearLayout;

    if-nez v10, :cond_d

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v10, v5

    :cond_d
    check-cast v4, Landroid/view/View;

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 449
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string v12, "#4ADE80"

    if-eqz v10, :cond_13

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 450
    sget-object v13, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v2, v14}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v13

    .line 451
    iget-object v14, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    .line 452
    sget v15, Lcom/gunes/tv/R$layout;->item_youtube_channel_chip:I

    iget-object v7, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverChannelChips:Landroid/widget/LinearLayout;

    if-nez v7, :cond_e

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v5

    :cond_e
    check-cast v7, Landroid/view/ViewGroup;

    invoke-virtual {v0, v15, v7, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Landroid/widget/TextView;

    if-eqz v13, :cond_f

    .line 453
    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v15

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\u2605 "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    :cond_f
    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v5

    :goto_6
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v14, :cond_10

    .line 456
    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    goto :goto_7

    :cond_10
    if-eqz v13, :cond_11

    .line 457
    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    goto :goto_7

    :cond_11
    const/4 v5, -0x1

    .line 454
    :goto_7
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 461
    new-instance v5, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda26;

    invoke-direct {v5, v1, v10}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogChannel;)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 465
    new-instance v5, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda27;

    invoke-direct {v5, v2, v10, v1}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda27;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 476
    iget-object v5, v1, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverChannelChips:Landroid/widget/LinearLayout;

    if-nez v5, :cond_12

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    :cond_12
    check-cast v7, Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v5, 0x0

    const/4 v9, 0x0

    goto/16 :goto_5

    .line 480
    :cond_13
    move-object v0, v3

    check-cast v0, Ljava/lang/Iterable;

    .line 1061
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 480
    invoke-virtual {v5}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    goto :goto_8

    :cond_15
    const/4 v4, 0x0

    :goto_8
    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/YouTubeCatalogChannel;

    const/16 v0, 0x8

    .line 481
    const-string v4, "btnSubscribeCategoryChannel"

    if-eqz v5, :cond_1c

    .line 482
    iget-object v6, v1, Lcom/gunes/tv/YouTubeHubFragment;->btnSubscribeCategoryChannel:Landroid/widget/Button;

    if-nez v6, :cond_16

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v6, 0x0

    :cond_16
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 483
    sget-object v6, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v5}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    .line 484
    iget-object v7, v1, Lcom/gunes/tv/YouTubeHubFragment;->btnSubscribeCategoryChannel:Landroid/widget/Button;

    if-nez v7, :cond_17

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    :cond_17
    invoke-virtual {v5}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    if-eqz v6, :cond_18

    const-string/jumbo v10, "\u2713 Abone Olundu ("

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    goto :goto_9

    :cond_18
    const-string/jumbo v10, "\uff0b Abone Ol: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_9
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 485
    iget-object v7, v1, Lcom/gunes/tv/YouTubeHubFragment;->btnSubscribeCategoryChannel:Landroid/widget/Button;

    if-nez v7, :cond_19

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    :cond_19
    if-eqz v6, :cond_1a

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    goto :goto_a

    :cond_1a
    const-string v6, "#FFA733"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    :goto_a
    invoke-virtual {v7, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 486
    iget-object v6, v1, Lcom/gunes/tv/YouTubeHubFragment;->btnSubscribeCategoryChannel:Landroid/widget/Button;

    if-nez v6, :cond_1b

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v6, 0x0

    :cond_1b
    new-instance v4, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda28;

    invoke-direct {v4, v2, v5, v1}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda28;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v6, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_b

    .line 497
    :cond_1c
    iget-object v6, v1, Lcom/gunes/tv/YouTubeHubFragment;->btnSubscribeCategoryChannel:Landroid/widget/Button;

    if-nez v6, :cond_1d

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v6, 0x0

    :cond_1d
    invoke-virtual {v6, v0}, Landroid/widget/Button;->setVisibility(I)V

    :goto_b
    if-eqz v5, :cond_1e

    .line 501
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 506
    :cond_1e
    iget-object v4, v1, Lcom/gunes/tv/YouTubeHubFragment;->discoverFetchJob:Lkotlinx/coroutines/Job;

    if-eqz v4, :cond_1f

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v4, v7, v6, v7}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_c

    :cond_1f
    const/4 v7, 0x0

    .line 507
    :goto_c
    iget-object v4, v1, Lcom/gunes/tv/YouTubeHubFragment;->progressDiscover:Landroid/widget/ProgressBar;

    if-nez v4, :cond_20

    const-string v4, "progressDiscover"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v7

    :cond_20
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 508
    iget-object v4, v1, Lcom/gunes/tv/YouTubeHubFragment;->tvDiscoverEmpty:Landroid/widget/TextView;

    if-nez v4, :cond_21

    const-string/jumbo v4, "tvDiscoverEmpty"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v7

    :cond_21
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 510
    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeHubFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v4, "getViewLifecycleOwner(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7;

    const/4 v6, 0x0

    move/from16 v4, p1

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/Context;Ljava/util/List;ZLcom/gunes/tv/YouTubeCatalogChannel;Lkotlin/coroutines/Continuation;)V

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    move-object v6, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/YouTubeHubFragment;->discoverFetchJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final renderDiscoverSectionAndLoadFeed$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogCategory;Landroid/view/View;)V
    .locals 1

    .line 424
    iget-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverCategoryId:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogCategory;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 425
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogCategory;->getId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverCategoryId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 426
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 427
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    :cond_0
    return-void
.end method

.method private static final renderDiscoverSectionAndLoadFeed$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 444
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 445
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method private static final renderDiscoverSectionAndLoadFeed$lambda$3(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/view/View;)V
    .locals 0

    .line 462
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->selectedDiscoverChannelId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 463
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method private static final renderDiscoverSectionAndLoadFeed$lambda$4(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)Z
    .locals 2

    .line 466
    sget-object p3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, p0, v0, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->toggleChannelSubscription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    .line 469
    const-string v0, "\""

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p3, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" aboneliklerine eklendi"

    goto :goto_0

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" aboneliklerden \u00e7\u0131kar\u0131ld\u0131"

    :goto_0
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p3, 0x0

    .line 467
    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 471
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 472
    invoke-direct {p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    .line 473
    invoke-direct {p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final renderDiscoverSectionAndLoadFeed$lambda$6(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 2

    .line 487
    sget-object p3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, p0, v0, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->toggleChannelSubscription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    .line 490
    const-string v0, "\""

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p3, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" aboneliklerine eklendi"

    goto :goto_0

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" aboneliklerden \u00e7\u0131kar\u0131ld\u0131"

    :goto_0
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p3, 0x0

    .line 488
    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 492
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 493
    invoke-direct {p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    .line 494
    invoke-direct {p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    return-void
.end method

.method private final renderSearchChannelChips(Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogChannel;",
            ">;)V"
        }
    .end annotation

    .line 334
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 335
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutSearchChannelChips:Landroid/widget/LinearLayout;

    const-string v2, "layoutSearchChannelChips"

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_1
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 336
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string/jumbo v4, "scrollSearchChannelChips"

    if-eqz v1, :cond_3

    .line 337
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->scrollSearchChannelChips:Landroid/widget/HorizontalScrollView;

    if-nez p1, :cond_2

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v3, p1

    :goto_0
    const/16 p1, 0x8

    invoke-virtual {v3, p1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    return-void

    .line 340
    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment;->scrollSearchChannelChips:Landroid/widget/HorizontalScrollView;

    if-nez v1, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_4
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 341
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 343
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 344
    sget-object v6, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v5}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    .line 345
    sget v7, Lcom/gunes/tv/R$layout;->item_youtube_channel_chip:I

    iget-object v8, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutSearchChannelChips:Landroid/widget/LinearLayout;

    if-nez v8, :cond_5

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v8, v3

    :cond_5
    check-cast v8, Landroid/view/ViewGroup;

    invoke-virtual {v1, v7, v8, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    const-string v8, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Landroid/widget/TextView;

    .line 346
    invoke-virtual {v5}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v8

    if-eqz v6, :cond_6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "\u2713 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_6
    invoke-virtual {v5}, Lcom/gunes/tv/YouTubeCatalogChannel;->getCategoryTitle()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\uff0b "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_2
    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v6, :cond_7

    .line 347
    const-string v6, "#4ADE80"

    goto :goto_3

    :cond_7
    const-string v6, "#FFD54F"

    :goto_3
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 348
    new-instance v6, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda1;

    invoke-direct {v6, v0, v5, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 359
    iget-object v5, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutSearchChannelChips:Landroid/widget/LinearLayout;

    if-nez v5, :cond_8

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v3

    :cond_8
    check-cast v7, Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_1

    :cond_9
    :goto_4
    return-void
.end method

.method private static final renderSearchChannelChips$lambda$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 2

    .line 350
    sget-object p3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, p0, v0, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->toggleChannelSubscription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    .line 353
    const-string v0, "\""

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p3, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" aboneliklerine eklendi"

    goto :goto_0

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" aboneliklerden \u00e7\u0131kar\u0131ld\u0131"

    :goto_0
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p3, 0x0

    .line 351
    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 355
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 356
    invoke-direct {p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    .line 357
    iget-object p0, p2, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    const/4 p1, 0x0

    if-nez p0, :cond_1

    const-string p0, "etSearch"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p0, p1

    :cond_1
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    if-nez p1, :cond_3

    const-string p1, ""

    :cond_3
    invoke-direct {p2, p1}, Lcom/gunes/tv/YouTubeHubFragment;->updateInHubSearchResults(Ljava/lang/String;)V

    return-void
.end method

.method private final resolveAndSaveChannel(Ljava/lang/String;)V
    .locals 10

    .line 886
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 887
    :cond_0
    const-string v1, "Kanal do\u011frulan\u0131yor..."

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 888
    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment;->progressFeed:Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const-string v1, "progressFeed"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_1
    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 889
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;

    invoke-direct {v1, p0, v0, p1, v3}, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final setupListeners()V
    .locals 4

    .line 202
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnBack:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "btnBack"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnExploreChannels:Landroid/widget/Button;

    if-nez v0, :cond_1

    const-string v0, "btnExploreChannels"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnCatalogChannels:Landroid/widget/Button;

    if-nez v0, :cond_2

    const-string v0, "btnCatalogChannels"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnBrowseWeb:Landroid/widget/Button;

    if-nez v0, :cond_3

    const-string v0, "btnBrowseWeb"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_3
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnAddChannel:Landroid/widget/Button;

    const-string v2, "btnAddChannel"

    if-nez v0, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_4
    new-instance v3, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 224
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnAddChannel:Landroid/widget/Button;

    if-nez v0, :cond_5

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_5
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnRefreshDiscover:Landroid/widget/ImageButton;

    if-nez v0, :cond_6

    const-string v0, "btnRefreshDiscover"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_6
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnRefreshFeed:Landroid/widget/ImageButton;

    if-nez v0, :cond_7

    const-string v0, "btnRefreshFeed"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_7
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 236
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnClearSearch:Landroid/widget/Button;

    if-nez v0, :cond_8

    const-string v0, "btnClearSearch"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_8
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnSearch:Landroid/widget/Button;

    if-nez v0, :cond_9

    const-string v0, "btnSearch"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_9
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 245
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnSearchOnWeb:Landroid/widget/Button;

    if-nez v0, :cond_a

    const-string v0, "btnSearchOnWeb"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_a
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    const-string v2, "etSearch"

    if-nez v0, :cond_b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_b
    new-instance v3, Lcom/gunes/tv/YouTubeHubFragment$setupListeners$12;

    invoke-direct {v3, p0}, Lcom/gunes/tv/YouTubeHubFragment$setupListeners$12;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    check-cast v3, Landroid/text/TextWatcher;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 259
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    if-nez v0, :cond_c

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_c
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 281
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnClearHistory:Landroid/widget/Button;

    if-nez v0, :cond_d

    const-string v0, "btnClearHistory"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_d
    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setupListeners$lambda$0(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    .line 203
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private static final setupListeners$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    .line 207
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog()V

    return-void
.end method

.method private static final setupListeners$lambda$10(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    .line 246
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->performYouTubeSearchOnWeb()V

    return-void
.end method

.method private static final setupListeners$lambda$11(Lcom/gunes/tv/YouTubeHubFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 p1, 0x3

    const/4 v0, 0x0

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 261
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

    .line 263
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    const/4 p2, 0x0

    if-nez p1, :cond_2

    const-string p1, "etSearch"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, p2

    :cond_2
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    move-object p1, p2

    :goto_1
    if-nez p1, :cond_4

    const-string p1, ""

    .line 264
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->hideKeyboard()V

    .line 265
    move-object p3, p1

    check-cast p3, Ljava/lang/CharSequence;

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-lez p3, :cond_a

    .line 266
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->updateInHubSearchResults(Ljava/lang/String;)V

    .line 267
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    const-string/jumbo p3, "rvSearchResults"

    if-nez p1, :cond_5

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, p2

    :cond_5
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    :cond_6
    if-lez v0, :cond_8

    .line 268
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p0, :cond_7

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    move-object p2, p0

    :goto_2
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    goto :goto_4

    .line 270
    :cond_8
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnSearchOnWeb:Landroid/widget/Button;

    if-nez p0, :cond_9

    const-string p0, "btnSearchOnWeb"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    move-object p2, p0

    :goto_3
    invoke-virtual {p2}, Landroid/widget/Button;->requestFocus()Z

    goto :goto_4

    .line 273
    :cond_a
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->performYouTubeSearchOnWeb()V

    :goto_4
    const/4 p0, 0x1

    return p0
.end method

.method private static final setupListeners$lambda$12(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 3

    .line 282
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 283
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 284
    const-string v1, "YouTube Ge\u00e7mi\u015fini Temizle"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 285
    const-string v1, "T\u00fcm YouTube izleme ge\u00e7mi\u015finiz silinsin mi?"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 286
    const-string v1, "Temizle"

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda29;

    invoke-direct {v2, p1, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda29;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 290
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/YouTubeHubFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 291
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static final setupListeners$lambda$12$0(Landroid/content/Context;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 287
    sget-object p2, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p2, p0}, Lcom/gunes/tv/YouTubeLibraryManager;->clearHistory(Landroid/content/Context;)V

    .line 288
    invoke-direct {p1}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections()V

    return-void
.end method

.method private static final setupListeners$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    .line 211
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog()V

    return-void
.end method

.method private static final setupListeners$lambda$3(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    .line 215
    const-string p1, "https://m.youtube.com"

    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->openLightweightYouTubeInBrowser(Ljava/lang/String;)V

    return-void
.end method

.method private static final setupListeners$lambda$4(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;Z)V
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnAddChannel:Landroid/widget/Button;

    if-nez p0, :cond_0

    const-string p0, "btnAddChannel"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    if-eqz p2, :cond_1

    .line 220
    const-string p1, "#00E5FF"

    goto :goto_0

    :cond_1
    const-string p1, "#FFA733"

    :goto_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    .line 219
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method

.method private static final setupListeners$lambda$5(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    .line 225
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->showAddChannelDialog()V

    return-void
.end method

.method private static final setupListeners$lambda$6(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 229
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method private static final setupListeners$lambda$7(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 233
    invoke-direct {p0, p1}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    return-void
.end method

.method private static final setupListeners$lambda$8(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 1

    .line 237
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    if-nez p1, :cond_0

    const-string p1, "etSearch"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    const-string v0, ""

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 238
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->hideKeyboard()V

    return-void
.end method

.method private static final setupListeners$lambda$9(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 0

    .line 242
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->performYouTubeSearchOnWeb()V

    return-void
.end method

.method private final showAddChannelDialog()V
    .locals 16

    move-object/from16 v0, p0

    .line 819
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 820
    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/16 v3, 0x10

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 823
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 824
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 825
    invoke-virtual {v4, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 828
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 829
    const-string v6, "@kanaladi, kanal ad\u0131 veya YouTube kanal ba\u011flant\u0131s\u0131"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 830
    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v6, -0x1

    .line 831
    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setTextColor(I)V

    .line 832
    const-string v7, "#94A3B8"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 834
    move-object v7, v3

    check-cast v7, Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 836
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 837
    const-string v8, "H\u0131zl\u0131 Ekle (\u00d6nerilen Kanallar):"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 838
    const-string v8, "#FFD54F"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41400000    # 12.0f

    .line 839
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v8, 0xe

    int-to-float v8, v8

    mul-float/2addr v8, v2

    float-to-int v8, v8

    const/4 v9, 0x6

    int-to-float v9, v9

    mul-float/2addr v9, v2

    float-to-int v9, v9

    const/4 v10, 0x0

    .line 840
    invoke-virtual {v7, v10, v8, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 842
    check-cast v7, Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 844
    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-direct {v7, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 845
    const-string/jumbo v8, "\u2b50 \u00d6zel YouTube Kanal\u0131 Ekle"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 846
    new-instance v8, Landroid/widget/ScrollView;

    invoke-direct {v8, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object v11, v4

    check-cast v11, Landroid/view/View;

    invoke-virtual {v8, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    check-cast v8, Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 847
    const-string v8, "Ekle"

    check-cast v8, Ljava/lang/CharSequence;

    new-instance v11, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda11;

    invoke-direct {v11, v3, v0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda11;-><init>(Landroid/widget/EditText;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v7, v8, v11}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 853
    sget v7, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {v0, v7}, Lcom/gunes/tv/YouTubeHubFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v8, 0x0

    invoke-virtual {v3, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 854
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    .line 856
    sget-object v7, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v7}, Lcom/gunes/tv/YouTubeLibraryManager;->getCATALOG_CHANNELS()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    const/16 v8, 0xc

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 857
    sget-object v11, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v8}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v1, v12}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v11

    .line 858
    new-instance v12, Landroid/widget/Button;

    invoke-direct {v12, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 859
    const-string v13, ")"

    const-string v14, " ("

    if-eqz v11, :cond_1

    invoke-virtual {v8}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v8}, Lcom/gunes/tv/YouTubeCatalogChannel;->getHandle()Ljava/lang/String;

    move-result-object v6

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "\u2713 "

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    invoke-virtual {v8}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8}, Lcom/gunes/tv/YouTubeCatalogChannel;->getHandle()Ljava/lang/String;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v15, "\uff0b "

    invoke-direct {v10, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v12, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, 0x0

    .line 860
    invoke-virtual {v12, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    if-eqz v11, :cond_2

    .line 861
    const-string v6, "#4ADE80"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    goto :goto_2

    :cond_2
    const/4 v6, -0x1

    :goto_2
    invoke-virtual {v12, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 862
    sget v6, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v12, v6}, Landroid/widget/Button;->setBackgroundResource(I)V

    const/4 v6, 0x1

    .line 863
    invoke-virtual {v12, v6}, Landroid/widget/Button;->setFocusable(Z)V

    .line 864
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x28

    int-to-float v11, v11

    mul-float/2addr v11, v2

    float-to-int v11, v11

    const/4 v13, -0x1

    invoke-direct {v10, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 868
    iput v9, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 867
    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    .line 864
    invoke-virtual {v12, v10}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 870
    new-instance v10, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda22;

    invoke-direct {v10, v3, v1, v8, v0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda22;-><init>(Landroid/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v12, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 879
    check-cast v12, Landroid/view/View;

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v10, v5

    move v5, v6

    move v6, v13

    goto/16 :goto_0

    .line 882
    :cond_3
    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showAddChannelDialog$lambda$4(Landroid/widget/EditText;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 848
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    const-string p0, ""

    .line 849
    :cond_1
    move-object p2, p0

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 850
    invoke-direct {p1, p0}, Lcom/gunes/tv/YouTubeHubFragment;->resolveAndSaveChannel(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private static final showAddChannelDialog$lambda$5$1(Landroid/app/AlertDialog;Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 7

    .line 871
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    .line 872
    sget-object p0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    new-instance v0, Lcom/gunes/tv/YouTubeSavedChannel;

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/YouTubeLibraryManager;->addChannel(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;)V

    .line 873
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p3, Lcom/gunes/tv/YouTubeHubFragment;->selectedChannelId:Ljava/lang/String;

    .line 874
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "\""

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\" aboneliklerine eklendi"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 875
    invoke-direct {p3, p2}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    .line 876
    invoke-direct {p3, p2}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method private final showExploreChannelCatalogDialog()V
    .locals 16

    move-object/from16 v0, p0

    .line 716
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 717
    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/16 v3, 0x10

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 720
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 721
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 722
    invoke-virtual {v4, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 725
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 726
    const-string v6, "Abone oldu\u011fun kanallar \'\u2b50 Aboneliklerim\' vitrinine eklenir ve yeni videolar\u0131 reklams\u0131z, kota s\u0131n\u0131rs\u0131z resmi RSS \u00fczerinden otomatik listelenir."

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 727
    const-string v6, "#94A3B8"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 728
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v6, 0xc

    int-to-float v6, v6

    mul-float/2addr v6, v2

    float-to-int v6, v6

    const/4 v7, 0x0

    .line 729
    invoke-virtual {v3, v7, v7, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 731
    check-cast v3, Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 734
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 735
    const-string/jumbo v6, "\u26a1 \u00d6nerilen Pop\u00fcler Ba\u015flang\u0131\u00e7 Paketini Aboneliklerime Ekle"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 736
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 v6, -0x1

    .line 737
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 738
    sget v8, Lcom/gunes/tv/R$drawable;->bg_osd_btn_accent:I

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 739
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setFocusable(Z)V

    .line 740
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2a

    int-to-float v9, v9

    mul-float/2addr v9, v2

    float-to-int v9, v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0xe

    int-to-float v9, v9

    mul-float/2addr v9, v2

    float-to-int v9, v9

    .line 744
    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 743
    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    .line 740
    invoke-virtual {v3, v8}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 747
    move-object v8, v3

    check-cast v8, Landroid/view/View;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 749
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 757
    sget-object v9, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v9}, Lcom/gunes/tv/YouTubeLibraryManager;->getDISCOVER_CATEGORIES()Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .line 1077
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .line 1078
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lcom/gunes/tv/YouTubeCatalogCategory;

    .line 758
    invoke-virtual {v12}, Lcom/gunes/tv/YouTubeCatalogCategory;->getId()Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v13, "trending"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    .line 1078
    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1079
    :cond_2
    check-cast v10, Ljava/util/List;

    .line 761
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/YouTubeCatalogCategory;

    .line 762
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 763
    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogCategory;->getTitle()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 764
    const-string v12, "#FFD54F"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41500000    # 13.0f

    .line 765
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v12, 0xa

    int-to-float v12, v12

    mul-float/2addr v12, v2

    float-to-int v12, v12

    const/4 v13, 0x6

    int-to-float v13, v13

    mul-float/2addr v13, v2

    float-to-int v13, v13

    .line 766
    invoke-virtual {v11, v7, v12, v7, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 768
    check-cast v11, Landroid/view/View;

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 770
    sget-object v11, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v11}, Lcom/gunes/tv/YouTubeLibraryManager;->getCATALOG_CHANNELS()Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .line 1080
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .line 1081
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 770
    invoke-virtual {v15}, Lcom/gunes/tv/YouTubeCatalogChannel;->getCategoryId()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10}, Lcom/gunes/tv/YouTubeCatalogCategory;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v15, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1081
    invoke-interface {v12, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_3
    const/4 v6, -0x1

    goto :goto_2

    .line 1082
    :cond_4
    check-cast v12, Ljava/util/List;

    .line 771
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 772
    new-instance v11, Landroid/widget/Button;

    invoke-direct {v11, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 773
    invoke-virtual {v11, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 774
    sget v12, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 775
    invoke-virtual {v11, v5}, Landroid/widget/Button;->setFocusable(Z)V

    .line 776
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x28

    int-to-float v14, v14

    mul-float/2addr v14, v2

    float-to-int v14, v14

    const/4 v15, -0x1

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 780
    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 779
    check-cast v12, Landroid/view/ViewGroup$LayoutParams;

    .line 776
    invoke-virtual {v11, v12}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 782
    new-instance v12, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda34;

    invoke-direct {v12, v1, v10, v11, v0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda34;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 789
    invoke-static {v1, v10, v11}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog$updateButtonStyle(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;)V

    .line 790
    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    check-cast v11, Landroid/view/View;

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    :cond_5
    const/4 v6, -0x1

    goto/16 :goto_1

    .line 795
    :cond_6
    new-instance v2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda35;

    invoke-direct {v2, v1, v8, v0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda35;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 808
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 809
    const-string/jumbo v3, "\ud83e\udded YouTube Kanal Katalo\u011fu"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 810
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    check-cast v4, Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 811
    const-string v2, "Tamam"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 812
    const-string/jumbo v2, "\uff0b \u00d6zel @Kanal Ekle"

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda36;

    invoke-direct {v3, v0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda36;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 815
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static final showExploreChannelCatalogDialog$lambda$6$1(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 2

    .line 783
    sget-object p4, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, p0, v0, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->toggleChannelSubscription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 784
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog$updateButtonStyle(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;)V

    const/4 p0, 0x0

    .line 785
    invoke-direct {p3, p0}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    .line 786
    invoke-direct {p3, p0}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method private static final showExploreChannelCatalogDialog$lambda$7(Landroid/content/Context;Ljava/util/List;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V
    .locals 10

    .line 796
    sget-object p3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p3}, Lcom/gunes/tv/YouTubeLibraryManager;->getCATALOG_CHANNELS()Ljava/util/List;

    move-result-object p3

    check-cast p3, Ljava/lang/Iterable;

    .line 1084
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1085
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 796
    invoke-virtual {v2}, Lcom/gunes/tv/YouTubeCatalogChannel;->isTrendingHighlight()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1085
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1086
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 797
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_2
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 798
    sget-object v2, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 799
    sget-object v2, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    new-instance v3, Lcom/gunes/tv/YouTubeSavedChannel;

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x4

    const/4 v9, 0x0

    const-wide/16 v6, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/YouTubeSavedChannel;-><init>(Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v2, p0, v3}, Lcom/gunes/tv/YouTubeLibraryManager;->addChannel(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;)V

    goto :goto_1

    .line 802
    :cond_3
    check-cast p1, Ljava/lang/Iterable;

    .line 1087
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lkotlin/Pair;

    invoke-virtual {p3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/YouTubeCatalogChannel;

    invoke-virtual {p3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    .line 802
    invoke-static {p0, v1, p3}, Lcom/gunes/tv/YouTubeHubFragment;->showExploreChannelCatalogDialog$updateButtonStyle(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;)V

    goto :goto_2

    .line 803
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " pop\u00fcler kanal aboneliklerine eklendi"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p3, 0x0

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 804
    invoke-direct {p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    .line 805
    invoke-direct {p2, p3}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    return-void
.end method

.method private static final showExploreChannelCatalogDialog$lambda$9(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 813
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->showAddChannelDialog()V

    return-void
.end method

.method private static final showExploreChannelCatalogDialog$updateButtonStyle(Landroid/content/Context;Lcom/gunes/tv/YouTubeCatalogChannel;Landroid/widget/Button;)V
    .locals 4

    .line 752
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getChannelId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    .line 753
    const-string v0, " ("

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeCatalogChannel;->getHandle()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    if-eqz p0, :cond_0

    const-string/jumbo v3, "\u2713 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") \u2014 Abone Olundu"

    goto :goto_0

    :cond_0
    const-string/jumbo v3, "\uff0b "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    if-eqz p0, :cond_1

    .line 754
    const-string p0, "#4ADE80"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, -0x1

    :goto_1
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method

.method private final updateInHubSearchResults(Ljava/lang/String;)V
    .locals 11

    .line 298
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_1

    :cond_0
    move-object v1, p0

    goto/16 :goto_3

    .line 299
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment;->searchFetchJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v3, 0x1

    invoke-static {v0, v1, v3, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 301
    :cond_2
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v3, "layoutSearchResultsSection"

    if-eqz v0, :cond_4

    .line 302
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutSearchResultsSection:Landroid/view/View;

    if-nez p1, :cond_3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v1, p1

    :goto_0
    const/16 p1, 0x8

    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 307
    :cond_4
    sget-object v0, Lcom/gunes/tv/YouTubeHelper;->INSTANCE:Lcom/gunes/tv/YouTubeHelper;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/YouTubeHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 309
    iget-object v4, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutSearchResultsSection:Landroid/view/View;

    if-nez v4, :cond_5

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v1

    :cond_5
    const/4 v3, 0x0

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 310
    iget-object v3, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvSearchResultsTitle:Landroid/widget/TextView;

    if-nez v3, :cond_6

    const-string/jumbo v3, "tvSearchResultsTitle"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v1

    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\ud83d\udd0e Hub \u0130\u00e7i Sonu\u00e7lar: \""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    iget-object v3, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnSearchOnWeb:Landroid/widget/Button;

    if-nez v3, :cond_7

    const-string v3, "btnSearchOnWeb"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    move-object v1, v3

    :goto_1
    if-eqz v0, :cond_8

    const-string/jumbo v0, "\u25b6 Videoyu Do\u011frudan A\u00e7"

    goto :goto_2

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83c\udf10 T\u00fcm YouTube\'da Ara: \""

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 313
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v0, v2, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->searchInCatalogAndFeeds(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/YouTubeHubSearchResult;

    move-result-object v0

    .line 314
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubSearchResult;->getMatchingChannels()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/gunes/tv/YouTubeHubFragment;->renderSearchChannelChips(Ljava/util/List;)V

    .line 315
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubSearchResult;->getMatchingVideos()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/gunes/tv/YouTubeHubFragment;->bindSearchVideos(Ljava/util/List;)V

    .line 318
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubSearchResult;->getMatchingChannels()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 319
    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubSearchResult;->getMatchingChannels()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    .line 320
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$updateInHubSearchResults$1;

    const/4 v5, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/YouTubeHubFragment$updateInHubSearchResults$1;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x3

    const/4 v10, 0x0

    move-object v5, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, v1, Lcom/gunes/tv/YouTubeHubFragment;->searchFetchJob:Lkotlinx/coroutines/Job;

    :goto_3
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    sget p3, Lcom/gunes/tv/R$layout;->fragment_youtube_hub:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onResume()V
    .locals 2

    .line 188
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 189
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections()V

    .line 190
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 116
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_hub_back:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v0, "findViewById(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnBack:Landroid/widget/ImageButton;

    .line 117
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_hub_explore_channels:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnExploreChannels:Landroid/widget/Button;

    .line 118
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_hub_browse:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnBrowseWeb:Landroid/widget/Button;

    .line 119
    sget p2, Lcom/gunes/tv/R$id;->et_yt_hub_search:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->etSearch:Landroid/widget/EditText;

    .line 120
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_hub_clear_search:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnClearSearch:Landroid/widget/Button;

    .line 121
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_hub_search:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnSearch:Landroid/widget/Button;

    .line 123
    sget p2, Lcom/gunes/tv/R$id;->layout_yt_search_results_section:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutSearchResultsSection:Landroid/view/View;

    .line 124
    sget p2, Lcom/gunes/tv/R$id;->tv_yt_search_results_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvSearchResultsTitle:Landroid/widget/TextView;

    .line 125
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_search_on_web:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnSearchOnWeb:Landroid/widget/Button;

    .line 126
    sget p2, Lcom/gunes/tv/R$id;->scroll_yt_search_channel_chips:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/HorizontalScrollView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->scrollSearchChannelChips:Landroid/widget/HorizontalScrollView;

    .line 127
    sget p2, Lcom/gunes/tv/R$id;->layout_yt_search_channel_chips:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutSearchChannelChips:Landroid/widget/LinearLayout;

    .line 128
    sget p2, Lcom/gunes/tv/R$id;->tv_yt_search_empty:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvSearchEmpty:Landroid/widget/TextView;

    .line 129
    sget p2, Lcom/gunes/tv/R$id;->rv_yt_search_results:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    .line 131
    sget p2, Lcom/gunes/tv/R$id;->layout_yt_continue_section:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutContinueSection:Landroid/view/View;

    .line 132
    sget p2, Lcom/gunes/tv/R$id;->rv_yt_continue:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvContinue:Landroidx/recyclerview/widget/RecyclerView;

    .line 134
    sget p2, Lcom/gunes/tv/R$id;->tv_yt_discover_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvDiscoverTitle:Landroid/widget/TextView;

    .line 135
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_subscribe_category_channel:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnSubscribeCategoryChannel:Landroid/widget/Button;

    .line 136
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_refresh_discover:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnRefreshDiscover:Landroid/widget/ImageButton;

    .line 137
    sget p2, Lcom/gunes/tv/R$id;->layout_yt_discover_category_chips:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverCategoryChips:Landroid/widget/LinearLayout;

    .line 138
    sget p2, Lcom/gunes/tv/R$id;->layout_yt_discover_channel_chips:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutDiscoverChannelChips:Landroid/widget/LinearLayout;

    .line 139
    sget p2, Lcom/gunes/tv/R$id;->progress_yt_discover:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->progressDiscover:Landroid/widget/ProgressBar;

    .line 140
    sget p2, Lcom/gunes/tv/R$id;->tv_yt_discover_empty:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvDiscoverEmpty:Landroid/widget/TextView;

    .line 141
    sget p2, Lcom/gunes/tv/R$id;->rv_yt_discover_videos:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvDiscoverVideos:Landroidx/recyclerview/widget/RecyclerView;

    .line 143
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_catalog_channels:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnCatalogChannels:Landroid/widget/Button;

    .line 144
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_add_channel:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnAddChannel:Landroid/widget/Button;

    .line 145
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_refresh_feed:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnRefreshFeed:Landroid/widget/ImageButton;

    .line 146
    sget p2, Lcom/gunes/tv/R$id;->layout_yt_channel_chips:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutChannelChips:Landroid/widget/LinearLayout;

    .line 147
    sget p2, Lcom/gunes/tv/R$id;->progress_yt_feed:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->progressFeed:Landroid/widget/ProgressBar;

    .line 148
    sget p2, Lcom/gunes/tv/R$id;->tv_yt_channels_empty:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->tvChannelsEmpty:Landroid/widget/TextView;

    .line 149
    sget p2, Lcom/gunes/tv/R$id;->rv_yt_channel_videos:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvChannelVideos:Landroidx/recyclerview/widget/RecyclerView;

    .line 151
    sget p2, Lcom/gunes/tv/R$id;->layout_yt_history_section:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->layoutHistorySection:Landroid/view/View;

    .line 152
    sget p2, Lcom/gunes/tv/R$id;->btn_yt_clear_history:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnClearHistory:Landroid/widget/Button;

    .line 153
    sget p2, Lcom/gunes/tv/R$id;->rv_yt_history:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvHistory:Landroidx/recyclerview/widget/RecyclerView;

    .line 155
    iget-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvSearchResults:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const-string/jumbo p2, "rvSearchResults"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_0
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 156
    iget-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvContinue:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p2, :cond_1

    const-string/jumbo p2, "rvContinue"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_1
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 157
    iget-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvDiscoverVideos:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p2, :cond_2

    const-string/jumbo p2, "rvDiscoverVideos"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_2
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 158
    iget-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvChannelVideos:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p2, :cond_3

    const-string/jumbo p2, "rvChannelVideos"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_3
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 159
    iget-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->rvHistory:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p2, :cond_4

    const-string/jumbo p2, "rvHistory"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_4
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 161
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->setupListeners()V

    .line 162
    invoke-direct {p0}, Lcom/gunes/tv/YouTubeHubFragment;->refreshLocalSections()V

    .line 163
    invoke-direct {p0, v3}, Lcom/gunes/tv/YouTubeHubFragment;->renderDiscoverSectionAndLoadFeed(Z)V

    .line 164
    invoke-direct {p0, v3}, Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V

    .line 167
    iget-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment;->btnBrowseWeb:Landroid/widget/Button;

    if-nez p2, :cond_5

    const-string p2, "btnBrowseWeb"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    move-object v0, p2

    :goto_0
    invoke-virtual {v0}, Landroid/widget/Button;->requestFocus()Z

    .line 168
    new-instance p2, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)V

    const-wide/16 v0, 0x78

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
