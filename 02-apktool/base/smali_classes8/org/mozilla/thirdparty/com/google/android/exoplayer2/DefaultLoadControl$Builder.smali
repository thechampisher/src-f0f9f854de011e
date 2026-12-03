.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;
.super Ljava/lang/Object;
.source "DefaultLoadControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

.field private backBufferDurationMs:I

.field private bufferForPlaybackAfterRebufferMs:I

.field private bufferForPlaybackMs:I

.field private createDefaultLoadControlCalled:Z

.field private maxBufferMs:I

.field private minBufferAudioMs:I

.field private minBufferVideoMs:I

.field private prioritizeTimeOverSizeThresholds:Z

.field private retainBackBufferFromKeyframe:Z

.field private targetBufferBytes:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3a98

    .line 106
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->minBufferAudioMs:I

    const v0, 0xc350

    .line 107
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->minBufferVideoMs:I

    .line 108
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->maxBufferMs:I

    const/16 v0, 0x9c4

    .line 109
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    const/16 v0, 0x1388

    .line 110
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    const/4 v0, -0x1

    .line 111
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->targetBufferBytes:I

    const/4 v0, 0x1

    .line 112
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    const/4 v0, 0x0

    .line 113
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->backBufferDurationMs:I

    .line 114
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->retainBackBufferFromKeyframe:Z

    return-void
.end method


# virtual methods
.method public createDefaultLoadControl()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;
    .locals 14

    .line 218
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControlCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 219
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControlCalled:Z

    .line 220
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    if-nez v0, :cond_0

    .line 221
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    const/high16 v2, 0x10000

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;-><init>(ZI)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    .line 223
    :cond_0
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->minBufferAudioMs:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->minBufferVideoMs:I

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->maxBufferMs:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    iget v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->targetBufferBytes:I

    iget-boolean v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    iget v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->backBufferDurationMs:I

    iget-boolean v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->retainBackBufferFromKeyframe:Z

    invoke-direct/range {v3 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;IIIIIIZIZ)V

    return-object v3
.end method

.method public setAllocator(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;
    .locals 1

    .line 125
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControlCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 126
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    return-object p0
.end method

.method public setBackBuffer(IZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;
    .locals 3

    .line 209
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControlCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 210
    const-string v0, "backBufferDurationMs"

    const-string v1, "0"

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 211
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->backBufferDurationMs:I

    .line 212
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->retainBackBufferFromKeyframe:Z

    return-object p0
.end method

.method public setBufferDurationsMs(IIII)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;
    .locals 4

    .line 150
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControlCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    const/4 v0, 0x0

    .line 151
    const-string v1, "bufferForPlaybackMs"

    const-string v2, "0"

    invoke-static {p3, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v3, "bufferForPlaybackAfterRebufferMs"

    invoke-static {p4, v0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 154
    const-string v0, "minBufferMs"

    invoke-static {p1, p3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-static {p1, p4, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 160
    const-string v1, "maxBufferMs"

    invoke-static {p2, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 161
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->minBufferAudioMs:I

    .line 162
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->minBufferVideoMs:I

    .line 163
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->maxBufferMs:I

    .line 164
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    .line 165
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    return-object p0
.end method

.method public setPrioritizeTimeOverSizeThresholds(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;
    .locals 1

    .line 193
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControlCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 194
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    return-object p0
.end method

.method public setTargetBufferBytes(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;
    .locals 1

    .line 178
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControlCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 179
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->targetBufferBytes:I

    return-object p0
.end method
