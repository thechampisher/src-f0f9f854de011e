.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
.super Ljava/lang/Object;
.source "Allocator.java"


# virtual methods
.method public abstract allocate()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;
.end method

.method public abstract getIndividualAllocationLength()I
.end method

.method public abstract getTotalBytesAllocated()I
.end method

.method public abstract release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;)V
.end method

.method public abstract release([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;)V
.end method

.method public abstract trim()V
.end method
