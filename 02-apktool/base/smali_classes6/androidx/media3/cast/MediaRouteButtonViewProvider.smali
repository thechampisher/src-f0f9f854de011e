.class public final Landroidx/media3/cast/MediaRouteButtonViewProvider;
.super Ljava/lang/Object;
.source "MediaRouteButtonViewProvider.java"

# interfaces
.implements Landroidx/media3/common/ViewProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$getView$0(Landroidx/mediarouter/app/MediaRouteButton;Ljava/lang/Void;)Landroid/view/View;
    .locals 0

    return-object p0
.end method


# virtual methods
.method public getView(Landroid/view/ViewGroup;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 47
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 48
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 49
    sget v2, Landroidx/media3/cast/R$layout;->media_route_button_view:I

    const/4 v3, 0x0

    .line 51
    invoke-virtual {v1, v2, p1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/app/MediaRouteButton;

    .line 54
    invoke-static {v0, p1}, Landroidx/media3/cast/MediaRouteButtonFactory;->setUpMediaRouteButton(Landroid/content/Context;Landroidx/mediarouter/app/MediaRouteButton;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 55
    new-instance v1, Landroidx/media3/cast/MediaRouteButtonViewProvider$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Landroidx/media3/cast/MediaRouteButtonViewProvider$$ExternalSyntheticLambda0;-><init>(Landroidx/mediarouter/app/MediaRouteButton;)V

    invoke-static {}, Landroidx/media3/common/util/BackgroundExecutor;->get()Ljava/util/concurrent/Executor;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/google/common/util/concurrent/Futures;->transform(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method
