.class public final synthetic Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/cast/Cast;

.field public final synthetic f$1:Landroidx/media3/cast/Cast$MediaRouteSelectorListener;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/cast/Cast;Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda4;->f$0:Landroidx/media3/cast/Cast;

    iput-object p2, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda4;->f$1:Landroidx/media3/cast/Cast$MediaRouteSelectorListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda4;->f$0:Landroidx/media3/cast/Cast;

    iget-object v1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda4;->f$1:Landroidx/media3/cast/Cast$MediaRouteSelectorListener;

    invoke-static {v0, v1}, Landroidx/media3/cast/MediaRouteButtonFactory;->lambda$setUpMediaRouteButton$1(Landroidx/media3/cast/Cast;Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)V

    return-void
.end method
