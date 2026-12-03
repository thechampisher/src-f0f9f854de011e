.class public final Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;
.super Ljava/lang/Object;
.source "PlayerFragmentPlaybackState.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentPlaybackState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentPlaybackState.kt\ncom/gunes/tv/PlayerFragmentPlaybackStateKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,278:1\n1#2:279\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\u001a\u000c\u0010\u0002\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u000c\u0010\u0005\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u000c\u0010\u0006\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0014\u0010\u0007\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0002\u001a\u000c\u0010\n\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u000e\u0010\u000b\u001a\u0004\u0018\u00010\u000c*\u00020\u0004H\u0002\u001a\u000c\u0010\r\u001a\u00020\u000e*\u00020\u0004H\u0002\u001a\u0014\u0010\u000f\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u0001H\u0000\u001a\u000c\u0010\u0011\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0014\u0010\u0012\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\u0013\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u0014\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0015\u001a\u00020\tH\u0000\u001a\u000c\u0010\u0016\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0016\u0010\u0017\u001a\u00020\u0003*\u00020\u00042\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u0019H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "TAG_VOD_PLAYBACK_STATE",
        "",
        "startPlaybackSaver",
        "",
        "Lcom/gunes/tv/PlayerFragment;",
        "stopPlaybackSaver",
        "saveCurrentPlaybackState",
        "saveWebPlaybackState",
        "appContext",
        "Landroid/content/Context;",
        "flushPlaybackStateAndRefreshWatchNext",
        "captureCurrentPlaybackState",
        "Lcom/gunes/tv/PlaybackState;",
        "playbackPersistenceScope",
        "Landroidx/lifecycle/LifecycleCoroutineScope;",
        "showErrorToast",
        "message",
        "releasePlayers",
        "determineMimeType",
        "url",
        "setupCast",
        "ctx",
        "setupCastPlayer",
        "syncRemoteTrackSelectionParameters",
        "parameters",
        "Landroidx/media3/common/TrackSelectionParameters;",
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
.field private static final TAG_VOD_PLAYBACK_STATE:Ljava/lang/String; = "VodPlaybackState"


# direct methods
.method public static synthetic $r8$lambda$7L2hw7CNQo3A-Oukz-Krqr22AeY(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast$lambda$0(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NPP--ejH-AeER5BRjkL8QCJe7kc(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->startPlaybackSaver$lambda$0(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method private static final captureCurrentPlaybackState(Lcom/gunes/tv/PlayerFragment;)Lcom/gunes/tv/PlaybackState;
    .locals 15

    .line 101
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodStreamId$app_release()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "VodPlaybackState"

    if-nez v0, :cond_0

    .line 102
    const-string/jumbo p0, "skip capture: vodStreamId null"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 105
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 110
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v5

    .line 111
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v3

    .line 112
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getContentDuration()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v0, v3, v9

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    if-lez v0, :cond_2

    cmp-long v0, v3, v11

    if-eqz v0, :cond_2

    move-wide v11, v7

    move-wide v7, v3

    goto :goto_0

    :cond_2
    cmp-long v0, v7, v9

    if-lez v0, :cond_3

    cmp-long v0, v7, v11

    if-eqz v0, :cond_3

    move-wide v11, v7

    goto :goto_0

    :cond_3
    move-wide v11, v7

    move-wide v7, v9

    :goto_0
    cmp-long v0, v5, v9

    .line 119
    const-string v13, " contentDuration="

    const-string v14, " rawDuration="

    if-gtz v0, :cond_4

    .line 122
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "skip capture: currentPosition="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 120
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_4
    cmp-long v0, v7, v9

    if-gtz v0, :cond_5

    .line 129
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodStreamId$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p0

    invoke-interface {p0}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result p0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "skip capture: unresolved duration streamId="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " pos="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " playbackState="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 127
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 134
    :cond_5
    new-instance v3, Lcom/gunes/tv/PlaybackState;

    .line 135
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodStreamId$app_release()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 138
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodEpisodeNumber$app_release()Ljava/lang/Integer;

    move-result-object v9

    .line 139
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodEpisodeTitle$app_release()Ljava/lang/String;

    move-result-object v10

    const/16 v13, 0x20

    const/4 v14, 0x0

    const-wide/16 v11, 0x0

    .line 134
    invoke-direct/range {v3 .. v14}, Lcom/gunes/tv/PlaybackState;-><init>(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 106
    :cond_6
    :goto_1
    const-string/jumbo p0, "skip capture: player not initialized or context null"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public static final determineMimeType(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p0, "url"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    const-string p0, ".m3u8"

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    const-string v1, "application/x-mpegURL"

    if-eqz p0, :cond_0

    return-object v1

    .line 162
    :cond_0
    const-string p0, ".mp4"

    invoke-static {p1, p0, v0}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string/jumbo p0, "video/mp4"

    return-object p0

    .line 163
    :cond_1
    const-string p0, ".mp3"

    invoke-static {p1, p0, v0}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "audio/mpeg"

    return-object p0

    :cond_2
    return-object v1
.end method

.method public static final flushPlaybackStateAndRefreshWatchNext(Lcom/gunes/tv/PlayerFragment;)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackOrigin$app_release()Ljava/lang/String;

    move-result-object v1

    const-string v2, "origin_vod"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodStreamId$app_release()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_1

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    .line 82
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackOrigin$app_release()Ljava/lang/String;

    move-result-object v2

    const-string v3, "origin_web"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getWebItemId$app_release()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    if-nez v1, :cond_4

    .line 84
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getWebItemId$app_release()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 85
    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->saveWebPlaybackState(Lcom/gunes/tv/PlayerFragment;Landroid/content/Context;)V

    :cond_4
    if-eqz v1, :cond_6

    .line 88
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->captureCurrentPlaybackState(Lcom/gunes/tv/PlayerFragment;)Lcom/gunes/tv/PlaybackState;

    move-result-object p0

    if-nez p0, :cond_5

    goto :goto_1

    .line 89
    :cond_5
    sget-object v1, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesTvApp$Companion;->getProcessScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;

    const/4 v4, 0x0

    invoke-direct {v1, v0, p0, v4}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;-><init>(Landroid/content/Context;Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    :goto_1
    return-void
.end method

.method private static final playbackPersistenceScope(Lcom/gunes/tv/PlayerFragment;)Landroidx/lifecycle/LifecycleCoroutineScope;
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getMainActivity$app_release()Lcom/gunes/tv/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    check-cast p0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p0

    return-object p0
.end method

.method public static final releasePlayers(Lcom/gunes/tv/PlayerFragment;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->stopLiveStreamProxyServer(Lcom/gunes/tv/PlayerFragment;)V

    .line 154
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 155
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isAnimationPlayerInitialized$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 156
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastPlayer$app_release()Landroidx/media3/cast/CastPlayer;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/media3/cast/CastPlayer;->release()V

    :cond_2
    return-void
.end method

.method public static final saveCurrentPlaybackState(Lcom/gunes/tv/PlayerFragment;)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 39
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackOrigin$app_release()Ljava/lang/String;

    move-result-object v1

    const-string v2, "origin_vod"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodStreamId$app_release()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_1

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    .line 40
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackOrigin$app_release()Ljava/lang/String;

    move-result-object v2

    const-string v3, "origin_web"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getWebItemId$app_release()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    if-nez v1, :cond_4

    .line 42
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getWebItemId$app_release()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 43
    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->saveWebPlaybackState(Lcom/gunes/tv/PlayerFragment;Landroid/content/Context;)V

    :cond_4
    if-eqz v1, :cond_6

    .line 46
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->captureCurrentPlaybackState(Lcom/gunes/tv/PlayerFragment;)Lcom/gunes/tv/PlaybackState;

    move-result-object p0

    if-nez p0, :cond_5

    goto :goto_1

    .line 47
    :cond_5
    sget-object v1, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesTvApp$Companion;->getProcessScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$saveCurrentPlaybackState$1;

    const/4 v4, 0x0

    invoke-direct {v1, v0, p0, v4}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$saveCurrentPlaybackState$1;-><init>(Landroid/content/Context;Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    :goto_1
    return-void
.end method

.method private static final saveWebPlaybackState(Lcom/gunes/tv/PlayerFragment;Landroid/content/Context;)V
    .locals 12

    .line 58
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getWebItemId$app_release()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 59
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 61
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v2

    .line 62
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v4

    .line 63
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p0

    invoke-interface {p0}, Landroidx/media3/exoplayer/ExoPlayer;->getContentDuration()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long p0, v4, v8

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    if-lez p0, :cond_2

    cmp-long p0, v4, v10

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    cmp-long p0, v6, v8

    if-lez p0, :cond_3

    cmp-long p0, v6, v10

    if-eqz p0, :cond_3

    move-wide v4, v6

    goto :goto_0

    :cond_3
    move-wide v4, v8

    :goto_0
    cmp-long p0, v2, v8

    if-gtz p0, :cond_4

    cmp-long p0, v4, v8

    if-gtz p0, :cond_4

    :goto_1
    return-void

    .line 72
    :cond_4
    sget-object p0, Lcom/gunes/tv/WebWatchHistoryManager;->Companion:Lcom/gunes/tv/WebWatchHistoryManager$Companion;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/WebWatchHistoryManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/WebWatchHistoryManager;

    move-result-object v0

    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/WebWatchHistoryManager;->updateProgress(Ljava/lang/String;JJ)V

    return-void
.end method

.method public static final setupCast(Lcom/gunes/tv/PlayerFragment;Landroid/content/Context;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x8

    .line 172
    :try_start_0
    invoke-static {p1}, Lcom/google/android/gms/cast/framework/CastContext;->getSharedInstance(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastContext;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setCastContext$app_release(Lcom/google/android/gms/cast/framework/CastContext;)V

    .line 173
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastContext$app_release()Lcom/google/android/gms/cast/framework/CastContext;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 174
    invoke-static {p1}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 175
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastButtonPlayer$app_release()Landroidx/mediarouter/app/MediaRouteButton;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/google/android/gms/cast/framework/CastButtonFactory;->setUpMediaRouteButton(Landroid/content/Context;Landroidx/mediarouter/app/MediaRouteButton;)V

    goto :goto_0

    .line 177
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastButtonContainer$app_release()Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 179
    :goto_0
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->setupCastPlayer(Lcom/gunes/tv/PlayerFragment;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 182
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Cast context al\u00c4\u00b1namad\u00c4\u00b1"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastButtonContainer$app_release()Landroid/widget/FrameLayout;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method public static final setupCastPlayer(Lcom/gunes/tv/PlayerFragment;)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastContext$app_release()Lcom/google/android/gms/cast/framework/CastContext;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 191
    :cond_0
    :try_start_0
    new-instance v1, Landroidx/media3/cast/RemoteCastPlayer$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/media3/cast/RemoteCastPlayer$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->build()Landroidx/media3/cast/RemoteCastPlayer;

    move-result-object v1

    const-string v2, "build(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 192
    new-instance v2, Landroidx/media3/cast/CastPlayer$Builder;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/media3/cast/CastPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 193
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Player;

    invoke-virtual {v2, v3}, Landroidx/media3/cast/CastPlayer$Builder;->setLocalPlayer(Landroidx/media3/common/Player;)Landroidx/media3/cast/CastPlayer$Builder;

    move-result-object v2

    .line 194
    invoke-virtual {v2, v1}, Landroidx/media3/cast/CastPlayer$Builder;->setRemotePlayer(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/cast/CastPlayer$Builder;

    move-result-object v1

    .line 195
    invoke-virtual {v1}, Landroidx/media3/cast/CastPlayer$Builder;->build()Landroidx/media3/cast/CastPlayer;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 198
    :catch_0
    :try_start_1
    new-instance v1, Landroidx/media3/cast/CastPlayer;

    invoke-direct {v1, v0}, Landroidx/media3/cast/CastPlayer;-><init>(Lcom/google/android/gms/cast/framework/CastContext;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 200
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CastPlayer olu\u00c5\u0178turulamad\u00c4\u00b1"

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    .line 190
    :goto_0
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setCastPlayer$app_release(Landroidx/media3/cast/CastPlayer;)V

    .line 205
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastPlayer$app_release()Landroidx/media3/cast/CastPlayer;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 207
    :cond_1
    new-instance v2, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;

    invoke-direct {v2, p0, v1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;-><init>(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/cast/CastPlayer;)V

    .line 256
    move-object v1, v2

    check-cast v1, Lcom/google/android/gms/cast/framework/SessionManagerListener;

    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setCastSessionListener$app_release(Lcom/google/android/gms/cast/framework/SessionManagerListener;)V

    .line 257
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object p0

    const-class v3, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, v1, v3}, Lcom/google/android/gms/cast/framework/SessionManager;->addSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;Ljava/lang/Class;)V

    .line 259
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/CastSession;->isConnected()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_3

    .line 261
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 262
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastSession;->getSessionId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, ""

    .line 260
    :cond_2
    invoke-virtual {v2, p0, v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionStarted(Lcom/google/android/gms/cast/framework/CastSession;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static final showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private static final showErrorToast$lambda$0(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V
    .locals 1

    .line 149
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static final startPlaybackSaver(Lcom/gunes/tv/PlayerFragment;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    new-instance v0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setPlaybackUpdateRunnable$app_release(Ljava/lang/Runnable;)V

    .line 29
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateRunnable$app_release()Ljava/lang/Runnable;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final startPlaybackSaver$lambda$0(Lcom/gunes/tv/PlayerFragment;)V
    .locals 3

    .line 26
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->saveCurrentPlaybackState(Lcom/gunes/tv/PlayerFragment;)V

    .line 27
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateRunnable$app_release()Ljava/lang/Runnable;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static final stopPlaybackSaver(Lcom/gunes/tv/PlayerFragment;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateRunnable$app_release()Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackUpdateHandler$app_release()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    .line 34
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setPlaybackUpdateRunnable$app_release(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final syncRemoteTrackSelectionParameters(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/TrackSelectionParameters;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parameters"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 270
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastContext$app_release()Lcom/google/android/gms/cast/framework/CastContext;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastSession;->isConnected()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 272
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 273
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastPlayer$app_release()Landroidx/media3/cast/CastPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroidx/media3/cast/CastPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 274
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 272
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 274
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 275
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Cast track selection parametreleri senkronize edilemedi"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method

.method public static synthetic syncRemoteTrackSelectionParameters$default(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/TrackSelectionParameters;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 268
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object p1

    const-string p2, "getTrackSelectionParameters(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->syncRemoteTrackSelectionParameters(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/TrackSelectionParameters;)V

    return-void
.end method
