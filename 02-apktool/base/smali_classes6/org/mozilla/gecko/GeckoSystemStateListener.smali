.class public Lorg/mozilla/gecko/GeckoSystemStateListener;
.super Ljava/lang/Object;
.source "GeckoSystemStateListener.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "SystemStateListener"

.field private static final listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

.field private static sApplicationContext:Landroid/content/Context;


# instance fields
.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mContentObserver:Landroid/database/ContentObserver;

.field private mInitialized:Z

.field private mInputManager:Landroid/hardware/input/InputManager;

.field private mIntentFilter:Landroid/content/IntentFilter;

.field private mIsNightMode:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;
    .locals 1

    .line 40
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    return-object v0
.end method

.method private static isInvertedColors()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 149
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 151
    const-string v1, "accessibility_display_inversion_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    return v2
.end method

.method private static native nativeOnDeviceChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
        dispatchTo = "gecko"
        stubName = "OnDeviceChanged"
    .end annotation
.end method

.method private notifyDeviceChanged(I)V
    .locals 0

    .line 201
    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 202
    invoke-static {p1}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static onDeviceChanged()V
    .locals 4

    .line 192
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->nativeOnDeviceChanged()V

    return-void

    .line 195
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoSystemStateListener;

    const-string v3, "nativeOnDeviceChanged"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static prefersContrast()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 164
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 166
    const-string v1, "high_text_contrast_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    return v2
.end method

.method private static prefersReducedMotion()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 135
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 137
    const-string v1, "animator_duration_scale"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public declared-synchronized initialize(Landroid/content/Context;)V
    .locals 5

    monitor-enter p0

    .line 46
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z

    if-eqz v0, :cond_0

    .line 47
    const-string p1, "SystemStateListener"

    const-string v0, "Already initialized!"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    monitor-exit p0

    return-void

    .line 50
    :cond_0
    :try_start_1
    const-string v0, "input"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    .line 51
    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 53
    sput-object p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    .line 54
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 55
    const-string v1, "animator_duration_scale"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 56
    new-instance v2, Lorg/mozilla/gecko/GeckoSystemStateListener$1;

    new-instance v3, Landroid/os/Handler;

    .line 57
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v2, p0, v3}, Lorg/mozilla/gecko/GeckoSystemStateListener$1;-><init>(Lorg/mozilla/gecko/GeckoSystemStateListener;Landroid/os/Handler;)V

    iput-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    .line 63
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 65
    const-string v1, "accessibility_display_inversion_enabled"

    .line 66
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 67
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 69
    const-string v1, "high_text_contrast_enabled"

    .line 70
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 72
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 74
    new-instance v0, Lorg/mozilla/gecko/GeckoSystemStateListener$2;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoSystemStateListener$2;-><init>(Lorg/mozilla/gecko/GeckoSystemStateListener;)V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 91
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 92
    const-string v1, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 93
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 94
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 96
    sget-object p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    .line 97
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    move v3, v1

    :cond_1
    iput-boolean v3, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    .line 101
    iput-boolean v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 102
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

.method public isNightMode()Z
    .locals 1

    .line 175
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    return v0
.end method

.method public onInputDeviceAdded(I)V
    .locals 0

    .line 210
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoSystemStateListener;->notifyDeviceChanged(I)V

    return-void
.end method

.method public onInputDeviceChanged(I)V
    .locals 0

    .line 223
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoSystemStateListener;->notifyDeviceChanged(I)V

    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .locals 0

    .line 218
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    return-void
.end method

.method public declared-synchronized shutdown()V
    .locals 2

    monitor-enter p0

    .line 105
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z

    if-nez v0, :cond_0

    .line 106
    const-string v0, "SystemStateListener"

    const-string v1, "Already shut down!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    monitor-exit p0

    return-void

    .line 110
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    if-nez v0, :cond_1

    .line 111
    const-string v0, "SystemStateListener"

    const-string v1, "mInputManager should be valid!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    monitor-exit p0

    return-void

    .line 115
    :cond_1
    :try_start_2
    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-virtual {v0, v1}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 117
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 118
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 120
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 122
    iput-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z

    const/4 v0, 0x0

    .line 123
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    .line 124
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    .line 125
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 126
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

.method public updateNightMode(I)V
    .locals 1

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 181
    :goto_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    if-ne p1, v0, :cond_1

    return-void

    .line 184
    :cond_1
    iput-boolean p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    .line 185
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    return-void
.end method
