.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
.super Ljava/lang/Object;
.source "ExoPlayer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    }
.end annotation


# virtual methods
.method public abstract createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
.end method

.method public abstract getPlaybackLooper()Landroid/os/Looper;
.end method

.method public abstract getSeekParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
.end method

.method public abstract prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
.end method

.method public abstract prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V
.end method

.method public abstract retry()V
.end method

.method public abstract setForegroundMode(Z)V
.end method

.method public abstract setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V
.end method
