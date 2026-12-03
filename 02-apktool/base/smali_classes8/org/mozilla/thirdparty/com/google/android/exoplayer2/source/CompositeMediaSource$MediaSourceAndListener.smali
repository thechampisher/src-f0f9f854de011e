.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
.super Ljava/lang/Object;
.source "CompositeMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MediaSourceAndListener"
.end annotation


# instance fields
.field public final caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

.field public final eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;

.field public final mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V
    .locals 0

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 212
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

    .line 213
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;

    return-void
.end method
