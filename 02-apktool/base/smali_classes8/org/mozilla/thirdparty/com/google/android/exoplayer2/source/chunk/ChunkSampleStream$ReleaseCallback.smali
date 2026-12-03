.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;
.super Ljava/lang/Object;
.source "ChunkSampleStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ReleaseCallback"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onSampleStreamReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<",
            "TT;>;)V"
        }
    .end annotation
.end method
