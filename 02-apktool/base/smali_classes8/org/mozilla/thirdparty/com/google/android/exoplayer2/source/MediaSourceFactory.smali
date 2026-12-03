.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;
.super Ljava/lang/Object;
.source "MediaSourceFactory.java"


# virtual methods
.method public abstract createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
.end method

.method public abstract getSupportedTypes()[I
.end method

.method public abstract setDrmSessionManager(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;"
        }
    .end annotation
.end method

.method public setStreamKeys(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;"
        }
    .end annotation

    return-object p0
.end method
