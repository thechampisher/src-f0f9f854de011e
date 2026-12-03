.class public final Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;
.super Landroid/webkit/WebViewClient;
.source "IframeVideoExtractorWebView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1;->onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J&\u0010\u0008\u001a\u00020\t2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2",
        "Landroid/webkit/WebViewClient;",
        "shouldOverrideUrlLoading",
        "",
        "popup",
        "Landroid/webkit/WebView;",
        "request",
        "Landroid/webkit/WebResourceRequest;",
        "onPageStarted",
        "",
        "popupUrl",
        "",
        "favicon",
        "Landroid/graphics/Bitmap;",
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
.field final synthetic $this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;


# direct methods
.method constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    .line 866
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 6

    .line 903
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 904
    move-object p3, p2

    check-cast p3, Ljava/lang/CharSequence;

    if-eqz p3, :cond_9

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto/16 :goto_3

    .line 905
    :cond_0
    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "ROOT"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 906
    check-cast p3, Ljava/lang/CharSequence;

    const-string v0, "/404/check"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p3, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    const/16 v4, 0x78

    const-string v5, "IframeExtractor"

    if-nez v0, :cond_7

    const-string v0, "/embed/404"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p3, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "/video/embed/404"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p3, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    goto :goto_2

    .line 912
    :cond_1
    iget-object p3, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {p3, p2}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->isAdUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_5

    iget-object p3, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {p3, p2}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->isSuspiciousTopLevelNavigation(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_1

    .line 918
    :cond_2
    const-string p1, "http://"

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "https://"

    invoke-static {p2, p1, p3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    return-void

    .line 919
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    const-string p3, "popup_page"

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1, p2, p3, v0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->checkForVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 913
    :cond_5
    :goto_1
    invoke-static {p2, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\ud83d\udeab Popup reklam sayfas\u0131 durduruldu ve yok edildi: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_6

    .line 914
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 915
    :cond_6
    iget-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {p2, p1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->destroyPopupWebView(Lcom/gunes/tv/IframeVideoExtractor;Landroid/webkit/WebView;)V

    return-void

    .line 907
    :cond_7
    :goto_2
    invoke-static {p2, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\ud83d\udeab Popup sahte 404 / devtools y\u00f6nlendirmesi durduruldu: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_8

    .line 908
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 909
    :cond_8
    iget-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {p2, p1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->destroyPopupWebView(Lcom/gunes/tv/IframeVideoExtractor;Landroid/webkit/WebView;)V

    :cond_9
    :goto_3
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p2, :cond_8

    .line 871
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 872
    :cond_0
    const-string v2, "intent://"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    const/16 v4, 0x78

    const-string v5, "IframeExtractor"

    if-nez v2, :cond_7

    .line 873
    const-string v2, "market://"

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_7

    .line 874
    const-string v2, "android-app://"

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_7

    .line 875
    const-string/jumbo v2, "tel:"

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_7

    .line 876
    const-string v2, "mailto:"

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_7

    .line 877
    const-string/jumbo v2, "whatsapp:"

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_7

    .line 878
    const-string/jumbo v2, "tg:"

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 883
    :cond_1
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "ROOT"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v6, "toLowerCase(...)"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 884
    check-cast v2, Ljava/lang/CharSequence;

    const-string v6, "/404/check"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v2, v6, v0, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "/embed/404"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v2, v6, v0, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "/video/embed/404"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v2, v6, v0, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 889
    :cond_2
    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {v2, v1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->isAdUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {v2, v1}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->isSuspiciousTopLevelNavigation(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 894
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p2

    if-nez p2, :cond_4

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    :cond_4
    const-string v2, "popup"

    invoke-static {p1, v1, v2, p2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->checkForVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return v0

    .line 890
    :cond_5
    :goto_0
    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83d\udeab Popup reklam engellendi ve yok edildi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 891
    iget-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {p2, p1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->destroyPopupWebView(Lcom/gunes/tv/IframeVideoExtractor;Landroid/webkit/WebView;)V

    return v3

    .line 885
    :cond_6
    :goto_1
    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83d\udeab Popup sahte 404 / devtools y\u00f6nlendirmesi engellendi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    iget-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {p2, p1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->destroyPopupWebView(Lcom/gunes/tv/IframeVideoExtractor;Landroid/webkit/WebView;)V

    return v3

    .line 879
    :cond_7
    :goto_2
    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Popup external intent linki engellendi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    iget-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2;->$this_createWebChromeClient:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {p2, p1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->destroyPopupWebView(Lcom/gunes/tv/IframeVideoExtractor;Landroid/webkit/WebView;)V

    return v3

    :cond_8
    :goto_3
    return v0
.end method
