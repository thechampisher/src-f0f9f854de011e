.class public final Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;
.super Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/listeners/AbstractYouTubePlayerListener;
.source "YouTubePlayerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubePlayerFragment;->startIframePlayer(Ljava/lang/String;Ljava/lang/Float;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubePlayerFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubePlayerFragment.kt\ncom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2668:1\n1#2:2669\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0018\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0018\u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0018\u0010\u000c\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u000eH\u0016J\u0018\u0010\u000f\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u000eH\u0016J\u0018\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u0013H\u0016\u00a8\u0006\u0014"
    }
    d2 = {
        "com/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1",
        "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/listeners/AbstractYouTubePlayerListener;",
        "onReady",
        "",
        "youTubePlayer",
        "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;",
        "onStateChange",
        "state",
        "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerState;",
        "onPlaybackQualityChange",
        "playbackQuality",
        "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlaybackQuality;",
        "onVideoDuration",
        "duration",
        "",
        "onCurrentSecond",
        "second",
        "onError",
        "error",
        "Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerError;",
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
.field final synthetic $overrideStartSec:Ljava/lang/Float;

.field final synthetic $videoId:Ljava/lang/String;

.field final synthetic this$0:Lcom/gunes/tv/YouTubePlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;Ljava/lang/Float;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->$videoId:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->$overrideStartSec:Ljava/lang/Float;

    .line 2115
    invoke-direct {p0}, Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/listeners/AbstractYouTubePlayerListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCurrentSecond(Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;F)V
    .locals 1

    const-string/jumbo v0, "youTubePlayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2166
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setCurrentPlaybackSeconds$p(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    .line 2168
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getLayoutControls$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "layoutControls"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 2169
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$syncProgressUi(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    .line 2171
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$saveCurrentPlaybackProgress(Lcom/gunes/tv/YouTubePlayerFragment;Z)V

    return-void
.end method

.method public onError(Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerError;)V
    .locals 1

    const-string/jumbo v0, "youTubePlayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "error"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2175
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setReloadingQuality$p(Lcom/gunes/tv/YouTubePlayerFragment;Z)V

    .line 2176
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "IFrame Player Hatas\u0131: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "YouTubePlayerFragment"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2177
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$cancelTimeout(Lcom/gunes/tv/YouTubePlayerFragment;)V

    .line 2178
    sget-object p1, Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerError;->VIDEO_NOT_PLAYABLE_IN_EMBEDDED_PLAYER:Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerError;

    if-ne p2, p1, :cond_0

    .line 2179
    const-string p1, "Video yay\u0131nc\u0131s\u0131 harici g\u00f6m\u00fcl\u00fc oynat\u0131c\u0131y\u0131 k\u0131s\u0131tlam\u0131\u015f (Hata 150). YouTube uygulamas\u0131nda izleyebilirsiniz."

    goto :goto_0

    .line 2181
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "IFrame oynat\u0131c\u0131 hatas\u0131 ("

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "). Web Modunu veya YouTube uygulamas\u0131n\u0131 deneyebilirsiniz."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2183
    :goto_0
    iget-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p2, p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$showError(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V

    return-void
.end method

.method public onPlaybackQualityChange(Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlaybackQuality;)V
    .locals 2

    const-string/jumbo v0, "youTubePlayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "playbackQuality"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2151
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setLastReportedQuality$p(Lcom/gunes/tv/YouTubePlayerFragment;Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlaybackQuality;)V

    .line 2152
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getSelectedQualityCode$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "YouTube Player Ger\u00e7ek Ak\u0131\u015f Kalitesi Bildirildi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " (hedef="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "YouTubePlayerFragment"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2153
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$cancelTimeout(Lcom/gunes/tv/YouTubePlayerFragment;)V

    .line 2154
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$updateQualityButtonLabel(Lcom/gunes/tv/YouTubePlayerFragment;Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlaybackQuality;)V

    .line 2155
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "quality="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$logWebViewViewportDiagnostics(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V

    return-void
.end method

.method public onReady(Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;)V
    .locals 7

    const-string/jumbo v0, "youTubePlayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2117
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getYoutubeVideoId$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->$videoId:Ljava/lang/String;

    .line 2118
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->$overrideStartSec:Ljava/lang/Float;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_2

    .line 2119
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/YouTubePlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_2

    sget-object v3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {v3, v1, v0}, Lcom/gunes/tv/YouTubeLibraryManager;->getResumePositionSec(Landroid/content/Context;Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 2121
    :goto_2
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getSelectedQualityCode$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IFrame Player Haz\u0131r, video y\u00fckleniyor: targetId="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " (resume="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", quality="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "YouTubePlayerFragment"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2122
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v3, p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setYouTubePlayer$p(Lcom/gunes/tv/YouTubePlayerFragment;Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;)V

    .line 2123
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setIframeInitialized$p(Lcom/gunes/tv/YouTubePlayerFragment;Z)V

    .line 2126
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$cancelTimeout(Lcom/gunes/tv/YouTubePlayerFragment;)V

    .line 2127
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const-wide/16 v4, 0x55f0

    invoke-static {v3, v0, v4, v5}, Lcom/gunes/tv/YouTubePlayerFragment;->access$schedulePlaybackStartTimeout(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;J)V

    .line 2130
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$optimizeInternalWebView(Lcom/gunes/tv/YouTubePlayerFragment;)V

    .line 2131
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$applyNativeViewportQuality(Lcom/gunes/tv/YouTubePlayerFragment;)V

    .line 2132
    iget-object v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getInternalWebView$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/webkit/WebView;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v4, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v4}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getSelectedQualityCode$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "window.__targetQuality = \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\';"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2133
    :cond_4
    iget-object v2, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$syncPlayerSizeAndQualityHint(Lcom/gunes/tv/YouTubePlayerFragment;)V

    .line 2134
    iget-object v2, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const-string v3, "onReady"

    invoke-static {v2, v3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$logWebViewViewportDiagnostics(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;)V

    .line 2136
    invoke-interface {p1, v0, v1}, Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;->loadVideo(Ljava/lang/String;F)V

    .line 2137
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->$overrideStartSec:Ljava/lang/Float;

    if-nez p1, :cond_5

    const/high16 p1, 0x40a00000    # 5.0f

    cmpl-float p1, v1, p1

    if-ltz p1, :cond_5

    .line 2138
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    sget v0, Lcom/gunes/tv/R$drawable;->ic_play_arrow_24:I

    iget-object v2, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v2, v1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$formatTimeSec(Lcom/gunes/tv/YouTubePlayerFragment;F)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Kald\u0131\u011f\u0131 yerden: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$showHudFeedback(Lcom/gunes/tv/YouTubePlayerFragment;ILjava/lang/String;)V

    :cond_5
    return-void
.end method

.method public onStateChange(Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerState;)V
    .locals 1

    const-string/jumbo v0, "youTubePlayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "state"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2143
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "IFrame Player Durumu: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "YouTubePlayerFragment"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2144
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$handlePlayerStateTransition(Lcom/gunes/tv/YouTubePlayerFragment;Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/PlayerConstants$PlayerState;Z)V

    return-void
.end method

.method public onVideoDuration(Lcom/pierfrancescosoffritti/androidyoutubeplayer/core/player/YouTubePlayer;F)V
    .locals 1

    const-string/jumbo v0, "youTubePlayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-lez p1, :cond_1

    .line 2159
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1

    .line 2160
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setVideoDurationSeconds$p(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    .line 2161
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getTvDuration$p(Lcom/gunes/tv/YouTubePlayerFragment;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_0

    const-string/jumbo p1, "tvDuration"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$startIframePlayer$listener$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$formatTimeSec(Lcom/gunes/tv/YouTubePlayerFragment;F)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method
