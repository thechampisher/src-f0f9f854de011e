.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;
.super Ljava/lang/Object;
.source "AudioCapabilitiesReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$Listener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;
    }
.end annotation


# instance fields
.field audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

.field private final context:Landroid/content/Context;

.field private final externalSurroundSoundSettingObserver:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;

.field private final handler:Landroid/os/Handler;

.field private final listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$Listener;

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private registered:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$Listener;)V
    .locals 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 66
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->context:Landroid/content/Context;

    .line 67
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$Listener;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$Listener;

    .line 68
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->handler:Landroid/os/Handler;

    .line 69
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;

    invoke-direct {v0, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$1;)V

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->receiver:Landroid/content/BroadcastReceiver;

    .line 70
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->getExternalSurroundSoundGlobalSettingUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 73
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;

    .line 74
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-direct {v2, p0, p2, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;Landroid/os/Handler;Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 75
    :cond_1
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->externalSurroundSoundSettingObserver:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->onNewAudioCapabilities(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;)V

    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;)Landroid/content/Context;
    .locals 0

    .line 35
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->context:Landroid/content/Context;

    return-object p0
.end method

.method private onNewAudioCapabilities(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;)V
    .locals 1

    .line 124
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->registered:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 125
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    .line 126
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$Listener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$Listener;->onAudioCapabilitiesChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public register()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    .locals 5

    .line 87
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->registered:Z

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    return-object v0

    :cond_0
    const/4 v0, 0x1

    .line 90
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->registered:Z

    .line 91
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->externalSurroundSoundSettingObserver:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;

    if-eqz v0, :cond_1

    .line 92
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;->register()V

    .line 95
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 96
    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.media.action.HDMI_AUDIO_PLUG"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 97
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->context:Landroid/content/Context;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->receiver:Landroid/content/BroadcastReceiver;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->handler:Landroid/os/Handler;

    .line 98
    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    move-result-object v1

    .line 101
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->context:Landroid/content/Context;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->getCapabilities(Landroid/content/Context;Landroid/content/Intent;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    return-object v0
.end method

.method public unregister()V
    .locals 2

    .line 110
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->registered:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    .line 114
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->receiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    .line 115
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 117
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->externalSurroundSoundSettingObserver:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;

    if-eqz v0, :cond_2

    .line 118
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$ExternalSurroundSoundSettingObserver;->unregister()V

    :cond_2
    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->registered:Z

    return-void
.end method
