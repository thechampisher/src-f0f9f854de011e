.class public final Lcom/gunes/tv/PlayerFragmentIframeKt;
.super Ljava/lang/Object;
.source "PlayerFragmentIframe.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentIframe.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentIframe.kt\ncom/gunes/tv/PlayerFragmentIframeKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,185:1\n1#2:186\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\u001a\u0016\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004H\u0000\u001aD\u0010\u0005\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u00072\u0012\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\t2\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000b2\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0000\u001a\"\u0010\u000f\u001a\u0004\u0018\u00010\u0010*\u00020\u00022\u0012\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\tH\u0000\u001a\u000c\u0010\u0011\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u0014\u001a\u00020\u0004*\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u0016H\u0000\u001a\u0012\u0010\u0017\u001a\u00020\u00042\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0018H\u0002\"\u000e\u0010\u0012\u001a\u00020\u0013X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "setupIframePlayback",
        "",
        "Lcom/gunes/tv/PlayerFragment;",
        "bypassCache",
        "",
        "setupPlayerWithIframeHeaders",
        "videoUrl",
        "",
        "headers",
        "",
        "subtitles",
        "",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
        "detectedFormat",
        "Lcom/gunes/tv/MediaSourceType;",
        "ensureIframeProxyServer",
        "Lcom/gunes/tv/HlsProxyServer;",
        "stopIframeProxyServer",
        "IFRAME_TOKEN_REFRESH_COOLDOWN_MS",
        "",
        "maybeRefreshExpiredIframeTokenAfterPlaybackError",
        "error",
        "Landroidx/media3/common/PlaybackException;",
        "isIframeTokenExpiredHttpError",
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
.field private static final IFRAME_TOKEN_REFRESH_COOLDOWN_MS:J = 0x4e20L


# direct methods
.method public static final ensureIframeProxyServer(Lcom/gunes/tv/PlayerFragment;Ljava/util/Map;)Lcom/gunes/tv/HlsProxyServer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/HlsProxyServer;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/HlsProxyServer;->isServerRunning()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 111
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/gunes/tv/HlsProxyServer;->updateHeaders(Ljava/util/Map;)V

    .line 112
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object p0

    return-object p0

    .line 114
    :cond_1
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentIframeKt;->stopIframeProxyServer(Lcom/gunes/tv/PlayerFragment;)V

    .line 115
    new-instance v0, Lcom/gunes/tv/HlsProxyServer;

    const/16 v1, 0x1f98

    invoke-direct {v0, v1, p1}, Lcom/gunes/tv/HlsProxyServer;-><init>(ILjava/util/Map;)V

    .line 119
    invoke-virtual {v0}, Lcom/gunes/tv/HlsProxyServer;->startServer()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 120
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setIframeProxyServer$app_release(Lcom/gunes/tv/HlsProxyServer;)V

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static final isIframeTokenExpiredHttpError(Ljava/lang/Throwable;)Z
    .locals 3

    :goto_0
    if-eqz p0, :cond_2

    .line 175
    instance-of v0, p0, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    if-eqz v0, :cond_1

    .line 176
    move-object v0, p0

    check-cast v0, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    iget v1, v0, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    const/16 v2, 0x191

    if-eq v1, v2, :cond_0

    iget v1, v0, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    const/16 v2, 0x193

    if-eq v1, v2, :cond_0

    iget v1, v0, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    const/16 v2, 0x194

    if-eq v1, v2, :cond_0

    iget v0, v0, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    const/16 v1, 0x19a

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    .line 180
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static final maybeRefreshExpiredIframeTokenAfterPlaybackError(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/PlaybackException;)Z
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v1, "iframe"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    goto/16 :goto_4

    .line 147
    :cond_2
    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentIframeKt;->isIframeTokenExpiredHttpError(Ljava/lang/Throwable;)Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    .line 149
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 150
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getLastIframeTokenRefreshAtMs$app_release()J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/16 v6, 0x4e20

    cmp-long p1, v4, v6

    if-gez p1, :cond_4

    .line 151
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Iframe token yenileme cooldown aktif, varsay\u0131lan hata ak\u0131\u015f\u0131na d\u00f6n\u00fcl\u00fcyor: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 154
    :cond_4
    invoke-virtual {p0, v2, v3}, Lcom/gunes/tv/PlayerFragment;->setLastIframeTokenRefreshAtMs$app_release(J)V

    .line 156
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 157
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    move-object p1, v3

    :cond_5
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    .line 158
    :try_start_1
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    move-object p1, v5

    :cond_6
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    const-wide/16 v7, 0x5dc

    cmp-long p1, v3, v7

    if-lez p1, :cond_7

    cmp-long p1, v5, v1

    if-lez p1, :cond_7

    .line 160
    invoke-virtual {p0, v3, v4}, Lcom/gunes/tv/PlayerFragment;->setVodStartPositionMs$app_release(J)V

    .line 161
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udd04 Iframe token yenileme \u00f6ncesi VOD pozisyonu kaydedildi: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :cond_7
    :try_start_2
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    :cond_8
    :goto_3
    sget-object p1, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getActiveResolvedPlaybackUrl$app_release()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v1

    :cond_9
    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udd04 Iframe ak\u0131\u015f token s\u00fcresi doldu (401/403/410), arka planda taze token \u00e7\u0131kar\u0131l\u0131yor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 168
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentIframeKt;->setupIframePlayback(Lcom/gunes/tv/PlayerFragment;Z)V

    return p1

    :cond_a
    :goto_4
    return v1
.end method

.method public static final setupIframePlayback(Lcom/gunes/tv/PlayerFragment;Z)V
    .locals 3

    const-string p1, "<this>"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object p1

    .line 17
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_4

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 23
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udd04 [Web Fallback] Iframe link do\u011frudan Web B\u00f6l\u00fcm\u00fc (AutoDispatch) ile a\u00e7\u0131l\u0131yor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackSetupJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 25
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 26
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTvIframeLoadingMessage$app_release()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    const/4 v0, 0x0

    const/4 v2, 0x2

    .line 27
    invoke-static {p0, p1, v0, v2, v1}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->startAutoDispatchSniffer$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;ZILjava/lang/Object;)V

    return-void

    .line 18
    :cond_4
    :goto_0
    sget p1, Lcom/gunes/tv/R$string;->player_iframe_url_empty:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "getString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 19
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method public static synthetic setupIframePlayback$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 15
    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentIframeKt;->setupIframePlayback(Lcom/gunes/tv/PlayerFragment;Z)V

    return-void
.end method

.method public static final setupPlayerWithIframeHeaders(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Lcom/gunes/tv/MediaSourceType;",
            ")V"
        }
    .end annotation

    move-object/from16 v8, p3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "videoUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subtitles"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isDownloadOnly$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 37
    invoke-static/range {p0 .. p3}, Lcom/gunes/tv/PlayerFragmentSetupKt;->handleDownloadInterception(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    return-void

    .line 40
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc8

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setupPlayerWithIframeHeaders | URL: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    move-object v0, v8

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 42
    invoke-virtual {p0, v8}, Lcom/gunes/tv/PlayerFragment;->setDirectSubtitles$app_release(Ljava/util/List;)V

    .line 44
    :cond_1
    const-string v0, "WebPageUrl"

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setWebPageUrl$app_release(Ljava/lang/String;)V

    .line 45
    :cond_2
    const-string v0, "IframeUrl"

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setIframeUrl$app_release(Ljava/lang/String;)V

    .line 46
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 47
    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTvIframeLoadingMessage$app_release()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_5

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 48
    :cond_5
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackSetupJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    invoke-static {v0, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 49
    :cond_6
    invoke-static {p0, v1, v3, v2}, Lcom/gunes/tv/PlayerFragment;->beginPlaybackRequest$app_release$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)J

    move-result-wide v5

    .line 51
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    move-object/from16 v7, p4

    if-eq v7, v0, :cond_8

    .line 52
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v9, ".m3u8"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v0, v9, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-nez v9, :cond_8

    .line 53
    const-string v9, "/hls/"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v0, v9, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_0

    :cond_7
    move v0, v1

    goto :goto_1

    :cond_8
    :goto_0
    move v0, v3

    .line 57
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodSourceId$app_release()I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_a

    .line 58
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentVodItem$app_release()Lcom/gunes/tv/VodItem;

    move-result-object v9

    if-nez v9, :cond_a

    .line 59
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCurrentVodSource$app_release()Lcom/gunes/tv/VodSource;

    move-result-object v9

    if-nez v9, :cond_a

    .line 60
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getVodStreamId$app_release()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_a

    .line 61
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackOrigin$app_release()Ljava/lang/String;

    move-result-object v9

    const-string v10, "origin_vod"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    .line 62
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v9

    const-string v10, "dizipal"

    if-eqz v9, :cond_9

    check-cast v9, Ljava/lang/CharSequence;

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v9, v11, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-ne v9, v3, :cond_9

    goto :goto_2

    .line 63
    :cond_9
    move-object v9, p1

    check-cast v9, Ljava/lang/CharSequence;

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-nez v10, :cond_a

    .line 64
    const-string v10, "master.txt"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-nez v10, :cond_a

    .line 65
    const-string v10, "playlist.txt"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-nez v10, :cond_a

    .line 66
    const-string v10, "playmix.uno"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_b

    :cond_a
    :goto_2
    move v1, v3

    :cond_b
    if-eqz v0, :cond_c

    if-nez v1, :cond_c

    .line 71
    invoke-static {p0, p2}, Lcom/gunes/tv/PlayerFragmentIframeKt;->ensureIframeProxyServer(Lcom/gunes/tv/PlayerFragment;Ljava/util/Map;)Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    goto :goto_3

    :cond_c
    move-object v0, v2

    .line 76
    :goto_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeExtractor$app_release()Lcom/gunes/tv/IframeVideoExtractor;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-static {v1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->enterHeadlessSessionMode(Lcom/gunes/tv/IframeVideoExtractor;)V

    :cond_d
    if-eqz v0, :cond_e

    const/4 v1, 0x2

    .line 78
    invoke-static {v0, p1, v2, v1, v2}, Lcom/gunes/tv/HlsProxyServer;->getProxyUrl$default(Lcom/gunes/tv/HlsProxyServer;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83d\ude80 Canl\u0131 iframe ak\u0131\u015f\u0131 HlsProxyServer \u00fczerinden y\u00f6nlendirildi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 82
    :cond_e
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u26a1 Video ak\u0131\u015f\u0131 do\u011frudan native ExoPlayer motoruna ba\u011fland\u0131 (VOD/Direct): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, p1

    .line 86
    :goto_4
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lkotlinx/coroutines/CoroutineScope;

    move-object v7, v0

    new-instance v0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;

    const/4 v9, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v1, p4

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;-><init>(Lcom/gunes/tv/MediaSourceType;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    move-object v7, v10

    move-object v10, v0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragment;->setPlaybackSetupJob$app_release(Lkotlinx/coroutines/Job;)V

    return-void
.end method

.method public static synthetic setupPlayerWithIframeHeaders$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    .line 33
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p3

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    const/4 p4, 0x0

    .line 30
    :cond_1
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/PlayerFragmentIframeKt;->setupPlayerWithIframeHeaders(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V

    return-void
.end method

.method public static final stopIframeProxyServer(Lcom/gunes/tv/PlayerFragment;)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getIframeProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/HlsProxyServer;->stopServer()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 130
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Iframe proxy durdurma hatas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 132
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setIframeProxyServer$app_release(Lcom/gunes/tv/HlsProxyServer;)V

    return-void
.end method
