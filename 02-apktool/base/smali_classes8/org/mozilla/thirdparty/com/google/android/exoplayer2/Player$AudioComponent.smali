.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$AudioComponent;
.super Ljava/lang/Object;
.source "Player.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AudioComponent"
.end annotation


# virtual methods
.method public abstract addAudioListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;)V
.end method

.method public abstract clearAuxEffectInfo()V
.end method

.method public abstract getAudioAttributes()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
.end method

.method public abstract getAudioSessionId()I
.end method

.method public abstract getVolume()F
.end method

.method public abstract removeAudioListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;)V
.end method

.method public abstract setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;Z)V
.end method

.method public abstract setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V
.end method

.method public abstract setVolume(F)V
.end method
