.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WebBrowserFragment;

.field public final synthetic f$1:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iput-boolean p3, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-boolean v2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2$$ExternalSyntheticLambda1;->f$2:Z

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$2;->$r8$lambda$H8tqBUi3wjT3pR-Ido0zt9ec1Ac(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Z)V

    return-void
.end method
