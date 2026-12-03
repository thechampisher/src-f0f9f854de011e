.class public final Lcom/gunes/tv/ChannelListFragmentPreviewKt;
.super Ljava/lang/Object;
.source "ChannelListFragmentPreview.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelListFragmentPreview.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelListFragmentPreview.kt\ncom/gunes/tv/ChannelListFragmentPreviewKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,299:1\n295#2,2:300\n295#2,2:302\n1#3:304\n*S KotlinDebug\n*F\n+ 1 ChannelListFragmentPreview.kt\ncom/gunes/tv/ChannelListFragmentPreviewKt\n*L\n48#1:300,2\n60#1:302,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010$\n\u0002\u0008\u0007\u001a\u000e\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\u0000\u001a\u001e\u0010\u0003\u001a\u00020\u0004*\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u0001\u001a2\u0010\u0008\u001a\u001a\u0012\u0004\u0012\u00020\n\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u000b0\t*\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0001H\u0083@\u00a2\u0006\u0002\u0010\u000c\u001a2\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u000b2\u0006\u0010\u0005\u001a\u00020\u00012\u0014\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u000bH\u0002\u001a\u000c\u0010\u000f\u001a\u00020\u0004*\u00020\u0002H\u0003\u001a\u000c\u0010\u0010\u001a\u00020\u0004*\u00020\u0002H\u0000\u001a\u000c\u0010\u0011\u001a\u00020\u0004*\u00020\u0002H\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "findInitialPreviewChannel",
        "Lcom/gunes/tv/Channel;",
        "Lcom/gunes/tv/ChannelListFragment;",
        "setupLivePreview",
        "",
        "channel",
        "debounceMs",
        "",
        "resolvePreviewStream",
        "Lkotlin/Pair;",
        "",
        "",
        "(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "buildPreviewHeaders",
        "customHeaders",
        "ensurePreviewPlayerInitialized",
        "stopLivePreview",
        "releaseLivePreview",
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
.method public static synthetic $r8$lambda$_WLvOUTniPdttM-RUYl7n-lyGV8(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->setupLivePreview$lambda$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oex3rKULa0Git-nzcXiUreIIJvI(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->setupLivePreview$lambda$1(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$ensurePreviewPlayerInitialized(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->ensurePreviewPlayerInitialized(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public static final synthetic access$resolvePreviewStream(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->resolvePreviewStream(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static final buildPreviewHeaders(Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 203
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    if-eqz p1, :cond_1

    .line 204
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 207
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getUserAgent()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_3

    const-string v2, "User-Agent"

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getReferrer()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    move-object p1, v1

    :goto_2
    if-eqz p1, :cond_5

    const-string v2, "Referer"

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    :cond_5
    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getOrigin()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_3

    :cond_6
    move-object p1, v1

    :goto_3
    if-eqz p1, :cond_7

    const-string v2, "Origin"

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    :cond_7
    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getCookie()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_9

    move-object p1, p0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    move-object v1, p0

    :cond_8
    if-eqz v1, :cond_9

    const-string p0, "Cookie"

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-object v0
.end method

.method private static final ensurePreviewPlayerInitialized(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 8

    .line 216
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 218
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    new-instance v1, Landroidx/media3/exoplayer/DefaultRenderersFactory;

    invoke-direct {v1, v0}, Landroidx/media3/exoplayer/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 220
    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->setEnableDecoderFallback(Z)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v1

    const-string/jumbo v3, "setEnableDecoderFallback(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    new-instance v3, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    invoke-direct {v3}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;-><init>()V

    const/16 v4, 0xdac

    const/16 v5, 0x3e8

    const/16 v6, 0x5dc

    .line 224
    invoke-virtual {v3, v6, v4, v5, v6}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setBufferDurationsMs(IIII)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v3

    .line 230
    invoke-virtual {v3, v2}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setPrioritizeTimeOverSizeThresholds(Z)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v3

    .line 231
    invoke-virtual {v3}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->build()Landroidx/media3/exoplayer/DefaultLoadControl;

    move-result-object v3

    const-string v4, "build(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    new-instance v4, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    invoke-direct {v4, v0}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;)V

    .line 235
    invoke-virtual {v4}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->buildUponParameters()Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v5

    .line 236
    invoke-virtual {v5, v2, v2}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v5

    const/16 v6, 0x780

    const/16 v7, 0x438

    .line 237
    invoke-virtual {v5, v6, v7}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setMaxVideoSize(II)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v5

    .line 238
    invoke-virtual {v5}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->build()Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v5

    check-cast v5, Landroidx/media3/common/TrackSelectionParameters;

    .line 235
    invoke-virtual {v4, v5}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->setParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 241
    new-instance v5, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    invoke-direct {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 242
    check-cast v1, Landroidx/media3/exoplayer/RenderersFactory;

    invoke-virtual {v5, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setRenderersFactory(Landroidx/media3/exoplayer/RenderersFactory;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 243
    check-cast v3, Landroidx/media3/exoplayer/LoadControl;

    invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setLoadControl(Landroidx/media3/exoplayer/LoadControl;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 244
    check-cast v4, Landroidx/media3/exoplayer/trackselection/TrackSelector;

    invoke-virtual {v0, v4}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setTrackSelector(Landroidx/media3/exoplayer/trackselection/TrackSelector;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 245
    invoke-virtual {v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    const/4 v1, 0x0

    .line 246
    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 247
    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    const/4 v1, 0x0

    .line 248
    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setRepeatMode(I)V

    .line 249
    new-instance v1, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;

    invoke-direct {v1, p0, v0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;-><init>(Lcom/gunes/tv/ChannelListFragment;Landroidx/media3/exoplayer/ExoPlayer;)V

    check-cast v1, Landroidx/media3/common/Player$Listener;

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 241
    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelListFragment;->setPreviewPlayer$app_release(Landroidx/media3/exoplayer/ExoPlayer;)V

    .line 278
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->liveMiniPlayerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p0

    check-cast p0, Landroidx/media3/common/Player;

    invoke-virtual {v0, p0}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    return-void
.end method

.method public static final findInitialPreviewChannel(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/Channel;
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 46
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerViewModel;->getLastPlayedChannelId()Ljava/lang/String;

    move-result-object v0

    .line 47
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_4

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 48
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 300
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 48
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_3
    move-object v3, v1

    :goto_0
    check-cast v3, Lcom/gunes/tv/Channel;

    if-eqz v3, :cond_4

    return-object v3

    .line 54
    :cond_4
    :goto_1
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v2, "recently_watched"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 55
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getRECENTLY_WATCHED_KEY$app_release()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_9

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_3

    .line 57
    :cond_5
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v2

    new-instance v3, Lcom/gunes/tv/ChannelListFragmentPreviewKt$findInitialPreviewChannel$recents$1;

    invoke-direct {v3}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$findInitialPreviewChannel$recents$1;-><init>()V

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$findInitialPreviewChannel$recents$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_6

    .line 58
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    goto :goto_2

    :cond_6
    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_9

    .line 60
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 302
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 60
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    move-object v1, v3

    :cond_8
    check-cast v1, Lcom/gunes/tv/Channel;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_9

    return-object v1

    :catch_0
    move-exception v0

    .line 65
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Son izlenen kanal okunamad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ChannelPreview"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    :cond_9
    :goto_3
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/Channel;

    return-object p0
.end method

.method public static final releaseLivePreview(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 292
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 293
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 294
    :cond_1
    invoke-virtual {p0, v1}, Lcom/gunes/tv/ChannelListFragment;->setPreviewPlayer$app_release(Landroidx/media3/exoplayer/ExoPlayer;)V

    .line 295
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->liveMiniPlayerView:Landroidx/media3/ui/PlayerView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 296
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    if-eqz p0, :cond_3

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    if-eqz p0, :cond_3

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method private static final resolvePreviewStream(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;

    iget v1, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;

    invoke-direct {v0, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 172
    iget v2, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/Map;

    iget-object p1, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/Channel;

    iget-object v0, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$0:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/ChannelListFragment;

    :try_start_0
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, p1

    move-object v0, p2

    move-object p1, v1

    move-object p2, p0

    move-object p0, v2

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p0, v0

    move-object p2, v1

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 173
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 174
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    .line 178
    :try_start_1
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getMacPortalUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    const-string v2, "http://localhost/"

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v4, v2, v7, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    const-string v8, "/stalker_portal/"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v2, v8, v7, v6, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 179
    :cond_3
    iput-object p0, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$2:Ljava/lang/Object;

    iput-object p2, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->L$3:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$resolvePreviewStream$1;->label:I

    invoke-static {p1, v0}, Lcom/gunes/tv/MainActivityMacStbKt;->resolveMacStbUrl(Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_4

    return-object v1

    .line 172
    :cond_4
    :goto_1
    check-cast v0, Ljava/lang/String;

    .line 180
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_7

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    move-object v10, p2

    move-object p2, p1

    move-object p1, v0

    move-object v0, v10

    goto :goto_3

    .line 183
    :cond_6
    invoke-static {v4}, Lcom/gunes/tv/KoolResolverKt;->isMediaHubMxUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v8, 0xe

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 185
    invoke-static/range {v4 .. v9}, Lcom/gunes/tv/KoolResolverKt;->resolveKoolPlaybackUrl$default(Ljava/lang/String;Ljava/lang/String;ZZILjava/lang/Object;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 187
    invoke-virtual {v0}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getUrl()Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 188
    :try_start_2
    invoke-virtual {v0}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getHeaders()Ljava/util/Map;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v10, p2

    move-object p2, p1

    move-object p1, v10

    goto :goto_3

    :catch_1
    move-exception v0

    move-object v2, p2

    move-object p2, p1

    move-object p1, v2

    goto :goto_4

    :cond_7
    :goto_2
    move-object v0, p2

    move-object p2, p1

    move-object p1, v4

    .line 193
    :goto_3
    :try_start_3
    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->normalizeLiveStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 194
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCustomHeaders$app_release()Ljava/util/HashMap;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {p2, v2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->buildPreviewHeaders(Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 195
    new-instance v2, Lkotlin/Pair;

    invoke-direct {v2, v1, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    return-object v2

    :catch_2
    move-exception v0

    :goto_4
    move-object v2, p0

    move-object p0, v0

    goto :goto_5

    :catch_3
    move-exception v0

    move-object p2, v0

    move-object v2, p0

    move-object p0, p2

    move-object p2, p1

    move-object p1, v4

    .line 197
    :goto_5
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ak\u0131\u015f \u00e7\u00f6z\u00fcmlenirken hata: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ChannelPreview"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    new-instance p0, Lkotlin/Pair;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->getCustomHeaders$app_release()Ljava/util/HashMap;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {p2, v0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->buildPreviewHeaders(Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static final setupLivePreview(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;J)V
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCurrentPreviewChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 77
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->setCurrentPreviewChannel$app_release(Lcom/gunes/tv/Channel;)V

    .line 79
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getChannelEpgCache$app_release()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_2

    const-string v2, "Canl\u0131 Ak\u0131\u015f Devam Ediyor"

    .line 80
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewChannelEpg:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u2014 "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnPreviewFullscreen:Landroid/widget/Button;

    new-instance v3, Lcom/gunes/tv/ChannelListFragmentPreviewKt$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->liveMiniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    new-instance v3, Lcom/gunes/tv/ChannelListFragmentPreviewKt$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v2, v3}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_4

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 85
    :cond_3
    move-object v2, p0

    check-cast v2, Landroidx/fragment/app/Fragment;

    invoke-static {v2}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;

    move-result-object v2

    .line 86
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    .line 87
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->ivPreviewBackdrop:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_4
    :goto_1
    const/4 v2, 0x1

    if-eqz v0, :cond_5

    .line 91
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-ne v0, v2, :cond_5

    return-void

    .line 95
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 96
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getStream_type()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "youtube"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    .line 103
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 104
    :cond_7
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    const-string v1, "getViewLifecycleOwner(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;

    const/4 v8, 0x0

    move-object v6, p0

    move-object v7, p1

    move-wide v4, p2

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;-><init>(JLcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->setPreviewJob$app_release(Lkotlinx/coroutines/Job;)V

    return-void

    .line 97
    :cond_8
    :goto_2
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->stopLivePreview(Lcom/gunes/tv/ChannelListFragment;)V

    .line 98
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 99
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    const-string p1, "YouTube / Web"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    :goto_3
    return-void
.end method

.method public static synthetic setupLivePreview$default(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;JILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const-wide/16 p2, 0x0

    .line 73
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->setupLivePreview(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;J)V

    return-void
.end method

.method private static final setupLivePreview$lambda$0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    .line 81
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->handleChannelClick(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    return-void
.end method

.method private static final setupLivePreview$lambda$1(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    .line 82
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->handleChannelClick(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    return-void
.end method

.method public static final stopLivePreview(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 283
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 284
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V

    .line 285
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->clearMediaItems()V

    .line 286
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    if-eqz p0, :cond_3

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    if-eqz p0, :cond_3

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method
