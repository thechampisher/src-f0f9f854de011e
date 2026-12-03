.class public final Lcom/gunes/tv/ChannelListFragmentChannelsKt;
.super Ljava/lang/Object;
.source "ChannelListFragmentChannels.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelListFragmentChannels.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelListFragmentChannels.kt\ncom/gunes/tv/ChannelListFragmentChannelsKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,404:1\n1761#2,3:405\n808#2,11:408\n295#2,2:419\n360#2,7:422\n1761#2,3:429\n1761#2,3:432\n360#2,7:435\n1563#2:442\n1634#2,3:443\n360#2,7:446\n1563#2:453\n1634#2,3:454\n1208#2,2:457\n1236#2,4:459\n1869#2,2:463\n774#2:465\n865#2,2:466\n1056#2:468\n360#2,7:469\n360#2,3:476\n1761#2,3:479\n363#2,4:482\n1#3:421\n*S KotlinDebug\n*F\n+ 1 ChannelListFragmentChannels.kt\ncom/gunes/tv/ChannelListFragmentChannelsKt\n*L\n17#1:405,3\n45#1:408,11\n46#1:419,2\n88#1:422,7\n136#1:429,3\n138#1:432,3\n143#1:435,7\n254#1:442\n254#1:443,3\n306#1:446,7\n311#1:453\n311#1:454,3\n363#1:457,2\n363#1:459,4\n367#1:463,2\n382#1:465\n382#1:466,2\n382#1:468\n383#1:469,7\n391#1:476,3\n391#1:479,3\n391#1:482,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0010!\n\u0002\u0008\u0005\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\u001a\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0002\u001a\u000e\u0010\u0008\u001a\u0004\u0018\u00010\t*\u00020\u0002H\u0002\u001a\u001c\u0010\n\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\t2\u0006\u0010\u0003\u001a\u00020\u0004H\u0002\u001a\u0014\u0010\u000c\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\u000c\u0010\r\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u000e\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\u000c\u0010\u000f\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0012\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0006*\u00020\u0002H\u0000\u001a\u0018\u0010\u0011\u001a\u00020\u0012*\u00020\u00022\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0000\u001a\u000c\u0010\u0015\u001a\u00020\u0012*\u00020\u0002H\u0000\u001a\u000c\u0010\u0016\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u000c\u0010\u0017\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u000c\u0010\u0018\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u001c\u0010\u0019\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u0012H\u0000\u001a\u000c\u0010\u001b\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u001c\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\u001a\u0010\u001d\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u001e\u001a\u00020\u0014H\u0000\u001a*\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00040 2\u000c\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00062\u000c\u0010\"\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0006H\u0000\u001a\u0014\u0010#\u001a\u00020\u0001*\u00020\u00022\u0006\u0010$\u001a\u00020\u0014H\u0000\u00a8\u0006%"
    }
    d2 = {
        "handleChannelLongClick",
        "",
        "Lcom/gunes/tv/ChannelListFragment;",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "managedUserListChannelActions",
        "",
        "Lcom/gunes/tv/ChannelActionMenuExtra;",
        "currentManagedUserM3uProvider",
        "Lcom/gunes/tv/Provider$M3u8;",
        "removeChannelFromManagedUserList",
        "provider",
        "startReordering",
        "stopReordering",
        "handleChannelClick",
        "setupCategoryAdapter",
        "loadFavoriteChannels",
        "isFavoriteCategorySelected",
        "",
        "categoryName",
        "",
        "persistVisibleGridOrder",
        "saveFavoriteChannels",
        "saveHorizontalScrollPositions",
        "restoreHorizontalScrollPositions",
        "toggleFavoriteChannel",
        "isFavorite",
        "updateFavoriteChannels",
        "saveRecentlyWatchedChannel",
        "isFavoriteCategoryName",
        "favoriteCategoryTitle",
        "orderFavoriteChannelsForProvider",
        "",
        "globalFavorites",
        "providerChannels",
        "findAndFocusChannel",
        "channelId",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$-WonyeOS-N_nCG7JEgrzdCnX1wM(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->saveRecentlyWatchedChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$32ghc0A9Rhldw4L6vPeS-QATIno(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->startReordering$lambda$1(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$82F42hmjuqZ0ajtY1Cc0-_L9DKw(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$1(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FNmj_QnhxWj5eo_v03GNMmiBJTs(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$4$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$KSHEGWeXLwEuTcLcGjfWJAMmYUk(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MQifp6bUVewWZiASVVDBiif5v2w(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$4(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OYiBW6DfhiLk2x0oql9XWXe-pW8(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->managedUserListChannelActions$lambda$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Q7qZeuDhW06ZH8XEONBNcWuCXrY(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$3(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$c9e_cic8BmAnQVeybnEdTUFHIRs(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$2(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$e5_oFHh1riL5ToUjufslEZuM3gk(Lcom/gunes/tv/ChannelListFragment;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->findAndFocusChannel$lambda$3(Lcom/gunes/tv/ChannelListFragment;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$iv0EcFScmdrCDj_T4HqvxeIoLYM(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$5(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jMD9ovzS0o-p9cSvkXFO4OCXdjU(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->handleChannelLongClick$lambda$1(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kBdlxln1Z5a8WKUU0gT3XGbVnN4(Ljava/util/Set;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->saveFavoriteChannels$lambda$1(Ljava/util/Set;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$m-Y4_ve-QwoRi-SKi6WD3JAasMc(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$3$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$n4uJoa4_LQZmO6mllpt3kQ96-DY(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->restoreHorizontalScrollPositions$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$neTt9rdlDcDenQxpXCiJzD8R1nc(Lcom/gunes/tv/ChannelListFragment;ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->findAndFocusChannel$lambda$5(Lcom/gunes/tv/ChannelListFragment;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yDUw6hmvcwnDkqv5Hoc66q1U46U(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter$lambda$3$1(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method private static final currentManagedUserM3uProvider(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/Provider$M3u8;
    .locals 6

    .line 42
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    .line 43
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v2

    .line 44
    :cond_2
    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 408
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 417
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/gunes/tv/Provider$M3u8;

    if-eqz v5, :cond_3

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 418
    :cond_4
    check-cast v3, Ljava/util/List;

    .line 45
    check-cast v3, Ljava/lang/Iterable;

    .line 419
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/Provider$M3u8;

    .line 46
    invoke-virtual {v4}, Lcom/gunes/tv/Provider$M3u8;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_6
    move-object v3, v2

    :goto_2
    check-cast v3, Lcom/gunes/tv/Provider$M3u8;

    if-nez v3, :cond_7

    return-object v2

    .line 47
    :cond_7
    check-cast v0, Landroid/content/Context;

    invoke-static {v0, v3}, Lcom/gunes/tv/UserM3uListManagerKt;->isManagedUserM3uProvider(Landroid/content/Context;Lcom/gunes/tv/Provider$M3u8;)Z

    move-result p0

    if-eqz p0, :cond_8

    return-object v3

    :cond_8
    return-object v2
.end method

.method public static final findAndFocusChannel(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 380
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 381
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 382
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 465
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 466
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

    .line 382
    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2

    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2

    const-string v6, "Di\u011fer"

    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getSelectedCategory$app_release()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 466
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 467
    :cond_3
    check-cast v3, Ljava/util/List;

    .line 465
    check-cast v3, Ljava/lang/Iterable;

    .line 468
    new-instance v0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$findAndFocusChannel$$inlined$sortedBy$1;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$findAndFocusChannel$$inlined$sortedBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v3, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 470
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 471
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 383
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
    if-eq v1, v2, :cond_b

    .line 385
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 386
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/ChannelListFragment;I)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 390
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isCategoryAdapterInitialized$app_release()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 391
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v0

    .line 477
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 478
    check-cast v3, Lcom/gunes/tv/Category;

    .line 391
    invoke-virtual {v3}, Lcom/gunes/tv/Category;->getChannels()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 479
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_7

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_4

    .line 480
    :cond_7
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 391
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_5

    :cond_9
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_a
    move v1, v2

    :goto_5
    if-eq v1, v2, :cond_b

    .line 393
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 394
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v1, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/ChannelListFragment;ILjava/lang/String;)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_b
    :goto_6
    return-void
.end method

.method private static final findAndFocusChannel$lambda$3(Lcom/gunes/tv/ChannelListFragment;I)V
    .locals 0

    .line 387
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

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

.method private static final findAndFocusChannel$lambda$5(Lcom/gunes/tv/ChannelListFragment;ILjava/lang/String;)V
    .locals 0

    .line 395
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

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

    .line 397
    invoke-virtual {p0, p2}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->focusChannel(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 398
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    :cond_1
    return-void
.end method

.method public static final handleChannelClick(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isReordering$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->stopReordering(Lcom/gunes/tv/ChannelListFragment;)V

    return-void

    .line 119
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isEditMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->startReordering(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    return-void

    .line 121
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    .line 122
    :cond_3
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->saveRecentlyWatchedChannel(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    .line 124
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

    .line 125
    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getYoutube_channel_id()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/gunes/tv/MainActivity;->fetchAndPlayYouTubeLiveStream(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 127
    :cond_5
    :goto_1
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v3, v4}, Lcom/gunes/tv/MainActivityNotificationKt;->showPlaybackNotification(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 130
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v0

    goto/16 :goto_6

    .line 135
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/gunes/tv/Category;

    .line 136
    invoke-virtual {v3}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/gunes/tv/R$string;->category_favorite_channels:I

    invoke-virtual {p0, v5}, Lcom/gunes/tv/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v3}, Lcom/gunes/tv/Category;->getChannels()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 429
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_8

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_2

    .line 430
    :cond_8
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 136
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_3

    :cond_a
    move-object v1, v2

    .line 135
    :goto_3
    check-cast v1, Lcom/gunes/tv/Category;

    if-nez v1, :cond_f

    .line 137
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/gunes/tv/Category;

    .line 138
    invoke-virtual {v3}, Lcom/gunes/tv/Category;->getChannels()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 432
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_c

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_4

    .line 433
    :cond_c
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 138
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_5

    :cond_e
    move-object v1, v2

    .line 137
    :goto_5
    check-cast v1, Lcom/gunes/tv/Category;

    :cond_f
    if-eqz v1, :cond_10

    .line 140
    invoke-virtual {v1}, Lcom/gunes/tv/Category;->getChannels()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_11

    :cond_10
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v0

    .line 436
    :cond_11
    :goto_6
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 437
    check-cast v5, Lcom/gunes/tv/Channel;

    .line 143
    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    goto :goto_8

    :cond_12
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_13
    move v4, v6

    :goto_8
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-eq v1, v6, :cond_14

    goto :goto_9

    :cond_14
    move-object p1, v2

    :goto_9
    if-eqz p1, :cond_15

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_a

    :cond_15
    move p1, v3

    .line 144
    :goto_a
    new-instance v1, Lcom/gunes/tv/ChannelGenerator;

    new-instance v4, Ljava/util/ArrayList;

    check-cast v0, Ljava/util/Collection;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    check-cast v4, Ljava/util/List;

    invoke-direct {v1, v4, p1}, Lcom/gunes/tv/ChannelGenerator;-><init>(Ljava/util/List;I)V

    .line 145
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCustomHeaders$app_release()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v1, v0, v3, v4}, Lcom/gunes/tv/PlayerViewModel;->load(Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;)V

    .line 147
    sget-object p1, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    const/4 v0, 0x1

    invoke-static {p1, v2, v0, v2}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstance$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object p1

    .line 149
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const/high16 v1, 0x10a0000

    const v3, 0x10a0001

    .line 150
    invoke-virtual {v0, v1, v3, v1, v3}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 154
    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 155
    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 156
    invoke-virtual {p0, v2}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 157
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method public static final handleChannelLongClick(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V
    .locals 10

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isEditMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 17
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 405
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

    .line 406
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

    .line 17
    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    .line 18
    :goto_1
    move-object v3, p0

    check-cast v3, Landroidx/fragment/app/Fragment;

    .line 21
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v6

    .line 18
    new-instance v8, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    .line 26
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->managedUserListChannelActions(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v9

    .line 18
    const-string/jumbo v5, "tv"

    move-object v4, p1

    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/ChannelActionMenuKt;->showLiveChannelActionMenu(Landroidx/fragment/app/Fragment;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Ljava/util/List;)V

    return-void
.end method

.method private static final handleChannelLongClick$lambda$1(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    .line 24
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->toggleFavoriteChannel(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)V

    .line 25
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final isFavoriteCategoryName(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "favoriteCategoryTitle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 349
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 351
    :cond_0
    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 352
    const-string p1, "Favori Kanallar"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 353
    const-string p1, "Favoriler"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 354
    const-string p1, "Favorite Channels"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v1
.end method

.method public static final isFavoriteCategorySelected(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    sget v0, Lcom/gunes/tv/R$string;->category_favorite_channels:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "getString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->isFavoriteCategoryName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic isFavoriteCategorySelected$default(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 224
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getSelectedCategory$app_release()Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->isFavoriteCategorySelected(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final loadFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 210
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 211
    const-string v1, "global_tv_favorites"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 212
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 215
    :try_start_0
    new-instance v2, Lcom/gunes/tv/ChannelListFragmentChannelsKt$loadFavoriteChannels$type$1;

    invoke-direct {v2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$loadFavoriteChannels$type$1;-><init>()V

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$loadFavoriteChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    .line 216
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 217
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 220
    :catch_0
    :cond_0
    invoke-virtual {p0, v1}, Lcom/gunes/tv/ChannelListFragment;->setFavoriteChannels$app_release(Ljava/util/List;)V

    .line 221
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static final managedUserListChannelActions(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lcom/gunes/tv/Channel;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelActionMenuExtra;",
            ">;"
        }
    .end annotation

    .line 33
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->currentManagedUserM3uProvider(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/Provider$M3u8;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 35
    :cond_0
    new-instance v1, Lcom/gunes/tv/ChannelActionMenuExtra;

    sget v2, Lcom/gunes/tv/R$string;->channel_action_remove_from_user_list:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    new-instance v3, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0, v0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)V

    .line 35
    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/ChannelActionMenuExtra;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    .line 34
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static final managedUserListChannelActions$lambda$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    .line 36
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->removeChannelFromManagedUserList(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)V

    .line 37
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final orderFavoriteChannelsForProvider(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    const-string v0, "globalFavorites"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerChannels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 361
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 363
    :cond_0
    check-cast p1, Ljava/lang/Iterable;

    const/16 v0, 0xa

    .line 457
    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v0

    const/16 v1, 0x10

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 458
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v1, Ljava/util/Map;

    .line 459
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 460
    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/Channel;

    .line 363
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    .line 460
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 364
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 365
    new-instance v0, Ljava/util/HashSet;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 367
    check-cast p0, Ljava/lang/Iterable;

    .line 463
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/Channel;

    .line 368
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/Channel;

    if-nez v2, :cond_3

    goto :goto_1

    .line 369
    :cond_3
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 370
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 374
    :cond_4
    check-cast p1, Ljava/util/List;

    return-object p1

    .line 361
    :cond_5
    :goto_2
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static final persistVisibleGridOrder(Lcom/gunes/tv/ChannelListFragment;)Z
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getSelectedCategory$app_release()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 231
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->saveCurrentSortOrder(Lcom/gunes/tv/ChannelListFragment;)V

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 233
    invoke-static {p0, v0, v2, v0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->isFavoriteCategorySelected$default(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 235
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 236
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 237
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->saveFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)V

    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method private static final removeChannelFromManagedUserList(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;)V
    .locals 9

    .line 54
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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

    .line 56
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;

    const/4 v7, 0x0

    move-object v6, p0

    move-object v5, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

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

.method public static final restoreHorizontalScrollPositions(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 283
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private static final restoreHorizontalScrollPositions$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 6

    .line 285
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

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

    goto/16 :goto_3

    .line 287
    :cond_1
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    .line 288
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    const/4 v3, -0x1

    if-eq v1, v3, :cond_5

    if-ne v0, v3, :cond_2

    goto :goto_3

    :cond_2
    if-gt v1, v0, :cond_5

    :goto_1
    if-ltz v1, :cond_4

    .line 291
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 292
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryScrollStates$app_release()Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Category;

    invoke-virtual {v4}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Parcelable;

    if-eqz v3, :cond_4

    .line 294
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v4

    iget-object v4, v4, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v4

    instance-of v5, v4, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    if-eqz v5, :cond_3

    check-cast v4, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    goto :goto_2

    :cond_3
    move-object v4, v2

    :goto_2
    if-eqz v4, :cond_4

    .line 296
    invoke-virtual {v4}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object v4

    if-eqz v4, :cond_4

    iget-object v4, v4, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4, v3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    :cond_4
    if-eq v1, v0, :cond_5

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    return-void
.end method

.method public static final saveFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 242
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 245
    const-string v1, "global_tv_favorites"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 248
    :try_start_0
    new-instance v5, Lcom/gunes/tv/ChannelListFragmentChannelsKt$saveFavoriteChannels$globalList$type$1;

    invoke-direct {v5}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$saveFavoriteChannels$globalList$type$1;-><init>()V

    invoke-virtual {v5}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$saveFavoriteChannels$globalList$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v5

    .line 249
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v6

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

    .line 250
    :catch_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    goto :goto_0

    .line 251
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 254
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .line 442
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 443
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 444
    check-cast v7, Lcom/gunes/tv/Channel;

    .line 254
    invoke-virtual {v7}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    .line 444
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 445
    :cond_3
    check-cast v6, Ljava/util/List;

    .line 442
    check-cast v6, Ljava/lang/Iterable;

    .line 254
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v5

    .line 255
    new-instance v6, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda1;

    invoke-direct {v6, v5}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 256
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v4, v2, v5}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 258
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 259
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_4

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/MainActivity;

    :cond_4
    if-eqz v3, :cond_5

    invoke-static {v3}, Lcom/gunes/tv/MainActivityTvHomeKt;->refreshFavoritesChannel(Lcom/gunes/tv/MainActivity;)V

    :cond_5
    return-void
.end method

.method private static final saveFavoriteChannels$lambda$1(Ljava/util/Set;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 255
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final saveHorizontalScrollPositions(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 263
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 264
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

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

    .line 266
    :cond_2
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    .line 267
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    const/4 v3, -0x1

    if-eq v1, v3, :cond_7

    if-ne v0, v3, :cond_3

    goto :goto_4

    :cond_3
    if-gt v1, v0, :cond_7

    .line 270
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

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
    if-eqz v3, :cond_6

    .line 273
    iget-object v3, v3, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->itemView:Landroid/view/View;

    sget v4, Lcom/gunes/tv/R$id;->channel_recycler_view:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_5

    .line 274
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v3

    goto :goto_3

    :cond_5
    move-object v3, v2

    :goto_3
    if-ltz v1, :cond_6

    .line 275
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    if-ge v1, v4, :cond_6

    .line 276
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryScrollStates$app_release()Ljava/util/HashMap;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/CategoryAdapter;->getCategories$app_release()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/Category;

    invoke-virtual {v5}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    if-eq v1, v0, :cond_7

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_7
    :goto_4
    return-void
.end method

.method public static final saveRecentlyWatchedChannel(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 334
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "Di\u011fer"

    .line 335
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPrefsManager$app_release()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    :cond_1
    const-string v3, "live_channel"

    invoke-virtual {v1, v0, v2, v3}, Lcom/gunes/tv/CategoryPreferenceManager;->isHidden(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 336
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "recently_watched"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 337
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getRECENTLY_WATCHED_KEY$app_release()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 340
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v3

    new-instance v4, Lcom/gunes/tv/ChannelListFragmentChannelsKt$saveRecentlyWatchedChannel$currentChannels$1;

    invoke-direct {v4}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$saveRecentlyWatchedChannel$currentChannels$1;-><init>()V

    invoke-virtual {v4}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$saveRecentlyWatchedChannel$currentChannels$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_4

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 341
    :catch_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    goto :goto_0

    .line 342
    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 340
    :cond_4
    :goto_0
    invoke-static {v1}, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 343
    new-instance v3, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda10;

    invoke-direct {v3, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 344
    invoke-interface {v1, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 345
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getRECENTLY_WATCHED_KEY$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v2

    check-cast v1, Ljava/lang/Iterable;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getMAX_RECENT_CHANNELS$app_release()I

    move-result p0

    invoke-static {v1, p0}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static final saveRecentlyWatchedChannel$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 343
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final setupCategoryAdapter(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 10

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    new-instance v1, Lcom/gunes/tv/CategoryAdapter;

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    check-cast v2, Ljava/util/List;

    .line 165
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryScrollStates$app_release()Ljava/util/HashMap;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/Map;

    .line 163
    new-instance v4, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    new-instance v5, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda12;

    invoke-direct {v5, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    new-instance v6, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda13;

    invoke-direct {v6, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    new-instance v7, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda14;

    invoke-direct {v7, p0, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;)V

    new-instance v8, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda15;

    invoke-direct {v8, p0, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;)V

    new-instance v9, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda16;

    invoke-direct {v9, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/CategoryAdapter;-><init>(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p0, v1}, Lcom/gunes/tv/ChannelListFragment;->setCategoryAdapter$app_release(Lcom/gunes/tv/CategoryAdapter;)V

    return-void
.end method

.method private static final setupCategoryAdapter$lambda$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->handleChannelClick(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$1(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->toggleFavoriteChannel(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$2(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->handleChannelLongClick(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$3(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    const-string v0, "catName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    new-instance v0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    .line 176
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 177
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPrefsManager$app_release()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p0

    const-string v2, "live_channel"

    invoke-virtual {p0, p2, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->isHidden(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 178
    move-object p0, p1

    check-cast p0, Landroidx/fragment/app/Fragment;

    new-instance v1, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1, p2, v0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    invoke-static {p0, v1}, Lcom/gunes/tv/HiddenCategoryPinManagerKt;->requireHiddenCategoryPinAccess(Landroidx/fragment/app/Fragment;Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    .line 183
    :cond_0
    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 185
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$3$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    .line 171
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->setSelectedCategory$app_release(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 173
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->filterChannels(Lcom/gunes/tv/ChannelListFragment;)V

    .line 174
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$3$1(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    .line 179
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->setAuthorizedHiddenCategoryName$app_release(Ljava/lang/String;)V

    .line 180
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 181
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$4(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "categoryName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    check-cast p0, Landroidx/fragment/app/Fragment;

    new-instance v0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/gunes/tv/HiddenCategoryPinManagerKt;->requireHiddenCategoryPinAccess(Landroidx/fragment/app/Fragment;Lkotlin/jvm/functions/Function0;)V

    .line 202
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$4$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Lkotlin/Unit;
    .locals 5

    .line 188
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 189
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPrefsManager$app_release()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object v1

    const-string v2, "live_channel"

    invoke-virtual {v1, p1, v0, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->toggleHidden(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 191
    sget v1, Lcom/gunes/tv/R$string;->toast_category_hidden_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/gunes/tv/ChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 193
    :cond_1
    sget v1, Lcom/gunes/tv/R$string;->toast_category_shown_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/gunes/tv/ChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 190
    :goto_0
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 195
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    invoke-static {v3, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 196
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object v1

    .line 197
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPrefsManager$app_release()Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p0

    invoke-virtual {p0, v0, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->getHiddenCategories(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    const/4 v0, 0x1

    .line 196
    invoke-virtual {v1, p0, p1, v0}, Lcom/gunes/tv/CategoryAdapter;->updateHiddenCategories(Ljava/util/Set;Ljava/lang/String;Z)V

    .line 201
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final setupCategoryAdapter$lambda$5(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 2

    const-string v0, "ch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v0, 0x15e

    .line 203
    invoke-static {p0, p1, v0, v1}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->setupLivePreview(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;J)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final startReordering(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isReordering$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 88
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v0

    .line 423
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

    .line 424
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 88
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
    invoke-virtual {p0, v2}, Lcom/gunes/tv/ChannelListFragment;->setReorderPosition$app_release(I)V

    .line 89
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getReorderPosition$app_release()I

    move-result p1

    if-eq p1, v4, :cond_3

    const/4 p1, 0x1

    .line 90
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->setReordering$app_release(Z)V

    .line 91
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getReorderPosition$app_release()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/ChannelAdapter;->setDragPosition(I)V

    .line 92
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getReorderPosition$app_release()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(I)V

    .line 94
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 98
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isEditMode$app_release()Z

    move-result p1

    if-nez p1, :cond_3

    .line 99
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->toast_reorder_use_direction_keys:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_2
    return-void
.end method

.method private static final startReordering$lambda$1(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getReorderPosition$app_release()I

    move-result p0

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method public static final stopReordering(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isReordering$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 106
    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelListFragment;->setReordering$app_release(Z)V

    .line 107
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/gunes/tv/ChannelAdapter;->getDragPosition()I

    move-result v1

    .line 108
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Lcom/gunes/tv/ChannelAdapter;->setDragPosition(I)V

    if-eq v1, v3, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(I)V

    .line 110
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->persistVisibleGridOrder(Lcom/gunes/tv/ChannelListFragment;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 112
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_favorite_sort_updated:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {v1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method

.method public static final toggleFavoriteChannel(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Z)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 304
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 305
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->saveHorizontalScrollPositions(Lcom/gunes/tv/ChannelListFragment;)V

    .line 306
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object v2

    .line 447
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 448
    check-cast v5, Lcom/gunes/tv/Channel;

    .line 306
    invoke-virtual {v5}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    move v4, v6

    :goto_2
    if-eqz p2, :cond_4

    if-ne v4, v6, :cond_4

    .line 307
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_3

    :cond_4
    if-nez p2, :cond_5

    if-eq v4, v6, :cond_5

    .line 308
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 309
    :cond_5
    :goto_3
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->saveFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)V

    .line 311
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 453
    new-instance p2, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {p2, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 454
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 455
    check-cast v2, Lcom/gunes/tv/Channel;

    .line 311
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    .line 455
    invoke-interface {p2, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 456
    :cond_6
    check-cast p2, Ljava/util/List;

    .line 453
    check-cast p2, Ljava/lang/Iterable;

    .line 311
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 313
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object p2

    if-eqz p2, :cond_a

    .line 314
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object p2

    if-eqz p2, :cond_9

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_8

    :cond_7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_8
    invoke-virtual {p2, v2, p1}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    :cond_9
    const/4 p1, 0x1

    .line 315
    invoke-static {p0, v1, p1, v1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->isFavoriteCategorySelected$default(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 316
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->filterChannels(Lcom/gunes/tv/ChannelListFragment;)V

    goto :goto_5

    .line 318
    :cond_a
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result p2

    if-nez p2, :cond_b

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isCategoryAdapterInitialized$app_release()Z

    move-result p2

    if-eqz p2, :cond_b

    .line 319
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/gunes/tv/CategoryAdapter;->updateFavoriteIds(Ljava/util/Set;)V

    .line 321
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getFavoriteChannels$app_release()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gunes/tv/CategoryAdapter;->updateFavoritesCategory(Ljava/util/List;)V

    :cond_b
    :goto_5
    if-eqz v0, :cond_c

    .line 324
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 325
    :cond_c
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result p1

    if-nez p1, :cond_d

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->restoreHorizontalScrollPositions(Lcom/gunes/tv/ChannelListFragment;)V

    :cond_d
    return-void
.end method

.method public static final updateFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 329
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->loadFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)Ljava/util/List;

    move-result-object v0

    .line 330
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->orderFavoriteChannelsForProvider(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelListFragment;->setFavoriteChannels$app_release(Ljava/util/List;)V

    return-void
.end method
