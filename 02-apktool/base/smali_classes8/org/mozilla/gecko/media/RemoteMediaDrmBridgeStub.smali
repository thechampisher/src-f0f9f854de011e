.class final Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;
.super Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;
.source "RemoteMediaDrmBridgeStub.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "RemoteDrmBridgeStub"

.field public static final mBridgeStubs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

.field private volatile mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

.field private mStubId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 144
    invoke-direct {p0}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    .line 21
    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;

    .line 149
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    .line 151
    iput-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;

    .line 152
    sget-object p1, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 154
    :catch_0
    new-instance p1, Landroid/os/RemoteException;

    const-string p2, "RemoteMediaDrmBridgeStub cannot create bridge implementation."

    invoke-direct {p1, p2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getId()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;

    return-object v0
.end method

.method public static declared-synchronized getMediaCrypto(Ljava/lang/String;)Landroid/media/MediaCrypto;
    .locals 4

    const-class v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    monitor-enter v0

    const/4 v1, 0x0

    .line 45
    :goto_0
    :try_start_0
    sget-object v2, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 46
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    invoke-direct {v3}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 47
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->getMediaCryptoFromBridge()Landroid/media/MediaCrypto;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 50
    :cond_1
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private getMediaCryptoFromBridge()Landroid/media/MediaCrypto;
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->getMediaCrypto()Landroid/media/MediaCrypto;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method assertTrue(Z)V
    .locals 0

    return-void
.end method

.method public declared-synchronized binderDied()V
    .locals 3

    monitor-enter p0

    .line 218
    :try_start_0
    const-string v0, "RemoteDrmBridgeStub"

    const-string v1, "Binder died !!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 222
    :try_start_2
    const-string v1, "RemoteDrmBridgeStub"

    const-string v2, "Exception ! Dead recipient !!"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 224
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

.method public declared-synchronized closeSession(ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 206
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 207
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 208
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->closeSession(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p2

    .line 210
    :try_start_1
    const-string v0, "RemoteDrmBridgeStub"

    const-string v1, "Failed to closeSession."

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const-string v0, "Failed to closeSession."

    invoke-interface {p2, p1, v0}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 213
    :goto_2
    monitor-exit p0

    return-void

    :goto_3
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized createSession(IILjava/lang/String;[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 178
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 179
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 180
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->createSession(IILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p1

    .line 182
    :try_start_1
    const-string p3, "RemoteDrmBridgeStub"

    const-string p4, "Failed to createSession."

    invoke-static {p3, p4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const-string p3, "Failed to createSession."

    invoke-interface {p1, p2, p3}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 185
    :goto_2
    monitor-exit p0

    return-void

    :goto_3
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized release()V
    .locals 3

    monitor-enter p0

    .line 229
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 230
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 231
    invoke-interface {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->release()V

    .line 232
    iput-object v1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    .line 234
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v0, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 235
    iput-object v1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    .line 236
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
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

.method public declared-synchronized setCallbacks(Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 162
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 163
    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 164
    iput-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    .line 165
    invoke-interface {p1}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-interface {p1, p0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 166
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    new-instance v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;

    iget-object v1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;-><init>(Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;)V

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->setCallbacks(Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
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

.method public declared-synchronized setServerCertificate([B)V
    .locals 2

    monitor-enter p0

    .line 242
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->setServerCertificate([B)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 247
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 244
    :try_start_1
    const-string v0, "RemoteDrmBridgeStub"

    const-string v1, "Failed to setServerCertificate."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 245
    throw p1

    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized updateSession(ILjava/lang/String;[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 192
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 193
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 194
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->updateSession(ILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p2

    .line 196
    :try_start_1
    const-string p3, "RemoteDrmBridgeStub"

    const-string v0, "Failed to updateSession."

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 197
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const-string p3, "Failed to updateSession."

    invoke-interface {p2, p1, p3}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 199
    :goto_2
    monitor-exit p0

    return-void

    :goto_3
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
