.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;
.super Ljava/lang/Object;
.source "AdsLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$EventListener;
    }
.end annotation


# virtual methods
.method public abstract handlePrepareError(IILjava/io/IOException;)V
.end method

.method public abstract release()V
.end method

.method public abstract setPlayer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;)V
.end method

.method public varargs abstract setSupportedContentTypes([I)V
.end method

.method public abstract start(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;)V
.end method

.method public abstract stop()V
.end method
