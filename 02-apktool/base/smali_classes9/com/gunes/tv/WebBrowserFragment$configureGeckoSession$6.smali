.class public final Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lorg/mozilla/geckoview/MediaSession$Delegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->configureGeckoSession(Lorg/mozilla/geckoview/GeckoSession;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J \u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0018\u0010\u000c\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/gunes/tv/WebBrowserFragment$configureGeckoSession$6",
        "Lorg/mozilla/geckoview/MediaSession$Delegate;",
        "onActivated",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "mediaSession",
        "Lorg/mozilla/geckoview/MediaSession;",
        "onPlay",
        "onPositionState",
        "positionState",
        "Lorg/mozilla/geckoview/MediaSession$PositionState;",
        "onDeactivated",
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


# instance fields
.field final synthetic $tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    .line 2455
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mediaSession"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2457
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setActiveMediaSession(Lorg/mozilla/geckoview/MediaSession;)V

    .line 2459
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getNativeMediaDurationSec()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->notifyMediaSessionActive(Ljava/lang/String;I)V

    return-void
.end method

.method public onDeactivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mediaSession"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2479
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getActiveMediaSession()Lorg/mozilla/geckoview/MediaSession;

    move-result-object p1

    if-ne p1, p2, :cond_0

    .line 2480
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setActiveMediaSession(Lorg/mozilla/geckoview/MediaSession;)V

    .line 2481
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setNativeMediaDurationSec(I)V

    :cond_0
    return-void
.end method

.method public onPlay(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mediaSession"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2463
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setActiveMediaSession(Lorg/mozilla/geckoview/MediaSession;)V

    .line 2464
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getUrl()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getNativeMediaDurationSec()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->notifyMediaSessionActive(Ljava/lang/String;I)V

    return-void
.end method

.method public onPositionState(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$PositionState;)V
    .locals 4

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mediaSession"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "positionState"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2472
    iget-wide p1, p3, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 2473
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double p3, v0, v2

    if-gtz p3, :cond_0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double p3, p1, v0

    if-lez p3, :cond_0

    const-wide v0, 0x40f5180000000000L    # 86400.0

    cmpg-double p3, p1, v0

    if-gez p3, :cond_0

    .line 2474
    iget-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$6;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    double-to-int p1, p1

    invoke-virtual {p3, p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setNativeMediaDurationSec(I)V

    :cond_0
    return-void
.end method
