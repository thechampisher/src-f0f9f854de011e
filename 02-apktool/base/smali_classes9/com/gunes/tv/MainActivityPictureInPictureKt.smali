.class public final Lcom/gunes/tv/MainActivityPictureInPictureKt;
.super Ljava/lang/Object;
.source "MainActivityPictureInPicture.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/MainActivityPictureInPictureKt$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityPictureInPicture.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityPictureInPicture.kt\ncom/gunes/tv/MainActivityPictureInPictureKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,283:1\n543#2,6:284\n543#2,6:290\n1#3:296\n*S KotlinDebug\n*F\n+ 1 MainActivityPictureInPicture.kt\ncom/gunes/tv/MainActivityPictureInPictureKt\n*L\n50#1:284,6\n126#1:290,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u001a\u000c\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u000c\u0010\u0003\u001a\u00020\u0004*\u00020\u0002H\u0000\u001a\u0016\u0010\u0005\u001a\u00020\u0001*\u00020\u00022\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0001H\u0000\u001a\u000c\u0010\u0007\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u000c\u0010\u0008\u001a\u00020\t*\u00020\u0002H\u0000\u001a\u000c\u0010\n\u001a\u00020\u000b*\u00020\u0002H\u0000\u001a\u0014\u0010\u000c\u001a\u00020\u000b*\u00020\u00022\u0006\u0010\r\u001a\u00020\u0001H\u0000\u001a\u000c\u0010\u000e\u001a\u00020\u0001*\u00020\u000fH\u0000\u001a\u000c\u0010\u0010\u001a\u00020\u0001*\u00020\u000fH\u0000\u001a\u000c\u0010\u0008\u001a\u00020\t*\u00020\u000fH\u0000\u001a\u000c\u0010\u0011\u001a\u00020\u000b*\u00020\u000fH\u0000\u001a\u000c\u0010\u0012\u001a\u00020\u0013*\u00020\u000fH\u0000\u001a\u000c\u0010\u0014\u001a\u00020\u000b*\u00020\u000fH\u0000\u001a\u000c\u0010\u0015\u001a\u00020\u000b*\u00020\u000fH\u0000\u001a\u0014\u0010\u0016\u001a\u00020\u000b*\u00020\u000f2\u0006\u0010\r\u001a\u00020\u0001H\u0000\u001a\u000e\u0010\u0017\u001a\u0004\u0018\u00010\u0018*\u00020\u000fH\u0002\u00a8\u0006\u0019"
    }
    d2 = {
        "supportsPictureInPictureMode",
        "",
        "Lcom/gunes/tv/MainActivity;",
        "togglePlayerBackgroundMode",
        "Lcom/gunes/tv/PlayerBackgroundMode;",
        "enterPlayerPictureInPictureIfNeeded",
        "ignoreBackgroundMode",
        "enterPlayerPictureInPictureForInterstitialAd",
        "interstitialPipReadiness",
        "Lcom/gunes/tv/InterstitialPipReadiness;",
        "expandPlayerFromPictureInPictureIfNeeded",
        "",
        "handlePlayerPictureInPictureModeChanged",
        "isInPictureInPictureMode",
        "shouldEnterPictureInPicture",
        "Lcom/gunes/tv/PlayerFragment;",
        "shouldEnterPictureInPictureForInterstitialAd",
        "prepareForPictureInPicture",
        "buildPictureInPictureParams",
        "Landroid/app/PictureInPictureParams;",
        "ensurePlaybackUnmuted",
        "resumeAndRecoverPlaybackAfterPictureInPicture",
        "onHostPictureInPictureModeChanged",
        "resolvePictureInPictureSourceView",
        "Landroid/view/View;",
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
.method public static final buildPictureInPictureParams(Lcom/gunes/tv/PlayerFragment;)Landroid/app/PictureInPictureParams;
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 192
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    .line 193
    new-instance v1, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Landroid/util/Rational;-><init>(II)V

    invoke-static {v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/PictureInPictureParams$Builder;Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    .line 194
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->resolvePictureInPictureSourceView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 195
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 196
    invoke-virtual {p0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-lez p0, :cond_0

    .line 197
    invoke-static {v0, v1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/PictureInPictureParams$Builder;Landroid/graphics/Rect;)Landroid/app/PictureInPictureParams$Builder;

    .line 200
    :cond_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt p0, v1, :cond_1

    const/4 p0, 0x1

    .line 201
    invoke-static {v0, p0}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/PictureInPictureParams$Builder;Z)Landroid/app/PictureInPictureParams$Builder;

    .line 203
    :cond_1
    invoke-static {v0}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/PictureInPictureParams$Builder;)Landroid/app/PictureInPictureParams;

    move-result-object p0

    const-string v0, "build(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final ensurePlaybackUnmuted(Lcom/gunes/tv/PlayerFragment;)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 208
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 209
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 210
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 208
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 210
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 211
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ses seviyesi ayarlanamadi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public static final enterPlayerPictureInPictureForInterstitialAd(Lcom/gunes/tv/MainActivity;)Z
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->supportsPictureInPictureMode(Lcom/gunes/tv/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    sget v2, Lcom/gunes/tv/R$id;->main_content:I

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    instance-of v2, v0, Lcom/gunes/tv/PlayerFragment;

    if-eqz v2, :cond_1

    check-cast v0, Lcom/gunes/tv/PlayerFragment;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    return v1

    .line 84
    :cond_2
    invoke-static {v0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->shouldEnterPictureInPictureForInterstitialAd(Lcom/gunes/tv/PlayerFragment;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    .line 86
    :cond_3
    invoke-static {v0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->prepareForPictureInPicture(Lcom/gunes/tv/PlayerFragment;)V

    .line 87
    invoke-static {v0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->buildPictureInPictureParams(Lcom/gunes/tv/PlayerFragment;)Landroid/app/PictureInPictureParams;

    move-result-object v0

    .line 89
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 90
    invoke-virtual {p0, v0}, Lcom/gunes/tv/MainActivity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 89
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 91
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 92
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getTAG$app_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Reklam oncesi PiP moduna gecilemedi: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 93
    :cond_4
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    move-object v0, p0

    :cond_5
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_6
    :goto_2
    return v1
.end method

.method public static final enterPlayerPictureInPictureIfNeeded(Lcom/gunes/tv/MainActivity;Z)Z
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->supportsPictureInPictureMode(Lcom/gunes/tv/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    .line 60
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v0, :cond_d

    .line 47
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v0

    const-string v3, "getFragments(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 284
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v0, v3}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 285
    :cond_1
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 286
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v3

    .line 287
    move-object v5, v3

    check-cast v5, Landroidx/fragment/app/Fragment;

    .line 51
    instance-of v6, v5, Lcom/gunes/tv/YouTubePlayerFragment;

    if-eqz v6, :cond_1

    check-cast v5, Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {v5}, Lcom/gunes/tv/YouTubePlayerFragment;->isAdded()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Lcom/gunes/tv/YouTubePlayerFragment;->isHidden()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v5}, Lcom/gunes/tv/YouTubePlayerFragment;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_2
    move-object v3, v4

    .line 50
    :goto_0
    instance-of v0, v3, Lcom/gunes/tv/YouTubePlayerFragment;

    if-eqz v0, :cond_3

    check-cast v3, Lcom/gunes/tv/YouTubePlayerFragment;

    goto :goto_1

    :cond_3
    move-object v3, v4

    :goto_1
    if-eqz v3, :cond_6

    .line 53
    invoke-virtual {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->shouldEnterPictureInPicture$app_release()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 54
    invoke-virtual {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->prepareForPictureInPicture$app_release()V

    .line 55
    invoke-virtual {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->buildPictureInPictureParams$app_release()Landroid/app/PictureInPictureParams;

    move-result-object p1

    .line 56
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 57
    invoke-virtual {p0, p1}, Lcom/gunes/tv/MainActivity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 56
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 58
    :goto_2
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 59
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getTAG$app_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "YouTube PiP moduna gecilemedi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 60
    :cond_4
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_3

    :cond_5
    move-object v2, p1

    :goto_3
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_6
    if-nez p1, :cond_7

    .line 63
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerBackgroundMode$app_release()Lcom/gunes/tv/PlayerBackgroundMode;

    move-result-object p1

    sget-object v0, Lcom/gunes/tv/PlayerBackgroundMode;->AUDIO_ONLY:Lcom/gunes/tv/PlayerBackgroundMode;

    if-ne p1, v0, :cond_7

    return v1

    .line 65
    :cond_7
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    instance-of v0, p1, Lcom/gunes/tv/PlayerFragment;

    if-eqz v0, :cond_8

    move-object v4, p1

    check-cast v4, Lcom/gunes/tv/PlayerFragment;

    :cond_8
    if-nez v4, :cond_9

    return v1

    .line 67
    :cond_9
    invoke-static {v4}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->shouldEnterPictureInPicture(Lcom/gunes/tv/PlayerFragment;)Z

    move-result p1

    if-nez p1, :cond_a

    return v1

    .line 69
    :cond_a
    invoke-static {v4}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->prepareForPictureInPicture(Lcom/gunes/tv/PlayerFragment;)V

    .line 70
    invoke-static {v4}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->buildPictureInPictureParams(Lcom/gunes/tv/PlayerFragment;)Landroid/app/PictureInPictureParams;

    move-result-object p1

    .line 72
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 73
    invoke-virtual {p0, p1}, Lcom/gunes/tv/MainActivity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 72
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 74
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 75
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getTAG$app_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "PiP moduna gecilemedi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    :cond_b
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    goto :goto_5

    :cond_c
    move-object v2, p1

    :goto_5
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_d
    :goto_6
    return v1
.end method

.method public static synthetic enterPlayerPictureInPictureIfNeeded$default(Lcom/gunes/tv/MainActivity;ZILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 44
    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->enterPlayerPictureInPictureIfNeeded(Lcom/gunes/tv/MainActivity;Z)Z

    move-result p0

    return p0
.end method

.method public static final expandPlayerFromPictureInPictureIfNeeded(Lcom/gunes/tv/MainActivity;)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 108
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 110
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/gunes/tv/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x30020000

    .line 111
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 109
    invoke-virtual {p0, v0}, Lcom/gunes/tv/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 118
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 108
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 118
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 119
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getTAG$app_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "PiP modundan ana ekrana donulemedi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public static final handlePlayerPictureInPictureModeChanged(Lcom/gunes/tv/MainActivity;Z)V
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v0

    const-string v1, "getFragments(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 290
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 291
    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 292
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    .line 293
    move-object v3, v1

    check-cast v3, Landroidx/fragment/app/Fragment;

    .line 127
    instance-of v4, v3, Lcom/gunes/tv/YouTubePlayerFragment;

    if-eqz v4, :cond_0

    check-cast v3, Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    .line 126
    :goto_0
    instance-of v0, v1, Lcom/gunes/tv/YouTubePlayerFragment;

    if-eqz v0, :cond_2

    check-cast v1, Lcom/gunes/tv/YouTubePlayerFragment;

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_3

    .line 130
    invoke-virtual {v1, p1}, Lcom/gunes/tv/YouTubePlayerFragment;->onHostPictureInPictureModeChanged$app_release(Z)V

    return-void

    .line 133
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/PlayerFragment;

    if-eqz v0, :cond_4

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/PlayerFragment;

    :cond_4
    if-eqz v2, :cond_5

    .line 134
    invoke-static {v2, p1}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->onHostPictureInPictureModeChanged(Lcom/gunes/tv/PlayerFragment;Z)V

    :cond_5
    return-void
.end method

.method public static final interstitialPipReadiness(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/InterstitialPipReadiness;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->supportsPictureInPictureMode(Lcom/gunes/tv/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->INELIGIBLE:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->READY:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 100
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    sget v0, Lcom/gunes/tv/R$id;->main_content:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/PlayerFragment;

    if-eqz v0, :cond_2

    check-cast p0, Lcom/gunes/tv/PlayerFragment;

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_3

    .line 101
    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->INELIGIBLE:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 102
    :cond_3
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->interstitialPipReadiness(Lcom/gunes/tv/PlayerFragment;)Lcom/gunes/tv/InterstitialPipReadiness;

    move-result-object p0

    return-object p0
.end method

.method public static final interstitialPipReadiness(Lcom/gunes/tv/PlayerFragment;)Lcom/gunes/tv/InterstitialPipReadiness;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 151
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->INELIGIBLE:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 152
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastContext$app_release()Lcom/google/android/gms/cast/framework/CastContext;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastSession;->isConnected()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 153
    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->INELIGIBLE:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 155
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v1, "iframe"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 156
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->READY:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    :cond_3
    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->WAITING_FOR_PLAYER:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 158
    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-nez v0, :cond_5

    .line 159
    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->WAITING_FOR_PLAYER:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 161
    :cond_5
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    .line 162
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 163
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_7

    .line 164
    :cond_6
    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->READY:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 166
    :cond_7
    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->WAITING_FOR_PLAYER:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0

    .line 150
    :cond_8
    :goto_0
    sget-object p0, Lcom/gunes/tv/InterstitialPipReadiness;->WAITING_FOR_PLAYER:Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0
.end method

.method public static final onHostPictureInPictureModeChanged(Lcom/gunes/tv/PlayerFragment;Z)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragment;->setInPictureInPictureModeCompat$app_release(Z)V

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 256
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->prepareForPictureInPicture(Lcom/gunes/tv/PlayerFragment;)V

    .line 257
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 258
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {p1, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 259
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 260
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 261
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p0

    invoke-interface {p0}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    :cond_0
    return-void

    .line 267
    :cond_1
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateBackgroundModeButton(Lcom/gunes/tv/PlayerFragment;)V

    .line 268
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {p1}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result p1

    if-ne p1, v0, :cond_2

    .line 269
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideControls(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 271
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateOverlayVisibility(Lcom/gunes/tv/PlayerFragment;Z)V

    .line 273
    :goto_0
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->resumeAndRecoverPlaybackAfterPictureInPicture(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method public static final prepareForPictureInPicture(Lcom/gunes/tv/PlayerFragment;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->stopNextEpisodePreviewMonitor(Lcom/gunes/tv/PlayerFragment;)V

    .line 172
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->cancelNextEpisodeCountdown(Lcom/gunes/tv/PlayerFragment;)V

    .line 173
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentNextEpisodeKt;->hideNextEpisodePreviewOverlay(Lcom/gunes/tv/PlayerFragment;)V

    const/4 v0, 0x0

    .line 174
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setEpgOverlayOpen$app_release(Z)V

    .line 175
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getEpgOverlay$app_release()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 176
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/media3/ui/PlayerView;->hideController()V

    .line 177
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/media3/ui/PlayerView;->hideController()V

    .line 178
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setControllerVisible$app_release(Z)V

    .line 179
    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->updateOverlayVisibility(Lcom/gunes/tv/PlayerFragment;Z)V

    .line 180
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_1
    const/4 v0, 0x1

    .line 181
    invoke-static {p0, v0, v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->cancelPendingLivePlaybackRestart(Lcom/gunes/tv/PlayerFragment;ZZ)V

    .line 182
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 183
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v1, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 184
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    invoke-interface {v1, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 185
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_2

    .line 186
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p0

    invoke-interface {p0}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    :cond_2
    return-void
.end method

.method private static final resolvePictureInPictureSourceView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;
    .locals 1

    .line 278
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0

    .line 279
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0

    .line 280
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static final resumeAndRecoverPlaybackAfterPictureInPicture(Lcom/gunes/tv/PlayerFragment;)V
    .locals 7

    const-string v0, "PiP sonrasi canli yayin yeniden baslatiliyor (state="

    const-string v1, "PiP sonrasi VOD yeniden hazirlaniyor (state="

    const-string v2, "<this>"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->ensurePlaybackUnmuted(Lcom/gunes/tv/PlayerFragment;)V

    .line 217
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 219
    :cond_0
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 220
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/media3/ui/PlayerView;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v2

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    if-eq v2, v3, :cond_1

    .line 221
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object v2

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Player;

    invoke-virtual {v2, v3}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 224
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v2

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result v2

    .line 225
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v3

    invoke-interface {v3}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayerError()Landroidx/media3/exoplayer/ExoPlaybackException;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    move v3, v4

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 227
    :goto_0
    const-string v5, "live"

    if-nez v3, :cond_5

    if-eq v2, v4, :cond_5

    const/4 v6, 0x4

    if-ne v2, v6, :cond_3

    goto :goto_1

    .line 238
    :cond_3
    :try_start_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0, v4}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 239
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_4

    .line 240
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    .line 242
    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    if-ne v2, v0, :cond_7

    .line 243
    const-string v0, "pip_exit_buffering"

    invoke-static {p0, v0, v4}, Lcom/gunes/tv/PlayerFragmentSetupKt;->scheduleLivePlaybackRestart(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Z)V

    goto :goto_2

    .line 228
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v6, ")"

    if-eqz v5, :cond_6

    .line 229
    :try_start_2
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", error="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->restartLivePlayback(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_2

    .line 232
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    .line 234
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0, v4}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 235
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    .line 246
    :cond_7
    :goto_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 219
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 246
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 247
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "PiP cikisi oynatma kurtarma basarisiz: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_8
    :goto_4
    return-void
.end method

.method public static final shouldEnterPictureInPicture(Lcom/gunes/tv/PlayerFragment;)Z
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v2, "iframe"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 140
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 141
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getCastContext$app_release()Lcom/google/android/gms/cast/framework/CastContext;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastSession;->isConnected()Z

    move-result v0

    if-ne v0, v2, :cond_3

    return v1

    .line 142
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    :goto_0
    return v1
.end method

.method public static final shouldEnterPictureInPictureForInterstitialAd(Lcom/gunes/tv/PlayerFragment;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-static {p0}, Lcom/gunes/tv/MainActivityPictureInPictureKt;->interstitialPipReadiness(Lcom/gunes/tv/PlayerFragment;)Lcom/gunes/tv/InterstitialPipReadiness;

    move-result-object p0

    sget-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->READY:Lcom/gunes/tv/InterstitialPipReadiness;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static final supportsPictureInPictureMode(Lcom/gunes/tv/MainActivity;)Z
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 30
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.software.picture_in_picture"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    .line 33
    :cond_1
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p0, v0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public static final togglePlayerBackgroundMode(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/PlayerBackgroundMode;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerBackgroundMode$app_release()Lcom/gunes/tv/PlayerBackgroundMode;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/MainActivityPictureInPictureKt$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerBackgroundMode;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 39
    sget-object v0, Lcom/gunes/tv/PlayerBackgroundMode;->AUTO_PIP:Lcom/gunes/tv/PlayerBackgroundMode;

    goto :goto_0

    .line 37
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 38
    :cond_1
    sget-object v0, Lcom/gunes/tv/PlayerBackgroundMode;->AUDIO_ONLY:Lcom/gunes/tv/PlayerBackgroundMode;

    .line 37
    :goto_0
    invoke-virtual {p0, v0}, Lcom/gunes/tv/MainActivity;->setPlayerBackgroundMode$app_release(Lcom/gunes/tv/PlayerBackgroundMode;)V

    .line 41
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerBackgroundMode$app_release()Lcom/gunes/tv/PlayerBackgroundMode;

    move-result-object p0

    return-object p0
.end method
