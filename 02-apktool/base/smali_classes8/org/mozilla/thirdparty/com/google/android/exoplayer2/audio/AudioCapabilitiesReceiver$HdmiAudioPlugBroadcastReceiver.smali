.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AudioCapabilitiesReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HdmiAudioPlugBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$1;)V
    .locals 0

    .line 130
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 134
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;->isInitialStickyBroadcast()Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver$HdmiAudioPlugBroadcastReceiver;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;

    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->getCapabilities(Landroid/content/Context;Landroid/content/Intent;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilitiesReceiver;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;)V

    :cond_0
    return-void
.end method
