.class public final Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$5;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;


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
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/WebBrowserFragment$configureGeckoSession$5",
        "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;",
        "onContentPermissionRequest",
        "Lorg/mozilla/geckoview/GeckoResult;",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "perm",
        "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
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
.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$5;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 2434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onContentPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "perm"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2439
    iget p1, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 v0, 0x6

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 2440
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2442
    :cond_0
    iget p1, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 v0, 0x4

    const/4 v2, 0x2

    if-eq p1, v0, :cond_2

    .line 2443
    iget p1, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 p2, 0x5

    if-ne p1, p2, :cond_1

    goto :goto_0

    .line 2451
    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 2445
    :cond_2
    :goto_0
    sget-object p1, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$5;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/WebBrowserFragment;->isAutoDispatchMode$app_release()Z

    move-result p2

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$configureGeckoSession$5;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$isPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/gunes/tv/WebBrowserFragment$Companion;->shouldAllowAutoplayPermission$app_release(ZZ)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    .line 2448
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 2446
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
