.class public final Landroidx/media3/session/MediaSessionManager;
.super Ljava/lang/Object;
.source "MediaSessionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;,
        Landroidx/media3/session/MediaSessionManager$ListenerWrapper;
    }
.end annotation


# static fields
.field private static final ADD_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final GET_ACTIVE_SESSIONS_FOR_PACKAGE_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final REMOVE_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "MediaSessionManager"

.field private static final listenersMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;",
            "Landroidx/media3/session/MediaSessionManager$ListenerWrapper;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroidx/media3/session/MediaSessionManager;->listenersMap:Ljava/util/Map;

    .line 77
    new-instance v0, Landroidx/media3/session/MediaSessionManager$1;

    invoke-direct {v0}, Landroidx/media3/session/MediaSessionManager$1;-><init>()V

    .line 78
    invoke-static {v0}, Lcom/google/common/base/Suppliers;->memoize(Lcom/google/common/base/Supplier;)Lcom/google/common/base/Supplier;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/MediaSessionManager;->GET_ACTIVE_SESSIONS_FOR_PACKAGE_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;

    .line 96
    new-instance v0, Landroidx/media3/session/MediaSessionManager$2;

    invoke-direct {v0}, Landroidx/media3/session/MediaSessionManager$2;-><init>()V

    .line 97
    invoke-static {v0}, Lcom/google/common/base/Suppliers;->memoize(Lcom/google/common/base/Supplier;)Lcom/google/common/base/Supplier;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/MediaSessionManager;->ADD_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;

    .line 122
    new-instance v0, Landroidx/media3/session/MediaSessionManager$3;

    invoke-direct {v0}, Landroidx/media3/session/MediaSessionManager$3;-><init>()V

    .line 123
    invoke-static {v0}, Lcom/google/common/base/Suppliers;->memoize(Lcom/google/common/base/Supplier;)Lcom/google/common/base/Supplier;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/MediaSessionManager;->REMOVE_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addOnActiveSessionsChangedListener(Landroid/content/Context;Ljava/lang/String;Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;Landroid/content/ComponentName;)V
    .locals 6

    .line 237
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 239
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 241
    :goto_0
    invoke-static {p0}, Landroidx/media3/session/MediaSessionManager;->hasMediaContentControlPermission(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 242
    invoke-static {p0, p4}, Landroidx/media3/session/MediaSessionManager;->hasEnabledNotificationListener(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v0

    :goto_2
    if-nez v2, :cond_4

    if-eqz v3, :cond_3

    goto :goto_3

    .line 245
    :cond_3
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Requires MEDIA_CONTENT_CONTROL or enabled notification listener"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 249
    :cond_4
    :goto_3
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x25

    if-ge v4, v5, :cond_5

    if-eqz v2, :cond_5

    if-nez v3, :cond_5

    return-void

    .line 253
    :cond_5
    const-class v2, Landroid/media/session/MediaSessionManager;

    .line 254
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    .line 256
    new-instance v3, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;

    invoke-direct {v3, p1, p0, p2, p3}, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Landroid/content/Context;Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;)V

    .line 283
    sget-object p0, Landroidx/media3/session/MediaSessionManager;->listenersMap:Ljava/util/Map;

    monitor-enter p0

    .line 284
    :try_start_0
    invoke-interface {p0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 285
    monitor-exit p0

    return-void

    :cond_6
    if-eqz p1, :cond_7

    .line 290
    invoke-static {v2, p1, v3, p3}, Landroidx/media3/session/MediaSessionManager;->tryAddOnActiveSessionsForPackageChangedListenerReflection(Landroid/media/session/MediaSessionManager;Ljava/lang/String;Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_4

    :cond_7
    move v0, v1

    .line 296
    :goto_4
    new-instance p1, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;

    const/4 p3, 0x0

    invoke-direct {p1, v3, v0, p3}, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;-><init>(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;ZLandroidx/media3/session/MediaSessionManager$1;)V

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v0, :cond_8

    .line 298
    new-instance p1, Landroid/os/Handler;

    .line 299
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 298
    invoke-virtual {v2, v3, p4, p1}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    .line 301
    :cond_8
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static convertControllersToTokens(Landroid/content/Context;Ljava/util/List;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/util/List<",
            "Landroidx/media3/session/SessionToken;",
            ">;>;"
        }
    .end annotation

    .line 364
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lcom/google/common/collect/ImmutableList;->builderWithExpectedSize(I)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 365
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 367
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-static {p0, v2}, Landroidx/media3/session/SessionToken;->createSessionToken(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v2

    .line 366
    invoke-virtual {v0, v2}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 369
    :cond_0
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-static {p0}, Landroidx/media3/session/MediaSessionManager;->convertFuturesToTokens(Ljava/util/List;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method private static convertFuturesToTokens(Ljava/util/List;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroidx/media3/session/SessionToken;",
            ">;>;)",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/util/List<",
            "Landroidx/media3/session/SessionToken;",
            ">;>;"
        }
    .end annotation

    .line 375
    invoke-static {p0}, Lcom/google/common/util/concurrent/Futures;->successfulAsList(Ljava/lang/Iterable;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    .line 376
    new-instance v0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda3;-><init>()V

    .line 379
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    .line 376
    invoke-static {p0, v0, v1}, Lcom/google/common/util/concurrent/Futures;->transform(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method private static filterControllersByPackage(Ljava/util/List;Ljava/lang/String;)Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroid/media/session/MediaController;",
            ">;"
        }
    .end annotation

    .line 477
    new-instance v0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    .line 478
    invoke-static {p0, v0}, Lcom/google/common/collect/Iterables;->filter(Ljava/lang/Iterable;Lcom/google/common/base/Predicate;)Ljava/lang/Iterable;

    move-result-object p0

    .line 477
    invoke-static {p0}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public static getActiveSessions(Landroid/content/Context;Ljava/lang/String;Landroid/content/ComponentName;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroid/content/ComponentName;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/util/List<",
            "Landroidx/media3/session/SessionToken;",
            ">;>;"
        }
    .end annotation

    .line 173
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 174
    const-class v0, Landroid/media/session/MediaSessionManager;

    .line 175
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 178
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 180
    :goto_0
    invoke-static {p0}, Landroidx/media3/session/MediaSessionManager;->hasMediaContentControlPermission(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 181
    invoke-static {p0, p2}, Landroidx/media3/session/MediaSessionManager;->hasEnabledNotificationListener(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :cond_2
    :goto_1
    if-nez v3, :cond_4

    if-eqz v1, :cond_3

    goto :goto_2

    .line 184
    :cond_3
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Requires MEDIA_CONTENT_CONTROL or enabled notification listener"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 188
    :cond_4
    :goto_2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x25

    if-ge v2, v4, :cond_5

    if-eqz v3, :cond_5

    if-nez v1, :cond_5

    .line 189
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/util/concurrent/Futures;->immediateFuture(Ljava/lang/Object;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0

    :cond_5
    if-eqz p1, :cond_6

    .line 194
    invoke-static {p0, v0, p1, p2}, Landroidx/media3/session/MediaSessionManager;->getActiveSessionsForPackageReflection(Landroid/content/Context;Landroid/media/session/MediaSessionManager;Ljava/lang/String;Landroid/content/ComponentName;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v1

    if-eqz v1, :cond_6

    return-object v1

    .line 201
    :cond_6
    invoke-virtual {v0, p2}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object p2

    if-eqz p1, :cond_7

    .line 203
    invoke-static {p2, p1}, Landroidx/media3/session/MediaSessionManager;->filterControllersByPackage(Ljava/util/List;Ljava/lang/String;)Lcom/google/common/collect/ImmutableList;

    move-result-object p2

    .line 206
    :cond_7
    invoke-static {p0, p2}, Landroidx/media3/session/MediaSessionManager;->convertControllersToTokens(Landroid/content/Context;Ljava/util/List;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method private static getActiveSessionsForPackageReflection(Landroid/content/Context;Landroid/media/session/MediaSessionManager;Ljava/lang/String;Landroid/content/ComponentName;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/media/session/MediaSessionManager;",
            "Ljava/lang/String;",
            "Landroid/content/ComponentName;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/util/List<",
            "Landroidx/media3/session/SessionToken;",
            ">;>;"
        }
    .end annotation

    .line 418
    sget-object v0, Landroidx/media3/session/MediaSessionManager;->GET_ACTIVE_SESSIONS_FOR_PACKAGE_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;

    invoke-interface {v0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 423
    :cond_0
    :try_start_0
    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_1

    return-object v1

    .line 427
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    .line 428
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 429
    check-cast p3, Landroid/media/session/MediaSession$Token;

    .line 430
    invoke-static {p0, p3}, Landroidx/media3/session/SessionToken;->createSessionToken(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 432
    :cond_2
    invoke-static {p2}, Landroidx/media3/session/MediaSessionManager;->convertFuturesToTokens(Ljava/util/List;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 434
    const-string p1, "MediaSessionManager"

    const-string p2, "Failed to call getActiveSessionsForPackage via reflection"

    invoke-static {p1, p2, p0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method public static getMediaKeyEventSession(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroidx/media3/session/SessionToken;",
            ">;"
        }
    .end annotation

    .line 343
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 344
    invoke-static {v2}, Lcom/google/common/util/concurrent/Futures;->immediateFuture(Ljava/lang/Object;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0

    .line 346
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 347
    const-class v0, Landroid/media/session/MediaSessionManager;

    .line 348
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 349
    invoke-static {v0}, Landroidx/media3/ui/DefaultTimeBar$$ExternalSyntheticApiModelOutline0;->m(Landroid/media/session/MediaSessionManager;)Landroid/media/session/MediaSession$Token;

    move-result-object v0

    if-nez v0, :cond_1

    .line 351
    invoke-static {v2}, Lcom/google/common/util/concurrent/Futures;->immediateFuture(Ljava/lang/Object;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0

    .line 357
    :cond_1
    invoke-static {p0, v0}, Landroidx/media3/session/SessionToken;->createSessionToken(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method private static hasEnabledNotificationListener(Landroid/content/Context;Landroid/content/ComponentName;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 392
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1b

    if-lt v1, v2, :cond_1

    .line 393
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 394
    invoke-static {p0, p1}, Landroidx/media3/ui/DefaultTimeBar$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/content/ComponentName;)Z

    move-result p0

    return p0

    .line 398
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "enabled_notification_listeners"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 400
    const-string v1, ":"

    invoke-static {p0, v1}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 401
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 402
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private static hasMediaContentControlPermission(Landroid/content/Context;)Z
    .locals 1

    .line 383
    const-string v0, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$addOnActiveSessionsChangedListener$0(Ljava/lang/String;Landroid/content/Context;Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;Ljava/util/List;)V
    .locals 0

    if-nez p4, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    .line 263
    invoke-static {p4, p0}, Landroidx/media3/session/MediaSessionManager;->filterControllersByPackage(Ljava/util/List;Ljava/lang/String;)Lcom/google/common/collect/ImmutableList;

    move-result-object p4

    .line 266
    :cond_1
    invoke-static {p1, p4}, Landroidx/media3/session/MediaSessionManager;->convertControllersToTokens(Landroid/content/Context;Ljava/util/List;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    .line 267
    new-instance p1, Landroidx/media3/session/MediaSessionManager$4;

    invoke-direct {p1, p2}, Landroidx/media3/session/MediaSessionManager$4;-><init>(Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;)V

    invoke-static {p0, p1, p3}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method static synthetic lambda$convertFuturesToTokens$1(Ljava/util/List;)Ljava/util/List;
    .locals 1

    .line 378
    invoke-static {}, Lcom/google/common/base/Predicates;->notNull()Lcom/google/common/base/Predicate;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/google/common/collect/Iterables;->filter(Ljava/lang/Iterable;Lcom/google/common/base/Predicate;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$filterControllersByPackage$2(Ljava/lang/String;Landroid/media/session/MediaController;)Z
    .locals 0

    .line 478
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static removeOnActiveSessionsChangedListener(Landroid/content/Context;Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    .locals 1

    .line 312
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 313
    const-class v0, Landroid/media/session/MediaSessionManager;

    .line 314
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/session/MediaSessionManager;

    .line 317
    sget-object v0, Landroidx/media3/session/MediaSessionManager;->listenersMap:Ljava/util/Map;

    monitor-enter v0

    .line 318
    :try_start_0
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;

    .line 319
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    .line 322
    invoke-static {p1}, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;->access$100(Landroidx/media3/session/MediaSessionManager$ListenerWrapper;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 324
    invoke-static {p1}, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;->access$200(Landroidx/media3/session/MediaSessionManager$ListenerWrapper;)Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    move-result-object p1

    .line 323
    invoke-static {p0, p1}, Landroidx/media3/session/MediaSessionManager;->tryRemoveOnActiveSessionsForPackageChangedListenerReflection(Landroid/media/session/MediaSessionManager;Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)Z

    return-void

    .line 326
    :cond_0
    invoke-static {p1}, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;->access$200(Landroidx/media3/session/MediaSessionManager$ListenerWrapper;)Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    .line 319
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static tryAddOnActiveSessionsForPackageChangedListenerReflection(Landroid/media/session/MediaSessionManager;Ljava/lang/String;Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;)Z
    .locals 2

    .line 444
    sget-object v0, Landroidx/media3/session/MediaSessionManager;->ADD_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;

    invoke-interface {v0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 449
    :cond_0
    :try_start_0
    filled-new-array {p1, p3, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 452
    const-string p1, "MediaSessionManager"

    const-string p2, "Failed to call addOnActiveSessionsForPackageChangedListener via reflection"

    invoke-static {p1, p2, p0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method

.method private static tryRemoveOnActiveSessionsForPackageChangedListenerReflection(Landroid/media/session/MediaSessionManager;Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)Z
    .locals 2

    .line 461
    sget-object v0, Landroidx/media3/session/MediaSessionManager;->REMOVE_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER:Lcom/google/common/base/Supplier;

    invoke-interface {v0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 466
    :cond_0
    :try_start_0
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 469
    const-string p1, "MediaSessionManager"

    const-string v0, "Failed to call removeOnActiveSessionsForPackageChangedListener via reflection"

    invoke-static {p1, v0, p0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method
