.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
.super Ljava/lang/Object;
.source "ShuffleOrder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder$UnshuffledShuffleOrder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder$DefaultShuffleOrder;
    }
.end annotation


# virtual methods
.method public abstract cloneAndClear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
.end method

.method public abstract cloneAndInsert(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
.end method

.method public abstract cloneAndRemove(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
.end method

.method public abstract getFirstIndex()I
.end method

.method public abstract getLastIndex()I
.end method

.method public abstract getLength()I
.end method

.method public abstract getNextIndex(I)I
.end method

.method public abstract getPreviousIndex(I)I
.end method
