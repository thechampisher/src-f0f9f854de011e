.class public final synthetic Landroidx/media3/cast/MediaRouteButtonViewProvider$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/common/base/Function;


# instance fields
.field public final synthetic f$0:Landroidx/mediarouter/app/MediaRouteButton;


# direct methods
.method public synthetic constructor <init>(Landroidx/mediarouter/app/MediaRouteButton;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/MediaRouteButtonViewProvider$$ExternalSyntheticLambda0;->f$0:Landroidx/mediarouter/app/MediaRouteButton;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonViewProvider$$ExternalSyntheticLambda0;->f$0:Landroidx/mediarouter/app/MediaRouteButton;

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, p1}, Landroidx/media3/cast/MediaRouteButtonViewProvider;->lambda$getView$0(Landroidx/mediarouter/app/MediaRouteButton;Ljava/lang/Void;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
