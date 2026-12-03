.class public final Lcom/gunes/tv/MainActivityTvHomeKt;
.super Ljava/lang/Object;
.source "MainActivityTvHome.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\u001a\u000c\u0010\u0012\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\u0014\u0010\u0014\u001a\u00020\u0013*\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u0001H\u0001\u001a\u000c\u0010\u0016\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\u000c\u0010\u0017\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\u000c\u0010\u0018\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\u000c\u0010\u0019\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\"\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u001b*\u00020\u000f2\u0006\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u0001H\u0002\u001a\u0014\u0010\u001f\u001a\u00020\u0013*\u00020\u000f2\u0006\u0010 \u001a\u00020!H\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0008\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\"\u0018\u0010\r\u001a\u00020\u000e*\u00020\u000f8AX\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\""
    }
    d2 = {
        "TAG_TV_HOME",
        "",
        "PREFS_TV_HOME",
        "KEY_CHANNEL_VERSION",
        "CURRENT_CHANNEL_VERSION",
        "",
        "PREF_RECENT_TV_FILE",
        "PREF_RECENT_TV_KEY",
        "PREF_RECENT_RADIO_FILE",
        "PREF_RECENT_RADIO_KEY",
        "isRefreshingWatchNext",
        "",
        "isRefreshingPreviewChannels",
        "tvHomeScreenManager",
        "Lcom/gunes/tv/TvHomeScreenManager;",
        "Lcom/gunes/tv/MainActivity;",
        "getTvHomeScreenManager",
        "(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;",
        "refreshWatchNext",
        "",
        "removeFromWatchNext",
        "streamId",
        "refreshFavoritesChannel",
        "refreshWatchlistChannel",
        "refreshRecentLiveChannels",
        "requestPreviewChannelApprovalIfNeeded",
        "loadRecentChannels",
        "",
        "Lcom/gunes/tv/Channel;",
        "prefFile",
        "key",
        "requestChannelBrowsable",
        "channelId",
        "",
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


# static fields
.field private static final CURRENT_CHANNEL_VERSION:I = 0x9

.field private static final KEY_CHANNEL_VERSION:Ljava/lang/String; = "channel_setup_version"

.field private static final PREFS_TV_HOME:Ljava/lang/String; = "tv_home_screen"

.field private static final PREF_RECENT_RADIO_FILE:Ljava/lang/String; = "recently_watched_radios"

.field private static final PREF_RECENT_RADIO_KEY:Ljava/lang/String; = "recently_watched_radios"

.field private static final PREF_RECENT_TV_FILE:Ljava/lang/String; = "recently_watched"

.field private static final PREF_RECENT_TV_KEY:Ljava/lang/String; = "recently_watched_channels"

.field private static final TAG_TV_HOME:Ljava/lang/String; = "TvHome"

.field private static volatile isRefreshingPreviewChannels:Z

.field private static volatile isRefreshingWatchNext:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static final synthetic access$loadRecentChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt;->loadRecentChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$requestChannelBrowsable(Lcom/gunes/tv/MainActivity;J)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt;->requestChannelBrowsable(Lcom/gunes/tv/MainActivity;J)V

    return-void
.end method

.method public static final synthetic access$setRefreshingPreviewChannels$p(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lcom/gunes/tv/MainActivityTvHomeKt;->isRefreshingPreviewChannels:Z

    return-void
.end method

.method public static final synthetic access$setRefreshingWatchNext$p(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lcom/gunes/tv/MainActivityTvHomeKt;->isRefreshingWatchNext:Z

    return-void
.end method

.method public static final getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    new-instance v0, Lcom/gunes/tv/TvHomeScreenManager;

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "getApplicationContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lcom/gunes/tv/TvHomeScreenManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static final loadRecentChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 217
    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v0, 0x0

    .line 218
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 220
    :cond_0
    :try_start_0
    new-instance p2, Lcom/gunes/tv/MainActivityTvHomeKt$loadRecentChannels$type$1;

    invoke-direct {p2}, Lcom/gunes/tv/MainActivityTvHomeKt$loadRecentChannels$type$1;-><init>()V

    invoke-virtual {p2}, Lcom/gunes/tv/MainActivityTvHomeKt$loadRecentChannels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    .line 221
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_2

    check-cast p0, Ljava/lang/Iterable;

    const/16 p1, 0x1e

    invoke-static {p0, p1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    return-object p0

    :cond_2
    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 223
    :catch_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final refreshFavoritesChannel(Lcom/gunes/tv/MainActivity;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 72
    :cond_0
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

    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final refreshRecentLiveChannels(Lcom/gunes/tv/MainActivity;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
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

    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final refreshWatchNext(Lcom/gunes/tv/MainActivity;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    sget-boolean v0, Lcom/gunes/tv/MainActivityTvHomeKt;->isRefreshingWatchNext:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x1

    .line 41
    sput-boolean v0, Lcom/gunes/tv/MainActivityTvHomeKt;->isRefreshingWatchNext:Z

    .line 43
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

    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchNext$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final refreshWatchlistChannel(Lcom/gunes/tv/MainActivity;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 92
    :cond_0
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

    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchlistChannel$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshWatchlistChannel$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final removeFromWatchNext(Lcom/gunes/tv/MainActivity;Ljava/lang/String;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "streamId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 64
    :cond_0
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

    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$removeFromWatchNext$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/MainActivityTvHomeKt$removeFromWatchNext$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final requestChannelBrowsable(Lcom/gunes/tv/MainActivity;J)V
    .locals 7

    .line 229
    const-string v0, "TvHome"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x1

    .line 232
    :try_start_0
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-static {v2, p1, p2}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v3, v1

    goto :goto_2

    :catch_0
    const/4 v2, 0x0

    .line 237
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.media.tv.action.REQUEST_CHANNEL_BROWSABLE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 238
    const-string v4, "android.media.tv.extra.CHANNEL_ID"

    invoke-virtual {v3, v4, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v3

    .line 236
    invoke-virtual {p0, v3}, Lcom/gunes/tv/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 240
    :try_start_2
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v2

    move v3, v1

    goto :goto_1

    :catch_2
    move-exception v3

    move-object v6, v3

    move v3, v2

    move-object v2, v6

    .line 242
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "requestChannelBrowsable desteklenmiyor: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 246
    :goto_2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v2, v4, :cond_1

    goto :goto_3

    .line 248
    :cond_1
    :try_start_3
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 249
    const-string v4, "browsable"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 251
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 252
    invoke-static {p1, p2}, Landroidx/tvprovider/media/tv/TvContractCompat;->buildChannelUri(J)Landroid/net/Uri;

    move-result-object v1

    const/4 v4, 0x0

    .line 251
    invoke-virtual {p0, v1, v2, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception p0

    if-nez v3, :cond_2

    .line 259
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Kanal browsable zorlanamadi: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p0, Ljava/lang/Throwable;

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_3
    return-void
.end method

.method public static final requestPreviewChannelApprovalIfNeeded(Lcom/gunes/tv/MainActivity;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    sget-boolean v0, Lcom/gunes/tv/MainActivityTvHomeKt;->isRefreshingPreviewChannels:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x1

    .line 131
    sput-boolean v0, Lcom/gunes/tv/MainActivityTvHomeKt;->isRefreshingPreviewChannels:Z

    .line 133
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

    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/gunes/tv/MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
