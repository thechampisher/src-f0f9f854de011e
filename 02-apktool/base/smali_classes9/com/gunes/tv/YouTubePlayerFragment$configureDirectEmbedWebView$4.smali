.class public final Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;
.super Landroid/webkit/WebViewClient;
.source "YouTubePlayerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubePlayerFragment;->configureDirectEmbedWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J\u001c\u0010\u0008\u001a\u00020\t2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J&\u0010\u000c\u001a\u00020\t2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "com/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4",
        "Landroid/webkit/WebViewClient;",
        "shouldOverrideUrlLoading",
        "",
        "view",
        "Landroid/webkit/WebView;",
        "request",
        "Landroid/webkit/WebResourceRequest;",
        "onPageFinished",
        "",
        "url",
        "",
        "onReceivedError",
        "error",
        "Landroid/webkit/WebResourceError;",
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
.field final synthetic this$0:Lcom/gunes/tv/YouTubePlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    .line 1665
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 1680
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 1681
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_4

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "about:blank"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 1682
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getCurrentEngine$p(Lcom/gunes/tv/YouTubePlayerFragment;)Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;

    move-result-object p1

    sget-object p2, Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;->DIRECT_EMBED:Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;

    if-eq p1, p2, :cond_2

    goto :goto_0

    .line 1683
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getSelectedQualityCode$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getYoutubeVideoId$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    const-string v0, ""

    :cond_3
    invoke-static {p1, p2, v0}, Lcom/gunes/tv/YouTubePlayerFragment;->access$injectDirectEmbedBridge(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 1

    .line 1687
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    if-eqz p2, :cond_3

    .line 1688
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_3

    if-eqz p3, :cond_0

    .line 1689
    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 1690
    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "DirectEmbed ana sayfa hatas\u0131: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "YouTubePlayerFragment"

    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1691
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getHasTriedIframeFallback$p(Lcom/gunes/tv/YouTubePlayerFragment;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getCurrentEngine$p(Lcom/gunes/tv/YouTubePlayerFragment;)Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;

    move-result-object p1

    sget-object p3, Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;->DIRECT_EMBED:Lcom/gunes/tv/YouTubePlayerFragment$EngineMode;

    if-ne p1, p3, :cond_3

    .line 1692
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$setHasTriedIframeFallback$p(Lcom/gunes/tv/YouTubePlayerFragment;Z)V

    .line 1693
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getYoutubeVideoId$p(Lcom/gunes/tv/YouTubePlayerFragment;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    iget-object p3, p0, Lcom/gunes/tv/YouTubePlayerFragment$configureDirectEmbedWebView$4;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$getCurrentPlaybackSeconds$p(Lcom/gunes/tv/YouTubePlayerFragment;)F

    move-result p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/gunes/tv/YouTubePlayerFragment;->access$startIframePlayer(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;Ljava/lang/Float;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 5

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    .line 1667
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v0

    if-nez v0, :cond_0

    return p1

    :cond_0
    if-eqz p2, :cond_8

    .line 1668
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_2

    .line 1669
    :cond_1
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1670
    const-string v1, "about:blank"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return p1

    .line 1671
    :cond_2
    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "US"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v0, v1

    :goto_0
    const-string v2, ""

    if-nez v0, :cond_4

    move-object v0, v2

    .line 1672
    :cond_4
    invoke-virtual {p2}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_5

    goto :goto_1

    :cond_5
    move-object v2, p2

    .line 1673
    :goto_1
    const-string/jumbo p2, "youtube.com"

    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-nez p2, :cond_6

    const-string p2, ".youtube.com"

    invoke-static {v0, p2, p1, v4, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 1674
    const-string/jumbo p2, "youtube-nocookie.com"

    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    const-string p2, ".youtube-nocookie.com"

    invoke-static {v0, p2, p1, v4, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 1675
    :cond_6
    const-string p2, "/embed/"

    invoke-static {v2, p2, p1, v4, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    move p1, v3

    :cond_7
    xor-int/2addr p1, v3

    :cond_8
    :goto_2
    return p1
.end method
