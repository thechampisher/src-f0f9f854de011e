.class public final Landroidx/media3/cast/MediaRouteButtonFactory;
.super Ljava/lang/Object;
.source "MediaRouteButtonFactory.java"


# static fields
.field private static final MESSAGE_FAILED_TO_GET_SELECTOR:Ljava/lang/String; = "media route button failed to get the media route selector."


# direct methods
.method public static synthetic $r8$lambda$PWYNORCGvVkmkuLUrrEbbuFNcbM(Landroidx/mediarouter/app/MediaRouteActionProvider;Landroidx/mediarouter/media/MediaRouteSelector;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteActionProvider;->setRouteSelector(Landroidx/mediarouter/media/MediaRouteSelector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k9UNBBLK1wXv1P_YYwaaG_NcGEg(Landroidx/mediarouter/app/MediaRouteButton;Landroidx/mediarouter/media/MediaRouteSelector;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteButton;->setRouteSelector(Landroidx/mediarouter/media/MediaRouteSelector;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$setUpMediaRouteButton$0(Landroid/view/MenuItem;Ljava/lang/Void;)Landroid/view/MenuItem;
    .locals 0

    return-object p0
.end method

.method static synthetic lambda$setUpMediaRouteButton$1(Landroidx/media3/cast/Cast;Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)V
    .locals 0

    .line 294
    invoke-virtual {p0, p1}, Landroidx/media3/cast/Cast;->unregisterListener(Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)V

    return-void
.end method

.method static synthetic lambda$setUpMediaRouteButton$2(Landroidx/media3/common/util/Consumer;Landroidx/media3/cast/Cast;Landroid/content/Context;Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 270
    new-instance v0, Landroidx/media3/cast/MediaRouteButtonFactory$1;

    invoke-direct {v0, p0, p3}, Landroidx/media3/cast/MediaRouteButtonFactory$1;-><init>(Landroidx/media3/common/util/Consumer;Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)V

    .line 284
    invoke-virtual {p1, v0}, Landroidx/media3/cast/Cast;->registerListenerAndGetCurrentSelector(Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)Landroidx/mediarouter/media/MediaRouteSelector;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 286
    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteSelector;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 287
    invoke-interface {p0, v1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 288
    invoke-virtual {p3, p0}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->set(Ljava/lang/Object;)Z

    goto :goto_0

    .line 290
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "media route button failed to get the media route selector."

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->setException(Ljava/lang/Throwable;)Z

    .line 293
    :cond_1
    :goto_0
    new-instance p0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda4;

    invoke-direct {p0, p1, v0}, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/cast/Cast;Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)V

    .line 295
    invoke-static {p2}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object p1

    .line 293
    invoke-virtual {p3, p0, p1}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->addCancellationListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 296
    const-string p0, "MediaRouteButtonFactory.setUpMediaRouteButton"

    return-object p0
.end method

.method public static setUpMediaRouteButton(Landroid/content/Context;Landroid/view/Menu;I)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/Menu;",
            "I)",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroid/view/MenuItem;",
            ">;"
        }
    .end annotation

    .line 138
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 139
    invoke-interface {p1, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 144
    invoke-static {p1}, Landroidx/core/view/MenuItemCompat;->getActionProvider(Landroid/view/MenuItem;)Landroidx/core/view/ActionProvider;

    move-result-object p2

    check-cast p2, Landroidx/mediarouter/app/MediaRouteActionProvider;

    if-eqz p2, :cond_0

    .line 148
    invoke-static {p0, p1, p2}, Landroidx/media3/cast/MediaRouteButtonFactory;->setUpMediaRouteButton(Landroid/content/Context;Landroid/view/MenuItem;Landroidx/mediarouter/app/MediaRouteActionProvider;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0

    .line 146
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "menu item doesn\'t have a MediaRouteActionProvider."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 141
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "menu doesn\'t contain a menu item"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static setUpMediaRouteButton(Landroid/content/Context;Landroid/view/MenuItem;Landroidx/mediarouter/app/MediaRouteActionProvider;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/MenuItem;",
            "Landroidx/mediarouter/app/MediaRouteActionProvider;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroid/view/MenuItem;",
            ">;"
        }
    .end annotation

    .line 173
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2}, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda1;-><init>(Landroidx/mediarouter/app/MediaRouteActionProvider;)V

    invoke-static {p0, v0}, Landroidx/media3/cast/MediaRouteButtonFactory;->setUpMediaRouteButton(Landroid/content/Context;Landroidx/media3/common/util/Consumer;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    .line 174
    new-instance p2, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda2;

    invoke-direct {p2, p1}, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda2;-><init>(Landroid/view/MenuItem;)V

    invoke-static {}, Landroidx/media3/common/util/BackgroundExecutor;->get()Ljava/util/concurrent/Executor;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/google/common/util/concurrent/Futures;->transform(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method private static setUpMediaRouteButton(Landroid/content/Context;Landroidx/media3/common/util/Consumer;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/mediarouter/media/MediaRouteSelector;",
            ">;)",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 266
    invoke-static {p0}, Landroidx/media3/cast/Cast;->getSingletonInstance(Landroid/content/Context;)Landroidx/media3/cast/Cast;

    move-result-object v0

    .line 267
    invoke-virtual {v0, p0}, Landroidx/media3/cast/Cast;->ensureInitialized(Landroid/content/Context;)V

    .line 268
    new-instance v1, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, v0, p0}, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/common/util/Consumer;Landroidx/media3/cast/Cast;Landroid/content/Context;)V

    invoke-static {v1}, Landroidx/concurrent/futures/CallbackToFutureAdapter;->getFuture(Landroidx/concurrent/futures/CallbackToFutureAdapter$Resolver;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method public static setUpMediaRouteButton(Landroid/content/Context;Landroidx/mediarouter/app/MediaRouteButton;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/mediarouter/app/MediaRouteButton;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 245
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 246
    const-string v0, "media route button can\'t be null."

    invoke-static {p1, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Landroidx/media3/cast/MediaRouteButtonFactory$$ExternalSyntheticLambda3;-><init>(Landroidx/mediarouter/app/MediaRouteButton;)V

    invoke-static {p0, v0}, Landroidx/media3/cast/MediaRouteButtonFactory;->setUpMediaRouteButton(Landroid/content/Context;Landroidx/media3/common/util/Consumer;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method
