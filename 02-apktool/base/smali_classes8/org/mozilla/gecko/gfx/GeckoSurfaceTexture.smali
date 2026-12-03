.class final Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;
.super Landroid/graphics/SurfaceTexture;
.source "GeckoSurfaceTexture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;,
        Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSurfaceTexture"

.field private static final MAX_SURFACE_TEXTURES:I = 0xc8

.field private static final sSurfaceTextures:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;",
            ">;"
        }
    .end annotation
.end field

.field private static sUnusedTextures:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Ljava/util/LinkedList<",
            "Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private mAttachedContext:J

.field private mBlitter:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;

.field private mFinalized:Z

.field private mHandle:J

.field private mIsSingleBuffer:Z

.field private mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

.field private mTexName:I

.field private mUpstream:J

.field private mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    .line 24
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    return-void
.end method

.method private constructor <init>(J)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, v0}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    .line 42
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->init(JZ)V

    return-void
.end method

.method private constructor <init>(JZ)V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, v0, p3}, Landroid/graphics/SurfaceTexture;-><init>(IZ)V

    .line 47
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->init(JZ)V

    return-void
.end method

.method public static acquire(ZJ)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;
    .locals 4

    .line 231
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isIsolatedProcess()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v0, v2, :cond_0

    return-object v1

    .line 235
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 239
    :try_start_0
    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_1

    .line 240
    monitor-exit v0

    return-object v1

    .line 243
    :cond_1
    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->indexOfKey(J)I

    move-result v1

    if-gez v1, :cond_2

    .line 247
    new-instance v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    invoke-direct {v1, p1, p2, p0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;-><init>(JZ)V

    .line 249
    invoke-virtual {v0, p1, p2, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 251
    monitor-exit v0

    return-object v1

    .line 244
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Already have a GeckoSurfaceTexture with that handle"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    .line 252
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static destroyUnused(J)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 197
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 198
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    invoke-virtual {v1, p0, p1}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    .line 199
    sget-object v2, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    invoke-virtual {v2, p0, p1}, Landroid/util/LongSparseArray;->delete(J)V

    .line 200
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    goto :goto_1

    .line 206
    :cond_0
    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    .line 208
    :try_start_1
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->isSingleBuffer()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 209
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->releaseTexImage()V

    .line 212
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->detachFromGLContext()V

    .line 213
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 218
    :try_start_2
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->finalize()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 220
    :try_start_3
    const-string v0, "GeckoSurfaceTexture"

    const-string v1, "Failed to finalize SurfaceTexture"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 223
    const-string v0, "GeckoSurfaceTexture"

    const-string v1, "Failed to destroy SurfaceTexture"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :cond_2
    :goto_1
    return-void

    :catchall_1
    move-exception p0

    .line 200
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method

.method private init(JZ)V
    .locals 0

    .line 62
    iput-wide p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    .line 63
    iput-boolean p3, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mIsSingleBuffer:Z

    .line 64
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 67
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->detachFromGLContext()V

    return-void
.end method

.method public static lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 257
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 258
    :try_start_0
    invoke-virtual {v0, p0, p1}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 259
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public declared-synchronized attachToGLContext(JI)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    monitor-enter p0

    .line 82
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p3, v0, :cond_0

    .line 83
    monitor-exit p0

    return-void

    .line 86
    :cond_0
    :try_start_1
    invoke-virtual {p0, p3}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->attachToGLContext(I)V

    .line 88
    iput-wide p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    .line 89
    iput p3, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 90
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method declared-synchronized configureSnapshot(Lorg/mozilla/gecko/gfx/GeckoSurface;II)V
    .locals 2

    monitor-enter p0

    .line 268
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    invoke-static {v0, v1, p1, p2, p3}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->create(JLorg/mozilla/gecko/gfx/GeckoSurface;II)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mBlitter:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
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

.method public declared-synchronized decrementUse()V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 170
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 173
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->setListener(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;)V

    .line 175
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 176
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->release()V

    .line 177
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 178
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    iget-wide v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->remove(J)V

    .line 179
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 180
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    .line 179
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1

    .line 183
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 184
    :try_start_4
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    iget-wide v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    if-nez v1, :cond_1

    .line 186
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 187
    sget-object v2, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    iget-wide v3, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    invoke-virtual {v2, v3, v4, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 189
    :cond_1
    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 190
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 192
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_2
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0
.end method

.method public declared-synchronized detachFromGLContext()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    monitor-enter p0

    .line 95
    :try_start_0
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->detachFromGLContext()V

    const/4 v0, 0x0

    .line 97
    iput v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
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

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 53
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mFinalized:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mFinalized:Z

    .line 58
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->finalize()V

    return-void
.end method

.method public getHandle()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 72
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    return-wide v0
.end method

.method public getTexName()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 77
    iget v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I

    return v0
.end method

.method public declared-synchronized incrementUse()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 165
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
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

.method public declared-synchronized isAttachedToGLContext(J)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 102
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public isSingleBuffer()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 107
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mIsSingleBuffer:Z

    return v0
.end method

.method public declared-synchronized release()V
    .locals 3

    monitor-enter p0

    const-wide/16 v0, 0x0

    .line 128
    :try_start_0
    iput-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUpstream:J

    .line 129
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mBlitter:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;

    if-eqz v0, :cond_0

    .line 130
    invoke-virtual {v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 133
    :cond_0
    :try_start_1
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 134
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    monitor-enter v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 135
    :try_start_2
    iget-wide v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    invoke-virtual {v0, v1, v2}, Landroid/util/LongSparseArray;->remove(J)V

    .line 136
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catch_0
    move-exception v0

    .line 138
    :try_start_4
    const-string v1, "GeckoSurfaceTexture"

    const-string v2, "release() failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 140
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method

.method public declared-synchronized releaseTexImage()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 145
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mIsSingleBuffer:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 146
    monitor-exit p0

    return-void

    .line 150
    :cond_0
    :try_start_1
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->releaseTexImage()V

    .line 151
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

    if-eqz v0, :cond_1

    .line 152
    invoke-interface {v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;->onReleaseTexImage()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 155
    :try_start_2
    const-string v1, "GeckoSurfaceTexture"

    const-string v2, "releaseTexImage() failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 157
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public declared-synchronized setListener(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;)V
    .locals 0

    monitor-enter p0

    .line 160
    :try_start_0
    iput-object p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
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

.method declared-synchronized takeSnapshot()V
    .locals 1

    monitor-enter p0

    .line 272
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mBlitter:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->blit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 273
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

.method declared-synchronized track(J)V
    .locals 0

    monitor-enter p0

    .line 263
    :try_start_0
    iput-wide p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUpstream:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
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

.method public declared-synchronized updateTexImage()V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 114
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUpstream:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 115
    invoke-static {v0, v1}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sync(J)V

    .line 117
    :cond_0
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 118
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

    if-eqz v0, :cond_1

    .line 119
    invoke-interface {v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;->onUpdateTexImage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 122
    :try_start_1
    const-string v1, "GeckoSurfaceTexture"

    const-string v2, "updateTexImage() failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 124
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
