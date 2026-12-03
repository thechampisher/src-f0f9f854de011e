.class public Lorg/mozilla/gecko/GeckoNetworkManager;
.super Landroid/content/BroadcastReceiver;
.source "GeckoNetworkManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;,
        Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;
    }
.end annotation


# static fields
.field private static final LINK_DATA_CHANGED:Ljava/lang/String; = "changed"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoNetworkManager"

.field private static instance:Lorg/mozilla/gecko/GeckoNetworkManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field private mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

.field private mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

.field private mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

.field private mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field private mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

.field private mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 84
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 76
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    .line 77
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 78
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 79
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 80
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 81
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 82
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    return-void
.end method

.method public static destroy()V
    .locals 1

    .line 55
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    if-eqz v0, :cond_0

    .line 56
    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->onDestroy()V

    const/4 v0, 0x0

    .line 57
    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    :cond_0
    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;
    .locals 1

    .line 91
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 95
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    return-object v0
.end method

.method public static getNextState(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    .locals 6

    .line 189
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerState:[I

    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_b

    const/4 v4, 0x4

    const/4 v5, 0x3

    if-eq v0, v1, :cond_7

    const/4 v1, 0x5

    if-eq v0, v5, :cond_3

    if-ne v0, v4, :cond_2

    .line 222
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    if-eq p0, v3, :cond_1

    if-eq p0, v1, :cond_0

    return-object v2

    .line 226
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 224
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 231
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown current state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 211
    :cond_3
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    if-eq p0, v5, :cond_6

    if-eq p0, v4, :cond_5

    if-eq p0, v1, :cond_4

    return-object v2

    .line 215
    :cond_4
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 217
    :cond_5
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 213
    :cond_6
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 200
    :cond_7
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    if-eq p0, v1, :cond_a

    if-eq p0, v5, :cond_9

    if-eq p0, v4, :cond_8

    return-object v2

    .line 206
    :cond_8
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 202
    :cond_9
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 204
    :cond_a
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 191
    :cond_b
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    if-eq p0, v3, :cond_d

    if-eq p0, v1, :cond_c

    return-object v2

    .line 195
    :cond_c
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 193
    :cond_d
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0
.end method

.method private declared-synchronized handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z
    .locals 6

    const-string v0, "Context is not available while processing event "

    const-string v1, "Invalid event "

    const-string v2, "Incoming event "

    monitor-enter p0

    .line 138
    :try_start_0
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-static {v3, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->getNextState(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    move-result-object v3

    .line 140
    const-string v4, "GeckoNetworkManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " for state "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    if-nez v3, :cond_0

    .line 142
    const-string v0, "GeckoNetworkManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " for state "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    monitor-exit p0

    return v2

    .line 156
    :cond_0
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_1

    goto :goto_0

    .line 159
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_2

    .line 163
    const-string v1, "GeckoNetworkManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " for state "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 169
    monitor-exit p0

    return v2

    .line 172
    :cond_2
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-direct {p0, v1, v0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->performActionsForStateEvent(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)V

    .line 173
    iput-object v3, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 175
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private static native onConnectionChanged(ILjava/lang/String;ZI)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private onDestroy()V
    .locals 1

    .line 87
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    return-void
.end method

.method private static native onStatusChanged(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private performActionsForStateEvent(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)V
    .locals 2

    .line 251
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerState:[I

    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 285
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_8

    .line 286
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    return-void

    .line 291
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unknown current state: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 275
    :cond_1
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_2

    .line 276
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 277
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->sendNetworkStateToListeners(Landroid/content/Context;)V

    .line 279
    :cond_2
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_8

    .line 280
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    return-void

    .line 262
    :cond_3
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 263
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 264
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->sendNetworkStateToListeners(Landroid/content/Context;)V

    .line 266
    :cond_4
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_5

    .line 267
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 268
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 270
    :cond_5
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_8

    .line 271
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    return-void

    .line 253
    :cond_6
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_7

    .line 254
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 255
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 257
    :cond_7
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_8

    .line 258
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    :cond_8
    return-void
.end method

.method private static registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 2

    .line 382
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 383
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private sendNetworkStateToListeners(Landroid/content/Context;)V
    .locals 6

    .line 325
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    if-eq v1, v4, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    .line 328
    :goto_1
    const-class v4, Lorg/mozilla/gecko/GeckoNetworkManager;

    if-eqz v1, :cond_5

    .line 329
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 330
    iget-object v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 332
    sget-object v5, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    if-ne v0, v5, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    if-nez v2, :cond_3

    goto :goto_3

    .line 333
    :cond_3
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->wifiDhcpGatewayAddress(Landroid/content/Context;)I

    move-result v3

    .line 335
    :goto_3
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 336
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iget p1, p1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v0, v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->value:Ljava/lang/String;

    invoke-static {p1, v0, v2, v3}, Lorg/mozilla/gecko/GeckoNetworkManager;->onConnectionChanged(ILjava/lang/String;ZI)V

    goto :goto_4

    .line 339
    :cond_4
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iget p1, p1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    .line 342
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-class v0, Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v5, v5, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->value:Ljava/lang/String;

    .line 345
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 346
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v0, v5, v2, v3}, [Ljava/lang/Object;

    move-result-object p1

    .line 339
    const-string v0, "onConnectionChanged"

    invoke-static {v4, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 351
    :cond_5
    :goto_4
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    if-ne p1, v0, :cond_6

    if-nez v1, :cond_6

    return-void

    :cond_6
    if-ne p1, v0, :cond_7

    .line 359
    const-string p1, "changed"

    goto :goto_5

    .line 361
    :cond_7
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 362
    iget-object p1, p1, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->value:Ljava/lang/String;

    .line 365
    :goto_5
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 366
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->onStatusChanged(Ljava/lang/String;)V

    return-void

    .line 368
    :cond_8
    const-class v0, Ljava/lang/String;

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onStatusChanged"

    invoke-static {v4, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 0

    .line 376
    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method private updateNetworkStateAndConnectionType(Landroid/content/Context;)V
    .locals 3

    .line 297
    const-string v0, "connectivity"

    .line 298
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 300
    const-string v0, "GeckoNetworkManager"

    if-nez p1, :cond_0

    .line 301
    const-string v1, "ConnectivityManager does not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getConnectionType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 304
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getNetworkStatus(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 305
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getConnectionSubType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 306
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "New network state: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static wifiDhcpGatewayAddress(Landroid/content/Context;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 393
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "wifi"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    if-nez p0, :cond_1

    return v0

    .line 399
    :cond_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object p0

    if-nez p0, :cond_2

    return v0

    .line 404
    :cond_2
    iget p0, p0, Landroid/net/DhcpInfo;->gateway:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method


# virtual methods
.method public disableNotifications()V
    .locals 1

    .line 127
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->disableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    return-void
.end method

.method public enableNotifications()V
    .locals 1

    .line 123
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    return-void
.end method

.method public getCurrentInformation()[D
    .locals 9

    .line 99
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 100
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 101
    iget v2, v1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    int-to-double v2, v2

    .line 103
    sget-object v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    const-wide/16 v5, 0x0

    if-ne v1, v4, :cond_0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    :cond_0
    move-wide v7, v5

    .line 104
    :goto_0
    sget-object v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    if-ne v1, v4, :cond_1

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->wifiDhcpGatewayAddress(Landroid/content/Context;)I

    move-result v0

    int-to-double v5, v0

    :cond_1
    const/4 v0, 0x3

    new-array v0, v0, [D

    const/4 v1, 0x0

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    aput-wide v7, v0, v1

    const/4 v1, 0x2

    aput-wide v5, v0, v1

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 110
    sget-object p1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    return-void
.end method

.method public start(Landroid/content/Context;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    .line 115
    sget-object p1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    return-void
.end method

.method public stop()V
    .locals 1

    .line 119
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    return-void
.end method
