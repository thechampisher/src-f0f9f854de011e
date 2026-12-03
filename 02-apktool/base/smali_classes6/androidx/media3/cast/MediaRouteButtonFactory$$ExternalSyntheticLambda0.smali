.class public final synthetic Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/concurrent/futures/CallbackToFutureAdapter$Resolver;


# instance fields
.field public final synthetic f$0:Landroidx/media3/common/util/Consumer;

.field public final synthetic f$1:Landroidx/media3/cast/Cast;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/common/util/Consumer;Landroidx/media3/cast/Cast;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/common/util/Consumer;

    iput-object p2, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/cast/Cast;

    iput-object p3, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final attachCompleter(Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/common/util/Consumer;

    iget-object v1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/cast/Cast;

    iget-object v2, p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2, p1}, Landroidx/media3/cast/MediaRouteButtonFactory;->lambda$setUpMediaRouteButton$2(Landroidx/media3/common/util/Consumer;Landroidx/media3/cast/Cast;Landroid/content/Context;Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
