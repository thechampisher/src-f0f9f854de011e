.class public Lorg/mozilla/gecko/gfx/SurfaceControlManager;
.super Ljava/lang/Object;
.source "SurfaceControlManager.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "SurfaceControlManager"

.field private static final sInstance:Lorg/mozilla/gecko/gfx/SurfaceControlManager;


# instance fields
.field private final mChildSurfaceControls:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/SurfaceControl;",
            "Landroid/view/SurfaceControl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/gfx/SurfaceControlManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->sInstance:Lorg/mozilla/gecko/gfx/SurfaceControlManager;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->mChildSurfaceControls:Ljava/util/WeakHashMap;

    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/gfx/SurfaceControlManager;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 42
    sget-object v0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->sInstance:Lorg/mozilla/gecko/gfx/SurfaceControlManager;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized getChildSurface(Landroid/view/SurfaceControl;II)Landroid/view/Surface;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "abort"
    .end annotation

    monitor-enter p0

    .line 51
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->mChildSurfaceControls:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/view/SurfaceControl;

    move-result-object v0

    if-nez v0, :cond_2

    .line 59
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->mChildSurfaceControls:Ljava/util/WeakHashMap;

    .line 60
    invoke-virtual {v0}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 61
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 62
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 63
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/view/SurfaceControl;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 64
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 68
    :cond_1
    invoke-static {}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m$2()V

    invoke-static {}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m()Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Builder;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    const-string v1, "GeckoSurface"

    invoke-static {v0, v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Builder;Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Builder;)Landroid/view/SurfaceControl;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->mChildSurfaceControls:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    :cond_2
    invoke-static {}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m()V

    invoke-static {}, Landroidx/media3/ui/DefaultTimeBar$$ExternalSyntheticApiModelOutline0;->m()Landroid/view/SurfaceControl$Transaction;

    move-result-object p1

    const/4 v1, 0x1

    .line 74
    invoke-static {p1, v0, v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object p1

    .line 75
    invoke-static {p1, v0, p2, p3}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    move-result-object p1

    .line 76
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Transaction;)V

    .line 77
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/SurfaceControl$Transaction;)V

    .line 79
    invoke-static {}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m$1()V

    invoke-static {v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl;)Landroid/view/Surface;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized onGpuProcessLoss()V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "abort"
    .end annotation

    monitor-enter p0

    .line 99
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->mChildSurfaceControls:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/view/SurfaceControl;

    move-result-object v1

    .line 103
    invoke-static {}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m()V

    invoke-static {}, Landroidx/media3/ui/DefaultTimeBar$$ExternalSyntheticApiModelOutline0;->m()Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    const/4 v3, 0x0

    .line 104
    invoke-static {v2, v1, v3}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    .line 105
    invoke-static {v2}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Transaction;)V

    .line 106
    invoke-static {v2}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/SurfaceControl$Transaction;)V

    .line 107
    invoke-static {v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl;)V

    goto :goto_0

    .line 109
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->mChildSurfaceControls:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized removeSurface(Landroid/view/SurfaceControl;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "abort"
    .end annotation

    monitor-enter p0

    .line 88
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/SurfaceControlManager;->mChildSurfaceControls:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/view/SurfaceControl;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 90
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
