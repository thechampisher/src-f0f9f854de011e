.class public final Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;
.super Ljava/lang/Object;
.source "MainActivityDrawer.kt"

# interfaces
.implements Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDrawerKt;->setupDrawer(Lcom/gunes/tv/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u000c\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/gunes/tv/MainActivityDrawerKt$setupDrawer$16",
        "Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;",
        "onDrawerSlide",
        "",
        "drawerView",
        "Landroid/view/View;",
        "slideOffset",
        "",
        "onDrawerStateChanged",
        "newState",
        "",
        "onDrawerClosed",
        "onDrawerOpened",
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
.field final synthetic $btnDownloads:Landroid/widget/Button;

.field final synthetic $btnFavorites:Landroid/widget/Button;

.field final synthetic $btnWatchlist:Landroid/widget/Button;

.field final synthetic $rvContent:Landroidx/recyclerview/widget/RecyclerView;

.field final synthetic $this_setupDrawer:Lcom/gunes/tv/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$GlaiBmH6xO9mZVTCiixk42D8soM(Landroidx/fragment/app/Fragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->onDrawerClosed$lambda$0(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ddiFtTZB64tExpEmSaXkfaTTTdk(Lcom/gunes/tv/MainActivity;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->onDrawerOpened$lambda$1(Lcom/gunes/tv/MainActivity;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/MainActivity;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$rvContent:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$btnFavorites:Landroid/widget/Button;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$btnWatchlist:Landroid/widget/Button;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$btnDownloads:Landroid/widget/Button;

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onDrawerClosed$lambda$0(Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 206
    check-cast p0, Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActiveWebView()Lorg/mozilla/geckoview/GeckoView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final onDrawerOpened$lambda$1(Lcom/gunes/tv/MainActivity;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)Lkotlin/Unit;
    .locals 0

    .line 213
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 214
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p2, Landroid/view/View;

    .line 215
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p3, Landroid/view/View;

    .line 216
    check-cast p4, Landroid/view/View;

    .line 212
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MainActivityDrawerKt;->requestDrawerPrimaryFocus(Lcom/gunes/tv/MainActivity;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 218
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .locals 2

    const-string v0, "drawerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getDrawerFavoriteAdapter$app_release()Lcom/gunes/tv/DrawerFavoriteAdapter;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->isEditMode()Z

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    invoke-static {p1}, Lcom/gunes/tv/MainActivityDrawerKt;->exitFavoritesEditMode(Lcom/gunes/tv/MainActivity;)V

    .line 203
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getActiveMainFragment$app_release()Landroidx/fragment/app/Fragment;

    move-result-object p1

    .line 204
    instance-of v0, p1, Lcom/gunes/tv/WebBrowserFragment;

    if-eqz v0, :cond_1

    .line 205
    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16$$ExternalSyntheticLambda1;-><init>(Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .locals 7

    const-string v0, "drawerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    iget-object v2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$rvContent:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$btnFavorites:Landroid/widget/Button;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$btnWatchlist:Landroid/widget/Button;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16;->$btnDownloads:Landroid/widget/Button;

    new-instance v1, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16$$ExternalSyntheticLambda0;

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$16$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/MainActivity;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    invoke-static {v2, v1}, Lcom/gunes/tv/MainActivityDrawerKt;->refreshDrawerContent(Lcom/gunes/tv/MainActivity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public onDrawerSlide(Landroid/view/View;F)V
    .locals 0

    const-string p2, "drawerView"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onDrawerStateChanged(I)V
    .locals 0

    return-void
.end method
