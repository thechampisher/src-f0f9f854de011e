.class public Landroidx/media3/cast/Cast;
.super Ljava/lang/Object;
.source "Cast.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/Cast$CastContextInitializer;,
        Landroidx/media3/cast/Cast$MediaRouteSelectorListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Cast"

.field private static singletonInstance:Landroidx/media3/cast/Cast;


# instance fields
.field private castContext:Lcom/google/android/gms/cast/framework/CastContext;

.field private castContextLoadFailure:Ljava/lang/Throwable;

.field private final context:Landroid/content/Context;

.field private isInitOngoing:Z

.field private pendingCastParams:Landroidx/media3/cast/CastParams;

.field private final pendingListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/cast/framework/SessionManagerListener<",
            "Lcom/google/android/gms/cast/framework/CastSession;",
            ">;>;"
        }
    .end annotation
.end field

.field private final pendingMediaRouteSelectorListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroidx/media3/cast/Cast$MediaRouteSelectorListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 400
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 401
    invoke-direct {p0, p1}, Landroidx/media3/cast/Cast;->checkRunningOnMainProcess(Landroid/content/Context;)V

    if-eqz p1, :cond_0

    .line 402
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Landroidx/media3/cast/Cast;->context:Landroid/content/Context;

    .line 403
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/Cast;->pendingListeners:Ljava/util/List;

    .line 404
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/Cast;->pendingMediaRouteSelectorListeners:Ljava/util/Set;

    return-void
.end method

.method private checkRunningOnMainProcess(Landroid/content/Context;)V
    .locals 3

    if-nez p1, :cond_0

    goto :goto_0

    .line 430
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 431
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 432
    invoke-static {}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m()Ljava/lang/String;

    move-result-object v0

    .line 433
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 434
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "The method must be called on the main process (%s), but was called on the process (%s)."

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    .line 435
    invoke-static {v2, p1}, Landroidx/media3/common/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    return-void
.end method

.method public static getSingletonInstance(Landroid/content/Context;)Landroidx/media3/cast/Cast;
    .locals 1

    .line 86
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 87
    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    if-nez v0, :cond_0

    .line 89
    new-instance v0, Landroidx/media3/cast/Cast;

    invoke-direct {v0, p0}, Landroidx/media3/cast/Cast;-><init>(Landroid/content/Context;)V

    sput-object v0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    .line 91
    :cond_0
    sget-object p0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    iget-object v0, p0, Landroidx/media3/cast/Cast;->context:Landroid/content/Context;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroidx/media3/cast/Cast;->needsInitialization()Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 92
    sget-object p0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    return-object p0
.end method

.method static getSingletonInstance(Lcom/google/android/gms/cast/framework/CastContext;)Landroidx/media3/cast/Cast;
    .locals 2

    .line 100
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 101
    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    if-nez v0, :cond_0

    .line 103
    new-instance v0, Landroidx/media3/cast/Cast;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/media3/cast/Cast;-><init>(Landroid/content/Context;)V

    sput-object v0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    .line 105
    :cond_0
    sget-object v0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    invoke-virtual {v0}, Landroidx/media3/cast/Cast;->needsInitialization()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    sget-object v0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    invoke-direct {v0, p0}, Landroidx/media3/cast/Cast;->setCastContext(Lcom/google/android/gms/cast/framework/CastContext;)V

    .line 108
    :cond_1
    sget-object p0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    iget-object v0, p0, Landroidx/media3/cast/Cast;->context:Landroid/content/Context;

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroidx/media3/cast/Cast;->needsInitialization()Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, 0x1

    :goto_1
    invoke-static {p0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 109
    sget-object p0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    return-object p0
.end method

.method static synthetic lambda$ensureInitialized$2(Landroid/content/Context;)Lcom/google/android/gms/tasks/Task;
    .locals 1

    .line 252
    invoke-static {}, Landroidx/media3/common/util/BackgroundExecutor;->get()Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSharedInstance(Landroid/content/Context;Ljava/util/concurrent/Executor;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    return-object p0
.end method

.method private notifyPendingMediaRouteSelectorListeners(Landroidx/mediarouter/media/MediaRouteSelector;)V
    .locals 2

    .line 394
    iget-object v0, p0, Landroidx/media3/cast/Cast;->pendingMediaRouteSelectorListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/cast/Cast$MediaRouteSelectorListener;

    .line 395
    invoke-virtual {v1, p1}, Landroidx/media3/cast/Cast$MediaRouteSelectorListener;->onMediaRouteSelectorChanged(Landroidx/mediarouter/media/MediaRouteSelector;)V

    goto :goto_0

    .line 397
    :cond_0
    iget-object p1, p0, Landroidx/media3/cast/Cast;->pendingMediaRouteSelectorListeners:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    return-void
.end method

.method private onCastContextLoadFailure(Ljava/lang/Exception;)V
    .locals 2

    const/4 v0, 0x0

    .line 381
    iput-boolean v0, p0, Landroidx/media3/cast/Cast;->isInitOngoing:Z

    const/4 v0, 0x0

    .line 382
    iput-object v0, p0, Landroidx/media3/cast/Cast;->pendingCastParams:Landroidx/media3/cast/CastParams;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 386
    :cond_0
    new-instance p1, Ljava/lang/UnknownError;

    const-string v0, "Cast context load failed with a null exception."

    invoke-direct {p1, v0}, Ljava/lang/UnknownError;-><init>(Ljava/lang/String;)V

    :goto_0
    iput-object p1, p0, Landroidx/media3/cast/Cast;->castContextLoadFailure:Ljava/lang/Throwable;

    .line 387
    const-string v0, "Cast"

    const-string v1, "Failed to load CastContext"

    invoke-static {v0, v1, p1}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 390
    sget-object p1, Landroidx/mediarouter/media/MediaRouteSelector;->EMPTY:Landroidx/mediarouter/media/MediaRouteSelector;

    invoke-direct {p0, p1}, Landroidx/media3/cast/Cast;->notifyPendingMediaRouteSelectorListeners(Landroidx/mediarouter/media/MediaRouteSelector;)V

    return-void
.end method

.method static reset()V
    .locals 1

    .line 409
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    const/4 v0, 0x0

    .line 410
    sput-object v0, Landroidx/media3/cast/Cast;->singletonInstance:Landroidx/media3/cast/Cast;

    return-void
.end method

.method private setCastContext(Lcom/google/android/gms/cast/framework/CastContext;)V
    .locals 5

    .line 354
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    const/4 v0, 0x0

    .line 355
    iput-boolean v0, p0, Landroidx/media3/cast/Cast;->isInitOngoing:Z

    .line 356
    iput-object p1, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    .line 357
    iget-object v0, p0, Landroidx/media3/cast/Cast;->pendingCastParams:Landroidx/media3/cast/CastParams;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 358
    iget-object v2, p0, Landroidx/media3/cast/Cast;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Landroidx/media3/cast/CastParams;->toCastOptionsModifier(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastOptions$Modifier;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/gms/cast/framework/CastContext;->applyOptionsModifier(Lcom/google/android/gms/cast/framework/CastOptions$Modifier;)V

    .line 359
    iput-object v1, p0, Landroidx/media3/cast/Cast;->pendingCastParams:Landroidx/media3/cast/CastParams;

    .line 361
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    .line 362
    iget-object v2, p0, Landroidx/media3/cast/Cast;->pendingListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/cast/framework/SessionManagerListener;

    .line 363
    const-class v4, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {v0, v3, v4}, Lcom/google/android/gms/cast/framework/SessionManager;->addSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;Ljava/lang/Class;)V

    goto :goto_0

    .line 365
    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 366
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastSession;->getSessionId()Ljava/lang/String;

    move-result-object v1

    :cond_2
    if-eqz v0, :cond_3

    .line 369
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastSession;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz v1, :cond_3

    .line 370
    iget-object v2, p0, Landroidx/media3/cast/Cast;->pendingListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/cast/framework/SessionManagerListener;

    .line 371
    invoke-interface {v3, v0, v1}, Lcom/google/android/gms/cast/framework/SessionManagerListener;->onSessionStarted(Lcom/google/android/gms/cast/framework/Session;Ljava/lang/String;)V

    goto :goto_1

    .line 374
    :cond_3
    iget-object v0, p0, Landroidx/media3/cast/Cast;->pendingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 375
    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/CastContext;->getMergedSelector()Landroidx/mediarouter/media/MediaRouteSelector;

    move-result-object p1

    if-nez p1, :cond_4

    .line 376
    sget-object p1, Landroidx/mediarouter/media/MediaRouteSelector;->EMPTY:Landroidx/mediarouter/media/MediaRouteSelector;

    .line 377
    :cond_4
    invoke-direct {p0, p1}, Landroidx/media3/cast/Cast;->notifyPendingMediaRouteSelectorListeners(Landroidx/mediarouter/media/MediaRouteSelector;)V

    return-void
.end method


# virtual methods
.method public addSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/cast/framework/SessionManagerListener<",
            "Lcom/google/android/gms/cast/framework/CastSession;",
            ">;)V"
        }
    .end annotation

    .line 294
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 295
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    if-eqz v0, :cond_0

    .line 296
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    const-class v1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/cast/framework/SessionManager;->addSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;Ljava/lang/Class;)V

    return-void

    .line 298
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/Cast;->pendingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public endCurrentSession(Z)V
    .locals 1

    .line 347
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 348
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    if-eqz v0, :cond_0

    .line 349
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/android/gms/cast/framework/SessionManager;->endCurrentSession(Z)V

    :cond_0
    return-void
.end method

.method ensureInitialized(Landroid/content/Context;)V
    .locals 1

    .line 252
    new-instance v0, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Landroidx/media3/cast/Cast;->ensureInitialized(Landroidx/media3/cast/Cast$CastContextInitializer;)V

    return-void
.end method

.method ensureInitialized(Landroidx/media3/cast/Cast$CastContextInitializer;)V
    .locals 2

    .line 257
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 258
    invoke-virtual {p0}, Landroidx/media3/cast/Cast;->needsInitialization()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 262
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroidx/media3/cast/Cast;->initialize(Landroidx/media3/cast/Cast$CastContextInitializer;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 266
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must initialize Cast prior to using it. To achieve this, call androidx.media3.cast.Cast.getSingletoninstance(context).initialize() in Application#onCreate() method."

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getCastContextLoadFailure()Ljava/lang/Throwable;
    .locals 1

    .line 282
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContextLoadFailure:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;
    .locals 1

    .line 337
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 338
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/SessionManager;->getCurrentCastSession()Lcom/google/android/gms/cast/framework/CastSession;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public initialize()V
    .locals 1

    .line 114
    sget-object v0, Landroidx/media3/cast/CastParams;->DEFAULT:Landroidx/media3/cast/CastParams;

    invoke-virtual {p0, v0}, Landroidx/media3/cast/Cast;->initialize(Landroidx/media3/cast/CastParams;)V

    return-void
.end method

.method initialize(Landroidx/media3/cast/Cast$CastContextInitializer;)V
    .locals 1

    .line 204
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 205
    invoke-virtual {p0}, Landroidx/media3/cast/Cast;->needsInitialization()Z

    move-result v0

    if-nez v0, :cond_0

    .line 206
    const-string p1, "Cast"

    const-string v0, "Tried to initialize an already initialized Cast."

    invoke-static {p1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 210
    :cond_0
    invoke-interface {p1}, Landroidx/media3/cast/Cast$CastContextInitializer;->init()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/cast/Cast;)V

    .line 211
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    const/4 p1, 0x1

    .line 219
    iput-boolean p1, p0, Landroidx/media3/cast/Cast;->isInitOngoing:Z

    return-void
.end method

.method initialize(Landroidx/media3/cast/Cast$CastContextInitializer;Landroidx/media3/cast/CastParams;)V
    .locals 1

    .line 186
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 187
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    if-eqz v0, :cond_0

    .line 188
    iget-object p1, p0, Landroidx/media3/cast/Cast;->context:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroidx/media3/cast/CastParams;->toCastOptionsModifier(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastOptions$Modifier;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/android/gms/cast/framework/CastContext;->applyOptionsModifier(Lcom/google/android/gms/cast/framework/CastOptions$Modifier;)V

    return-void

    .line 191
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContextLoadFailure:Ljava/lang/Throwable;

    if-eqz v0, :cond_1

    .line 192
    const-string p1, "Cast"

    const-string p2, "Tried to initialize Cast after already failed initialization."

    invoke-static {p1, p2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 195
    :cond_1
    iget-boolean v0, p0, Landroidx/media3/cast/Cast;->isInitOngoing:Z

    if-eqz v0, :cond_2

    .line 196
    iput-object p2, p0, Landroidx/media3/cast/Cast;->pendingCastParams:Landroidx/media3/cast/CastParams;

    return-void

    .line 199
    :cond_2
    invoke-virtual {p0, p1}, Landroidx/media3/cast/Cast;->initialize(Landroidx/media3/cast/Cast$CastContextInitializer;)V

    return-void
.end method

.method public initialize(Landroidx/media3/cast/CastParams;)V
    .locals 1

    .line 170
    const-string v0, "castParams must not be null."

    invoke-static {p1, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    new-instance v0, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/cast/Cast;Landroidx/media3/cast/CastParams;)V

    invoke-virtual {p0, v0, p1}, Landroidx/media3/cast/Cast;->initialize(Landroidx/media3/cast/Cast$CastContextInitializer;Landroidx/media3/cast/CastParams;)V

    return-void
.end method

.method synthetic lambda$initialize$0$androidx-media3-cast-Cast(Landroidx/media3/cast/CastParams;)Lcom/google/android/gms/tasks/Task;
    .locals 4

    .line 173
    iget-object v0, p0, Landroidx/media3/cast/Cast;->context:Landroid/content/Context;

    .line 176
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 177
    invoke-static {}, Landroidx/media3/common/util/BackgroundExecutor;->get()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Landroidx/media3/cast/DefaultCastOptionsProvider;

    invoke-direct {v2}, Landroidx/media3/cast/DefaultCastOptionsProvider;-><init>()V

    iget-object v3, p0, Landroidx/media3/cast/Cast;->context:Landroid/content/Context;

    .line 179
    invoke-virtual {p1, v3}, Landroidx/media3/cast/CastParams;->toCastOptionsModifier(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastOptions$Modifier;

    move-result-object p1

    .line 173
    invoke-static {v0, v1, v2, p1}, Lcom/google/android/gms/cast/framework/CastContext;->getSharedInstance(Landroid/content/Context;Ljava/util/concurrent/Executor;Lcom/google/android/gms/cast/framework/OptionsProvider;Lcom/google/android/gms/cast/framework/CastOptions$Modifier;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$initialize$1$androidx-media3-cast-Cast(Lcom/google/android/gms/tasks/Task;)V
    .locals 1

    .line 213
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/cast/framework/CastContext;

    invoke-direct {p0, p1}, Landroidx/media3/cast/Cast;->setCastContext(Lcom/google/android/gms/cast/framework/CastContext;)V

    return-void

    .line 216
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p1

    invoke-direct {p0, p1}, Landroidx/media3/cast/Cast;->onCastContextLoadFailure(Ljava/lang/Exception;)V

    return-void
.end method

.method public needsInitialization()Z
    .locals 1

    .line 228
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    if-nez v0, :cond_0

    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContextLoadFailure:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Landroidx/media3/cast/Cast;->isInitOngoing:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method registerListenerAndGetCurrentSelector(Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)Landroidx/mediarouter/media/MediaRouteSelector;
    .locals 1

    .line 315
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    if-eqz v0, :cond_1

    .line 317
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getMergedSelector()Landroidx/mediarouter/media/MediaRouteSelector;

    move-result-object p1

    if-nez p1, :cond_0

    .line 318
    sget-object p1, Landroidx/mediarouter/media/MediaRouteSelector;->EMPTY:Landroidx/mediarouter/media/MediaRouteSelector;

    :cond_0
    return-object p1

    .line 320
    :cond_1
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContextLoadFailure:Ljava/lang/Throwable;

    if-eqz v0, :cond_2

    .line 321
    sget-object p1, Landroidx/mediarouter/media/MediaRouteSelector;->EMPTY:Landroidx/mediarouter/media/MediaRouteSelector;

    return-object p1

    .line 323
    :cond_2
    iget-object v0, p0, Landroidx/media3/cast/Cast;->pendingMediaRouteSelectorListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    return-object p1
.end method

.method public removeSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/cast/framework/SessionManagerListener<",
            "Lcom/google/android/gms/cast/framework/CastSession;",
            ">;)V"
        }
    .end annotation

    .line 304
    invoke-static {}, Landroidx/media3/cast/CastUtils;->verifyMainThread()V

    .line 305
    iget-object v0, p0, Landroidx/media3/cast/Cast;->castContext:Lcom/google/android/gms/cast/framework/CastContext;

    if-eqz v0, :cond_0

    .line 306
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastContext;->getSessionManager()Lcom/google/android/gms/cast/framework/SessionManager;

    move-result-object v0

    const-class v1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/cast/framework/SessionManager;->removeSessionManagerListener(Lcom/google/android/gms/cast/framework/SessionManagerListener;Ljava/lang/Class;)V

    return-void

    .line 308
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/Cast;->pendingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method unregisterListener(Landroidx/media3/cast/Cast$MediaRouteSelectorListener;)V
    .locals 1

    .line 328
    iget-object v0, p0, Landroidx/media3/cast/Cast;->pendingMediaRouteSelectorListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
