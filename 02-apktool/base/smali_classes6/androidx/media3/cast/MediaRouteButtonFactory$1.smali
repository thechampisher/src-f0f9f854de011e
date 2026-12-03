.class Landroidx/media3/cast/MediaRouteButtonFactory$1;
.super Landroidx/media3/cast/Cast$MediaRouteSelectorListener;
.source "MediaRouteButtonFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/cast/MediaRouteButtonFactory;->setUpMediaRouteButton(Landroid/content/Context;Landroidx/media3/common/util/Consumer;)Lcom/google/common/util/concurrent/ListenableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$completer:Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;

.field final synthetic val$onCompletion:Landroidx/media3/common/util/Consumer;


# direct methods
.method constructor <init>(Landroidx/media3/common/util/Consumer;Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)V
    .locals 0

    .line 271
    iput-object p1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$1;->val$onCompletion:Landroidx/media3/common/util/Consumer;

    iput-object p2, p0, Landroidx/media3/cast/MediaRouteButtonFactory$1;->val$completer:Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    invoke-direct {p0}, Landroidx/media3/cast/Cast$MediaRouteSelectorListener;-><init>()V

    return-void
.end method


# virtual methods
.method onMediaRouteSelectorChanged(Landroidx/mediarouter/media/MediaRouteSelector;)V
    .locals 2

    .line 274
    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteSelector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 275
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonFactory$1;->val$onCompletion:Landroidx/media3/common/util/Consumer;

    invoke-interface {v0, p1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    .line 276
    iget-object p1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$1;->val$completer:Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->set(Ljava/lang/Object;)Z

    return-void

    .line 278
    :cond_0
    iget-object p1, p0, Landroidx/media3/cast/MediaRouteButtonFactory$1;->val$completer:Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "media route button failed to get the media route selector."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method
