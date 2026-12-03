.class public final synthetic Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/mediarouter/app/MediaRouteActionProvider;


# direct methods
.method public synthetic constructor <init>(Landroidx/mediarouter/app/MediaRouteActionProvider;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda1;->f$0:Landroidx/mediarouter/app/MediaRouteActionProvider;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda1;->f$0:Landroidx/mediarouter/app/MediaRouteActionProvider;

    check-cast p1, Landroidx/mediarouter/media/MediaRouteSelector;

    invoke-static {v0, p1}, Landroidx/media3/cast/MediaRouteButtonFactory;->$r8$lambda$PWYNORCGvVkmkuLUrrEbbuFNcbM(Landroidx/mediarouter/app/MediaRouteActionProvider;Landroidx/mediarouter/media/MediaRouteSelector;)V

    return-void
.end method
