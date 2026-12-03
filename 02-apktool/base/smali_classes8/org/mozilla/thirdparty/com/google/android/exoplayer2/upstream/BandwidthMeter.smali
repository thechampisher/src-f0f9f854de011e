.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
.super Ljava/lang/Object;
.source "BandwidthMeter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;
    }
.end annotation


# virtual methods
.method public abstract addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V
.end method

.method public abstract getBitrateEstimate()J
.end method

.method public abstract getTransferListener()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;
.end method

.method public abstract removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V
.end method
