.class public final Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$4;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;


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
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/WebBrowserFragment$configureGeckoSession$4",
        "Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;",
        "onScrollChanged",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "scrollX",
        "",
        "scrollY",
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

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$4;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    .line 2428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;II)V
    .locals 0

    const-string/jumbo p2, "session"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2430
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$4;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1, p3}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->setScrollY(I)V

    return-void
.end method
