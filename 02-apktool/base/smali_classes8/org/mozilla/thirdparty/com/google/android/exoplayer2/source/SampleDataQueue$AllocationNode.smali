.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
.super Ljava/lang/Object;
.source "SampleDataQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllocationNode"
.end annotation


# instance fields
.field public allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

.field public final endPosition:J

.field public next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

.field public final startPosition:J

.field public wasInitialized:Z


# direct methods
.method public constructor <init>(JI)V
    .locals 2

    .line 432
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 433
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    .line 434
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    return-void
.end method


# virtual methods
.method public clear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    .locals 2

    const/4 v0, 0x0

    .line 466
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    .line 467
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 468
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    return-object v1
.end method

.method public initialize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;)V
    .locals 0

    .line 444
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    .line 445
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    const/4 p1, 0x1

    .line 446
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->wasInitialized:Z

    return-void
.end method

.method public translateOffset(J)I
    .locals 2

    .line 457
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    sub-long/2addr p1, v0

    long-to-int p1, p1

    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    iget p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;->offset:I

    add-int/2addr p1, p2

    return p1
.end method
