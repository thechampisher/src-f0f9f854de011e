.class public final Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;
.super Landroid/webkit/WebViewClient;
.source "SettingsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SettingsFragment;->showUsageGuideWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J&\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0016J\u001c\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J&\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016\u00a8\u0006\u0010"
    }
    d2 = {
        "com/gunes/tv/SettingsFragment$showUsageGuideWebView$1",
        "Landroid/webkit/WebViewClient;",
        "onPageStarted",
        "",
        "view",
        "Landroid/webkit/WebView;",
        "url",
        "",
        "favicon",
        "Landroid/graphics/Bitmap;",
        "onPageFinished",
        "onReceivedError",
        "request",
        "Landroid/webkit/WebResourceRequest;",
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
.field final synthetic $fallbackUsed:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $progress:Landroid/widget/ProgressBar;

.field final synthetic $webView:Landroid/webkit/WebView;

.field final synthetic this$0:Lcom/gunes/tv/SettingsFragment;


# direct methods
.method constructor <init>(Landroid/widget/ProgressBar;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/webkit/WebView;Lcom/gunes/tv/SettingsFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->$progress:Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->$fallbackUsed:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p3, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->$webView:Landroid/webkit/WebView;

    iput-object p4, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    .line 305
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 311
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->$progress:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 307
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->$progress:Landroid/widget/ProgressBar;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 319
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 320
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->$fallbackUsed:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object p2, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->$webView:Landroid/webkit/WebView;

    iget-object p3, p0, Lcom/gunes/tv/SettingsFragment$showUsageGuideWebView$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1, p2, p3}, Lcom/gunes/tv/SettingsFragment;->access$showUsageGuideWebView$loadFallback(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/webkit/WebView;Lcom/gunes/tv/SettingsFragment;)V

    :cond_0
    return-void
.end method
