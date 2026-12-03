.class public final Lcom/gunes/tv/UserChannelListViewerFragment;
.super Landroidx/fragment/app/Fragment;
.source "UserChannelListViewerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/UserChannelListViewerFragment$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUserChannelListViewerFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UserChannelListViewerFragment.kt\ncom/gunes/tv/UserChannelListViewerFragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,452:1\n774#2:453\n865#2,2:454\n1563#2:467\n1634#2,3:468\n1563#2:472\n1634#2,3:473\n1878#2,3:476\n1761#2,3:479\n360#2,7:482\n1563#2:489\n1634#2,3:490\n360#2,7:493\n1563#2:500\n1634#2,3:501\n382#3,7:456\n126#4:463\n153#4,3:464\n1#5:471\n*S KotlinDebug\n*F\n+ 1 UserChannelListViewerFragment.kt\ncom/gunes/tv/UserChannelListViewerFragment\n*L\n178#1:453\n178#1:454,2\n210#1:467\n210#1:468,3\n243#1:472\n243#1:473,3\n265#1:476,3\n289#1:479,3\n312#1:482,7\n342#1:489\n342#1:490,3\n347#1:493,7\n383#1:500\n383#1:501,3\n193#1:456,7\n196#1:463\n196#1:464,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0098\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0015\n\u0002\u0010\"\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 Q2\u00020\u0001:\u0001QB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010&\u001a\u00020\'2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J\u0010\u0010*\u001a\u00020\'2\u0006\u0010+\u001a\u00020)H\u0016J$\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020/2\u0008\u00100\u001a\u0004\u0018\u0001012\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J\u001a\u00102\u001a\u00020\'2\u0006\u00103\u001a\u00020-2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J\u0008\u00104\u001a\u00020\'H\u0016J\u0008\u00105\u001a\u00020\'H\u0002J\u0008\u00106\u001a\u00020\'H\u0002J\u0008\u00107\u001a\u00020\'H\u0002J\u0008\u00108\u001a\u00020\'H\u0002J\u0008\u00109\u001a\u00020\'H\u0002J\u0016\u0010:\u001a\u00020\'2\u000c\u0010;\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011H\u0002J\u0016\u0010<\u001a\u00020\'2\u000c\u0010;\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011H\u0002J\u0008\u0010=\u001a\u00020\'H\u0002J\u0010\u0010>\u001a\u00020\'2\u0006\u0010?\u001a\u00020\u0015H\u0002J\u0010\u0010@\u001a\u00020\'2\u0006\u0010?\u001a\u00020\u0015H\u0002J\u000e\u0010A\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0011H\u0002J\u0018\u0010B\u001a\u00020\'2\u0006\u0010?\u001a\u00020\u00152\u0006\u0010C\u001a\u00020\u001eH\u0002J\u0008\u0010D\u001a\u00020\'H\u0002J\u0008\u0010E\u001a\u00020\'H\u0002J\u000e\u0010F\u001a\u0008\u0012\u0004\u0012\u00020\u000c0GH\u0002J\u0008\u0010H\u001a\u00020\u000cH\u0002J\u0010\u0010I\u001a\u00020\'2\u0006\u0010?\u001a\u00020\u0015H\u0002J\u0010\u0010J\u001a\u00020\'2\u0006\u0010K\u001a\u00020\u000cH\u0002J\u0018\u0010L\u001a\u00020M2\u0006\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020MH\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001d\u001a\u00020\u001e8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001d\u0010\u001fR\u001b\u0010 \u001a\u00020!8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008$\u0010%\u001a\u0004\u0008\"\u0010#\u00a8\u0006R"
    }
    d2 = {
        "Lcom/gunes/tv/UserChannelListViewerFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentChannelListBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/FragmentChannelListBinding;",
        "listId",
        "",
        "listName",
        "",
        "contentType",
        "gson",
        "Lcom/google/gson/Gson;",
        "allEntries",
        "",
        "Lcom/gunes/tv/UserChannelListChannelEntry;",
        "favoriteChannels",
        "",
        "Lcom/gunes/tv/Channel;",
        "selectedCategory",
        "categoryAdapter",
        "Lcom/gunes/tv/CategoryAdapter;",
        "gridChannelAdapter",
        "Lcom/gunes/tv/ChannelAdapter;",
        "gridItemDecoration",
        "Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;",
        "isRadioContent",
        "",
        "()Z",
        "playerViewModel",
        "Lcom/gunes/tv/PlayerViewModel;",
        "getPlayerViewModel",
        "()Lcom/gunes/tv/PlayerViewModel;",
        "playerViewModel$delegate",
        "Lkotlin/Lazy;",
        "onCreate",
        "",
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
        "onDestroyView",
        "setupTopMenu",
        "setupAdapters",
        "setupBackHandling",
        "loadListContent",
        "renderEntries",
        "showCategoryMode",
        "entries",
        "showGridMode",
        "showCategorySelectionDialog",
        "showChannelActions",
        "channel",
        "playChannel",
        "currentPlaybackQueue",
        "toggleFavoriteChannel",
        "shouldFavorite",
        "loadFavoriteChannels",
        "saveFavoriteChannels",
        "favoriteChannelIds",
        "",
        "favoritesPreferenceKey",
        "saveRecentlyWatchedChannel",
        "showError",
        "message",
        "calculateBestSpanCount",
        "",
        "context",
        "Landroid/content/Context;",
        "columnWidthDp",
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

.field private static final ARG_CONTENT_TYPE:Ljava/lang/String; = "arg_user_channel_list_content_type"

.field private static final ARG_LIST_ID:Ljava/lang/String; = "arg_user_channel_list_id"

.field private static final ARG_LIST_NAME:Ljava/lang/String; = "arg_user_channel_list_name"

.field public static final Companion:Lcom/gunes/tv/UserChannelListViewerFragment$Companion;

.field private static final MAX_RECENT_CHANNELS:I = 0x14

.field private static final STATE_SELECTED_CATEGORY:Ljava/lang/String; = "state_selected_category"


# instance fields
.field private _binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

.field private allEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/UserChannelListChannelEntry;",
            ">;"
        }
    .end annotation
.end field

.field private categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

.field private contentType:Ljava/lang/String;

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

.field private gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

.field private final gson:Lcom/google/gson/Gson;

.field private listId:J

.field private listName:Ljava/lang/String;

.field private final playerViewModel$delegate:Lkotlin/Lazy;

.field private selectedCategory:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$2CR59myv-VcjDzfONEgwF9CYp_g(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->saveRecentlyWatchedChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$AEKcHZ7UkqmTcUWrmyvC2l6Czqk(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupAdapters$lambda$1(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BvRUXXHIMEEkpFy5XmLPP7l5O_8(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->showGridMode$lambda$2(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DLdOjXxVgqiwAb3yYoe3gvVeb-I(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupAdapters$lambda$0(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$E4CgnXmG3damW_-ZYK0t0EoQ8OU(Landroid/widget/LinearLayout;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->showCategorySelectionDialog$lambda$4(Landroid/widget/LinearLayout;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EGOxj2WsoGMb4JfwLspqMZC8dfM(Lcom/gunes/tv/UserChannelListViewerFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupTopMenu$lambda$1(Lcom/gunes/tv/UserChannelListViewerFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FsATO_cRl5xbFL3fW82GITPCMRY(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->showGridMode$lambda$4(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GliGgXPv0L-u8tjAtkJdpGfeQYc(Lcom/gunes/tv/UserChannelListViewerFragment;ILjava/lang/String;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/UserChannelListViewerFragment;->showCategorySelectionDialog$lambda$3$0$0(Lcom/gunes/tv/UserChannelListViewerFragment;ILjava/lang/String;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LpOP2QiD_Wi2LV44U8xhKWs5wMM(Lcom/gunes/tv/UserChannelListViewerFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->playerViewModel_delegate$lambda$0(Lcom/gunes/tv/UserChannelListViewerFragment;)Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_4fdToFHVSzJuazvpJSV3wh3c7Q(Lcom/gunes/tv/UserChannelListViewerFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupAdapters$lambda$3(Lcom/gunes/tv/UserChannelListViewerFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dW5_PXz0ad-OUPH8YDoMx3bcjtE(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/UserChannelListViewerFragment;->showGridMode$lambda$3(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hQyaKccWZ6TVwUJoeGQ8FfbC7aI(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/UserChannelListViewerFragment;->showChannelActions$lambda$1(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hZnB4hP6ZPnbw9Y9dXxRjU4dNKY(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupAdapters$lambda$2(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iamR0g7YRt_NbOBN9w0yIyqbDbs(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->showGridMode$lambda$5(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jRw-8pRahnV9RD-Xn8LpnTULWiI(Lcom/gunes/tv/UserChannelListViewerFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupTopMenu$lambda$0(Lcom/gunes/tv/UserChannelListViewerFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sTP0VhLc9ULfjACKuiK_ZuSEBds(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->showCategoryMode$lambda$3(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/UserChannelListViewerFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/UserChannelListViewerFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/UserChannelListViewerFragment;->Companion:Lcom/gunes/tv/UserChannelListViewerFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/UserChannelListViewerFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->listName:Ljava/lang/String;

    .line 34
    const-string/jumbo v0, "tv"

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->contentType:Ljava/lang/String;

    .line 36
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gson:Lcom/google/gson/Gson;

    .line 37
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->allEntries:Ljava/util/List;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    .line 48
    new-instance v0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getListId$p(Lcom/gunes/tv/UserChannelListViewerFragment;)J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->listId:J

    return-wide v0
.end method

.method public static final synthetic access$getSelectedCategory$p(Lcom/gunes/tv/UserChannelListViewerFragment;)Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$renderEntries(Lcom/gunes/tv/UserChannelListViewerFragment;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->renderEntries()V

    return-void
.end method

.method public static final synthetic access$setAllEntries$p(Lcom/gunes/tv/UserChannelListViewerFragment;Ljava/util/List;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->allEntries:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setSelectedCategory$p(Lcom/gunes/tv/UserChannelListViewerFragment;Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    return-void
.end method

.method private final calculateBestSpanCount(Landroid/content/Context;I)I
    .locals 1

    .line 426
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 427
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

.method private final currentPlaybackQueue()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 339
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz v0, :cond_2

    if-eqz v0, :cond_1

    .line 340
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 342
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->allEntries:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 489
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 490
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 491
    check-cast v2, Lcom/gunes/tv/UserChannelListChannelEntry;

    .line 342
    invoke-virtual {v2}, Lcom/gunes/tv/UserChannelListChannelEntry;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v2

    .line 491
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 492
    :cond_3
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private final favoriteChannelIds()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 383
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 500
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 501
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 502
    check-cast v2, Lcom/gunes/tv/Channel;

    .line 383
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    .line 502
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 503
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 500
    check-cast v1, Ljava/lang/Iterable;

    .line 383
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private final favoritesPreferenceKey()Ljava/lang/String;
    .locals 1

    .line 386
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->isRadioContent()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "global_radio_favorites"

    return-object v0

    :cond_0
    const-string v0, "global_tv_favorites"

    return-object v0
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/PlayerViewModel;

    return-object v0
.end method

.method private final isRadioContent()Z
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->contentType:Ljava/lang/String;

    const-string/jumbo v1, "radio"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private final loadFavoriteChannels()V
    .locals 3

    .line 361
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 362
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->favoritesPreferenceKey()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 365
    :try_start_0
    new-instance v1, Lcom/gunes/tv/UserChannelListViewerFragment$loadFavoriteChannels$type$1;

    invoke-direct {v1}, Lcom/gunes/tv/UserChannelListViewerFragment$loadFavoriteChannels$type$1;-><init>()V

    invoke-virtual {v1}, Lcom/gunes/tv/UserChannelListViewerFragment$loadFavoriteChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 366
    iget-object v2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v2, v0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    check-cast v0, Ljava/util/Collection;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_2

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 368
    :catch_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    goto :goto_0

    .line 371
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 363
    :cond_2
    :goto_0
    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    return-void
.end method

.method private final loadListContent()V
    .locals 7

    .line 149
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/UserChannelListViewerFragment$loadListContent$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/gunes/tv/UserChannelListViewerFragment$loadListContent$1;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final playChannel(Lcom/gunes/tv/Channel;)V
    .locals 12

    .line 301
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    .line 302
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->saveRecentlyWatchedChannel(Lcom/gunes/tv/Channel;)V

    .line 304
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getStream_type()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "youtube"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 305
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/MainActivity;->fetchAndPlayYouTubeLiveStream(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 309
    :cond_3
    :goto_1
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v3, v4}, Lcom/gunes/tv/MainActivityNotificationKt;->showPlaybackNotification(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->currentPlaybackQueue()Ljava/util/List;

    move-result-object v0

    .line 483
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 484
    check-cast v5, Lcom/gunes/tv/Channel;

    .line 312
    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    move v4, v6

    :goto_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-eq v4, v6, :cond_6

    goto :goto_4

    :cond_6
    move-object v1, v2

    :goto_4
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 313
    :cond_7
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 314
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUserAgent()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_8

    const-string v5, "User-Agent"

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 315
    :cond_8
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getReferrer()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_9

    const-string v5, "Referer"

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 316
    :cond_9
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getOrigin()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a

    const-string v4, "Origin"

    invoke-virtual {v1, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    :cond_a
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getPlayerViewModel()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v5

    .line 320
    new-instance v6, Lcom/gunes/tv/ChannelGenerator;

    new-instance p1, Ljava/util/ArrayList;

    check-cast v0, Ljava/util/Collection;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    check-cast p1, Ljava/util/List;

    invoke-direct {v6, p1, v3}, Lcom/gunes/tv/ChannelGenerator;-><init>(Ljava/util/List;I)V

    .line 321
    move-object p1, v1

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b

    move-object v7, v1

    goto :goto_5

    :cond_b
    move-object v7, v2

    .line 322
    :goto_5
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->isRadioContent()Z

    move-result v8

    const/16 v10, 0x8

    const/4 v11, 0x0

    const/4 v9, 0x0

    .line 319
    invoke-static/range {v5 .. v11}, Lcom/gunes/tv/PlayerViewModel;->load$default(Lcom/gunes/tv/PlayerViewModel;Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;ILjava/lang/Object;)V

    .line 325
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const/high16 v0, 0x10a0000

    const v1, 0x10a0001

    .line 326
    invoke-virtual {p1, v0, v1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 332
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 333
    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    sget-object v1, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstance$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 334
    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 335
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private static final playerViewModel_delegate$lambda$0(Lcom/gunes/tv/UserChannelListViewerFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.gunes.tv.MainActivity"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/gunes/tv/MainActivity;

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method private final renderEntries()V
    .locals 5

    .line 159
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->allEntries:Ljava/util/List;

    .line 162
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v2, "getString(...)"

    if-eqz v1, :cond_1

    .line 163
    sget v0, Lcom/gunes/tv/R$string;->user_channel_list_empty_format:I

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->listName:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gunes/tv/UserChannelListViewerFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/gunes/tv/UserChannelListViewerFragment;->showError(Ljava/lang/String;)V

    return-void

    .line 167
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v1}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 168
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 169
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 170
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 172
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/google/android/material/button/MaterialButton;->setEnabled(Z)V

    .line 173
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    iget-object v3, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    sget v3, Lcom/gunes/tv/R$string;->ui_categories:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/UserChannelListViewerFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    if-nez v1, :cond_3

    .line 176
    invoke-direct {p0, v0}, Lcom/gunes/tv/UserChannelListViewerFragment;->showCategoryMode(Ljava/util/List;)V

    return-void

    .line 178
    :cond_3
    check-cast v0, Ljava/lang/Iterable;

    .line 453
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 454
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/UserChannelListChannelEntry;

    .line 178
    invoke-virtual {v3}, Lcom/gunes/tv/UserChannelListChannelEntry;->getCategoryName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 454
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 455
    :cond_5
    check-cast v1, Ljava/util/List;

    .line 178
    invoke-direct {p0, v1}, Lcom/gunes/tv/UserChannelListViewerFragment;->showGridMode(Ljava/util/List;)V

    return-void
.end method

.method private final saveFavoriteChannels()V
    .locals 4

    .line 376
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 377
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->favoritesPreferenceKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gson:Lcom/google/gson/Gson;

    iget-object v3, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 378
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->isRadioContent()Z

    move-result v0

    if-nez v0, :cond_1

    .line 379
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/gunes/tv/MainActivityTvHomeKt;->refreshFavoritesChannel(Lcom/gunes/tv/MainActivity;)V

    :cond_1
    return-void
.end method

.method private final saveRecentlyWatchedChannel(Lcom/gunes/tv/Channel;)V
    .locals 6

    .line 390
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->isRadioContent()Z

    move-result v0

    const-string/jumbo v1, "recently_watched_radios"

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "recently_watched"

    .line 391
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->isRadioContent()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const-string/jumbo v1, "recently_watched_channels"

    .line 392
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v2, 0x0

    .line 393
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 396
    :try_start_0
    new-instance v4, Lcom/gunes/tv/UserChannelListViewerFragment$saveRecentlyWatchedChannel$recentChannels$type$1;

    invoke-direct {v4}, Lcom/gunes/tv/UserChannelListViewerFragment$saveRecentlyWatchedChannel$recentChannels$type$1;-><init>()V

    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListViewerFragment$saveRecentlyWatchedChannel$recentChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    .line 397
    iget-object v5, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v5, v2, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_2

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_4

    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 399
    :catch_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    goto :goto_2

    .line 402
    :cond_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 405
    :cond_4
    :goto_2
    new-instance v4, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda0;

    invoke-direct {v4, p1}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 406
    invoke-interface {v2, v3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 408
    :goto_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    const/16 v3, 0x14

    if-le p1, v3, :cond_5

    .line 409
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result p1

    invoke-interface {v2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_3

    .line 412
    :cond_5
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static final saveRecentlyWatchedChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 405
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final setupAdapters()V
    .locals 11

    .line 114
    new-instance v0, Lcom/gunes/tv/CategoryAdapter;

    .line 115
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 116
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    check-cast v2, Ljava/util/Map;

    .line 114
    new-instance v3, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    new-instance v4, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    new-instance v5, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    new-instance v6, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda14;

    invoke-direct {v6, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    const/16 v9, 0xc0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/CategoryAdapter;-><init>(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    return-void
.end method

.method private static final setupAdapters$lambda$0(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    invoke-direct {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->playChannel(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupAdapters$lambda$1(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/UserChannelListViewerFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V

    .line 120
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupAdapters$lambda$2(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    invoke-direct {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->showChannelActions(Lcom/gunes/tv/Channel;)V

    .line 123
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupAdapters$lambda$3(Lcom/gunes/tv/UserChannelListViewerFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "categoryName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    .line 126
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->renderEntries()V

    .line 127
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setupBackHandling()V
    .locals 3

    .line 132
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    .line 133
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    const-string v2, "getViewLifecycleOwner(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    new-instance v2, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;

    invoke-direct {v2, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    check-cast v2, Landroidx/activity/OnBackPressedCallback;

    .line 132
    invoke-virtual {v0, v1, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    return-void
.end method

.method private final setupTopMenu()V
    .locals 4

    .line 94
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnGridBack:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 95
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 96
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v0, v2}, Lcom/google/android/material/button/MaterialButton;->setVisibility(I)V

    .line 97
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    sget v3, Lcom/gunes/tv/R$string;->ui_categories:I

    invoke-virtual {p0, v3}, Lcom/gunes/tv/UserChannelListViewerFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    new-instance v3, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    invoke-virtual {v0, v3}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnGridBack:Landroid/widget/ImageButton;

    new-instance v3, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 108
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    .line 109
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 110
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private static final setupTopMenu$lambda$0(Lcom/gunes/tv/UserChannelListViewerFragment;Landroid/view/View;)V
    .locals 0

    .line 98
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->showCategorySelectionDialog()V

    return-void
.end method

.method private static final setupTopMenu$lambda$1(Lcom/gunes/tv/UserChannelListViewerFragment;Landroid/view/View;)V
    .locals 0

    .line 100
    iget-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 101
    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    .line 102
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->renderEntries()V

    return-void

    .line 104
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method private final showCategoryMode(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/UserChannelListChannelEntry;",
            ">;)V"
        }
    .end annotation

    .line 183
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v1, "categoryRecyclerView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 185
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 186
    iput-object v2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

    .line 188
    :cond_0
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 189
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    const-string v3, "categoryAdapter"

    if-nez v1, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 191
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 192
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/UserChannelListChannelEntry;

    .line 193
    move-object v5, v1

    check-cast v5, Ljava/util/Map;

    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListChannelEntry;->getCategoryName()Ljava/lang/String;

    move-result-object v6

    .line 456
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_2

    .line 193
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/List;

    .line 459
    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    :cond_2
    check-cast v7, Ljava/util/List;

    .line 193
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListChannelEntry;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v4

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 196
    :cond_3
    check-cast v1, Ljava/util/Map;

    .line 463
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v4

    invoke-direct {p1, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p1, Ljava/util/Collection;

    .line 464
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 465
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 197
    new-instance v6, Lcom/gunes/tv/Category;

    invoke-direct {v6, v5, v4}, Lcom/gunes/tv/Category;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 465
    invoke-interface {p1, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 466
    :cond_4
    check-cast p1, Ljava/util/List;

    .line 199
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-nez v1, :cond_5

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v2, v1

    :goto_2
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannelIds()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v2, p1, v1}, Lcom/gunes/tv/CategoryAdapter;->updateCategories(Ljava/util/List;Ljava/util/Set;)V

    .line 201
    new-instance p1, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda1;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final showCategoryMode$lambda$3(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    .line 202
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_1

    .line 203
    sget v1, Lcom/gunes/tv/R$id;->channel_recycler_view:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    :cond_1
    if-eqz v1, :cond_2

    .line 204
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return-void
.end method

.method private final showCategorySelectionDialog()V
    .locals 10

    .line 241
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->allEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 243
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->allEntries:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 472
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 473
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 474
    check-cast v2, Lcom/gunes/tv/UserChannelListChannelEntry;

    .line 243
    invoke-virtual {v2}, Lcom/gunes/tv/UserChannelListChannelEntry;->getCategoryName()Ljava/lang/String;

    move-result-object v2

    .line 474
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 475
    :cond_1
    check-cast v1, Ljava/util/List;

    .line 472
    check-cast v1, Ljava/lang/Iterable;

    .line 243
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 244
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v1

    .line 245
    sget v2, Lcom/gunes/tv/R$string;->ui_show_all:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/UserChannelListViewerFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 244
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 249
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    :goto_1
    return-void

    .line 250
    :cond_2
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 251
    iget-object v3, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->listName:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 252
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v2

    const-string v3, "create(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 255
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 256
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x18

    int-to-float v5, v5

    mul-float/2addr v5, v3

    float-to-int v5, v5

    const/16 v6, 0xc

    int-to-float v6, v6

    mul-float/2addr v6, v3

    float-to-int v3, v6

    .line 257
    invoke-virtual {v4, v5, v3, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 265
    check-cast v0, Ljava/lang/Iterable;

    .line 477
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    move v5, v3

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v5, 0x1

    if-gez v5, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_3
    check-cast v6, Ljava/lang/String;

    .line 267
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 268
    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 269
    sget v9, Lcom/gunes/tv/R$drawable;->channel_card_selector:I

    invoke-virtual {v1, v9}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 270
    invoke-virtual {v8, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 271
    sget-object v9, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v9, v1}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 272
    new-instance v9, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda4;

    invoke-direct {v9, p0, v5, v6, v2}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;ILjava/lang/String;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    check-cast v8, Landroid/view/View;

    .line 266
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v5, v7

    goto :goto_2

    .line 281
    :cond_4
    move-object v0, v4

    check-cast v0, Landroid/view/View;

    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 282
    new-instance v0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, v4}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda5;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 285
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private static final showCategorySelectionDialog$lambda$3$0$0(Lcom/gunes/tv/UserChannelListViewerFragment;ILjava/lang/String;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p2, 0x0

    .line 273
    :cond_0
    iput-object p2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    .line 274
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->renderEntries()V

    .line 275
    invoke-virtual {p3}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private static final showCategorySelectionDialog$lambda$4(Landroid/widget/LinearLayout;Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 283
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final showChannelActions(Lcom/gunes/tv/Channel;)V
    .locals 12

    .line 289
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 479
    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    move v7, v2

    goto :goto_1

    .line 480
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/Channel;

    .line 289
    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    .line 290
    :goto_1
    move-object v3, p0

    check-cast v3, Landroidx/fragment/app/Fragment;

    .line 292
    iget-object v5, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->contentType:Ljava/lang/String;

    .line 290
    new-instance v8, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda6;

    invoke-direct {v8, p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)V

    const/16 v10, 0x24

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object v4, p1

    invoke-static/range {v3 .. v11}, Lcom/gunes/tv/ChannelActionMenuKt;->showLiveChannelActionMenu$default(Landroidx/fragment/app/Fragment;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Ljava/util/List;ILjava/lang/Object;)V

    return-void
.end method

.method private static final showChannelActions$lambda$1(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    .line 295
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/UserChannelListViewerFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V

    .line 296
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showError(Ljava/lang/String;)V
    .locals 2

    .line 416
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 417
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 418
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 419
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 420
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 421
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorTextView:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    return-void
.end method

.method private final showGridMode(Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/UserChannelListChannelEntry;",
            ">;)V"
        }
    .end annotation

    .line 209
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v1, "categoryRecyclerView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 210
    check-cast p1, Ljava/lang/Iterable;

    .line 467
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 468
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 469
    check-cast v2, Lcom/gunes/tv/UserChannelListChannelEntry;

    .line 210
    invoke-virtual {v2}, Lcom/gunes/tv/UserChannelListChannelEntry;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v2

    .line 469
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 470
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 212
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string/jumbo v2, "requireContext(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v2, 0x8c

    invoke-direct {p0, p1, v2}, Lcom/gunes/tv/UserChannelListViewerFragment;->calculateBestSpanCount(Landroid/content/Context;I)I

    move-result p1

    .line 213
    new-instance v2, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 215
    iget-object v2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

    if-eqz v2, :cond_1

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 216
    :cond_1
    new-instance v2, Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

    const/16 v3, 0x8

    const/4 v4, 0x1

    invoke-direct {v2, p1, v3, v4}, Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;-><init>(IIZ)V

    iput-object v2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

    .line 217
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 219
    iget-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-nez p1, :cond_2

    .line 220
    new-instance v2, Lcom/gunes/tv/ChannelAdapter;

    .line 221
    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    .line 220
    new-instance v4, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda7;

    invoke-direct {v4, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    new-instance v5, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    new-instance v6, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda9;

    invoke-direct {v6, p0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    const/16 v10, 0x70

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    goto :goto_1

    :cond_2
    if-eqz p1, :cond_3

    .line 231
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannelIds()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    .line 234
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 235
    new-instance p1, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda10;

    invoke-direct {p1, v0}, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda10;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final showGridMode$lambda$2(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    invoke-direct {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->playChannel(Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showGridMode$lambda$3(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 224
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/UserChannelListViewerFragment;->toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V

    .line 225
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showGridMode$lambda$4(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 227
    invoke-direct {p0, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->showChannelActions(Lcom/gunes/tv/Channel;)V

    .line 228
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showGridMode$lambda$5(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const/4 v0, 0x0

    .line 236
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final toggleFavoriteChannel(Lcom/gunes/tv/Channel;Z)V
    .locals 6

    .line 347
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    .line 494
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 495
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 347
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v4

    :goto_1
    if-eqz p2, :cond_2

    if-ne v2, v4, :cond_2

    .line 349
    iget-object p2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    invoke-interface {p2, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_2

    :cond_2
    if-nez p2, :cond_3

    if-eq v2, v4, :cond_3

    .line 351
    iget-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannels:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 354
    :cond_3
    :goto_2
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->saveFavoriteChannels()V

    .line 355
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->favoriteChannelIds()Ljava/util/Set;

    move-result-object p1

    .line 356
    iget-object p2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    if-eqz p2, :cond_4

    invoke-virtual {p2, p1}, Lcom/gunes/tv/ChannelAdapter;->updateFavoriteIds(Ljava/util/Set;)V

    .line 357
    :cond_4
    iget-object p2, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-nez p2, :cond_5

    const-string p2, "categoryAdapter"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p2, 0x0

    :cond_5
    invoke-virtual {p2, p1}, Lcom/gunes/tv/CategoryAdapter;->updateFavoriteIds(Ljava/util/Set;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 53
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 54
    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 55
    const-string v1, "arg_user_channel_list_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->listId:J

    .line 56
    const-string v1, "arg_user_channel_list_name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, ""

    :cond_0
    iput-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->listName:Ljava/lang/String;

    .line 57
    const-string v1, "arg_user_channel_list_content_type"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gunes/tv/UserChannelListsDatabaseKt;->normalizeLiveContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->contentType:Ljava/lang/String;

    :cond_1
    if-eqz p1, :cond_2

    .line 60
    const-string/jumbo v0, "state_selected_category"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 74
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    .line 75
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->getBinding()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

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

    .line 88
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    .line 90
    iput-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 66
    const-string/jumbo v0, "state_selected_category"

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment;->selectedCategory:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 80
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->loadFavoriteChannels()V

    .line 81
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupTopMenu()V

    .line 82
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupAdapters()V

    .line 83
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->setupBackHandling()V

    .line 84
    invoke-direct {p0}, Lcom/gunes/tv/UserChannelListViewerFragment;->loadListContent()V

    return-void
.end method
