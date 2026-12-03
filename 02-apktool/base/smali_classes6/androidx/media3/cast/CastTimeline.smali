.class final Landroidx/media3/cast/CastTimeline;
.super Landroidx/media3/common/Timeline;
.source "CastTimeline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/CastTimeline$ItemData;
    }
.end annotation


# static fields
.field public static final EMPTY_CAST_TIMELINE:Landroidx/media3/cast/CastTimeline;


# instance fields
.field private final defaultPositionsUs:[J

.field private final durationsUs:[J

.field private final ids:[I

.field private final idsToIndex:Landroid/util/SparseIntArray;

.field private final isLive:[Z

.field private final mediaItems:[Landroidx/media3/common/MediaItem;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 112
    new-instance v0, Landroidx/media3/cast/CastTimeline;

    const/4 v1, 0x0

    new-array v1, v1, [I

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    invoke-direct {v0, v1, v2}, Landroidx/media3/cast/CastTimeline;-><init>([ILandroid/util/SparseArray;)V

    sput-object v0, Landroidx/media3/cast/CastTimeline;->EMPTY_CAST_TIMELINE:Landroidx/media3/cast/CastTimeline;

    return-void
.end method

.method public constructor <init>([ILandroid/util/SparseArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Landroid/util/SparseArray<",
            "Landroidx/media3/cast/CastTimeline$ItemData;",
            ">;)V"
        }
    .end annotation

    .line 128
    invoke-direct {p0}, Landroidx/media3/common/Timeline;-><init>()V

    .line 129
    array-length v0, p1

    .line 130
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1, v0}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Landroidx/media3/cast/CastTimeline;->idsToIndex:Landroid/util/SparseIntArray;

    .line 131
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    .line 132
    new-array p1, v0, [J

    iput-object p1, p0, Landroidx/media3/cast/CastTimeline;->durationsUs:[J

    .line 133
    new-array p1, v0, [J

    iput-object p1, p0, Landroidx/media3/cast/CastTimeline;->defaultPositionsUs:[J

    .line 134
    new-array p1, v0, [Z

    iput-object p1, p0, Landroidx/media3/cast/CastTimeline;->isLive:[Z

    .line 135
    new-array p1, v0, [Landroidx/media3/common/MediaItem;

    iput-object p1, p0, Landroidx/media3/cast/CastTimeline;->mediaItems:[Landroidx/media3/common/MediaItem;

    const/4 p1, 0x0

    .line 136
    :goto_0
    iget-object v0, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    array-length v1, v0

    if-ge p1, v1, :cond_1

    .line 137
    aget v0, v0, p1

    .line 138
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->idsToIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 139
    sget-object v1, Landroidx/media3/cast/CastTimeline$ItemData;->EMPTY:Landroidx/media3/cast/CastTimeline$ItemData;

    invoke-virtual {p2, v0, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/cast/CastTimeline$ItemData;

    .line 140
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->mediaItems:[Landroidx/media3/common/MediaItem;

    iget-object v2, v0, Landroidx/media3/cast/CastTimeline$ItemData;->mediaItem:Landroidx/media3/common/MediaItem;

    aput-object v2, v1, p1

    .line 141
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->durationsUs:[J

    iget-wide v2, v0, Landroidx/media3/cast/CastTimeline$ItemData;->durationUs:J

    aput-wide v2, v1, p1

    .line 142
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->defaultPositionsUs:[J

    iget-wide v2, v0, Landroidx/media3/cast/CastTimeline$ItemData;->defaultPositionUs:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    const-wide/16 v2, 0x0

    goto :goto_1

    :cond_0
    iget-wide v2, v0, Landroidx/media3/cast/CastTimeline$ItemData;->defaultPositionUs:J

    :goto_1
    aput-wide v2, v1, p1

    .line 143
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->isLive:[Z

    iget-boolean v0, v0, Landroidx/media3/cast/CastTimeline$ItemData;->isLive:Z

    aput-boolean v0, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 209
    :cond_0
    instance-of v1, p1, Landroidx/media3/cast/CastTimeline;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 212
    :cond_1
    check-cast p1, Landroidx/media3/cast/CastTimeline;

    .line 213
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    iget-object v3, p1, Landroidx/media3/cast/CastTimeline;->ids:[I

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->durationsUs:[J

    iget-object v3, p1, Landroidx/media3/cast/CastTimeline;->durationsUs:[J

    .line 214
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->defaultPositionsUs:[J

    iget-object v3, p1, Landroidx/media3/cast/CastTimeline;->defaultPositionsUs:[J

    .line 215
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->isLive:[Z

    iget-object p1, p1, Landroidx/media3/cast/CastTimeline;->isLive:[Z

    .line 216
    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([Z[Z)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getIndexOfPeriod(Ljava/lang/Object;)I
    .locals 2

    .line 195
    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/cast/CastTimeline;->idsToIndex:Landroid/util/SparseIntArray;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    return p1

    :cond_0
    return v1
.end method

.method public getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;
    .locals 10

    .line 182
    iget-object p3, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    aget p3, p3, p1

    .line 184
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 185
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object p3, p0, Landroidx/media3/cast/CastTimeline;->durationsUs:[J

    aget-wide v4, p3, p1

    sget-object v8, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    const/4 v9, 0x0

    const-wide/16 v6, 0x0

    move v3, p1

    move-object v0, p2

    .line 183
    invoke-virtual/range {v0 .. v9}, Landroidx/media3/common/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJLandroidx/media3/common/AdPlaybackState;Z)Landroidx/media3/common/Timeline$Period;

    move-result-object p1

    return-object p1
.end method

.method public getPeriodCount()I
    .locals 1

    .line 177
    iget-object v0, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    array-length v0, v0

    return v0
.end method

.method public getUidOfPeriod(I)Ljava/lang/Integer;
    .locals 1

    .line 200
    iget-object v0, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    aget p1, v0, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getUidOfPeriod(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 29
    invoke-virtual {p0, p1}, Landroidx/media3/cast/CastTimeline;->getUidOfPeriod(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getWindow(ILandroidx/media3/common/Timeline$Window;J)Landroidx/media3/common/Timeline$Window;
    .locals 23

    move-object/from16 v0, p0

    .line 156
    iget-object v1, v0, Landroidx/media3/cast/CastTimeline;->durationsUs:[J

    aget-wide v17, v1, p1

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v17, v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move v13, v1

    .line 158
    iget-object v1, v0, Landroidx/media3/cast/CastTimeline;->ids:[I

    aget v1, v1, p1

    .line 159
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v1, v0, Landroidx/media3/cast/CastTimeline;->mediaItems:[Landroidx/media3/common/MediaItem;

    aget-object v4, v1, p1

    xor-int/lit8 v12, v13, 0x1

    .line 167
    iget-object v1, v0, Landroidx/media3/cast/CastTimeline;->isLive:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_1

    iget-object v1, v4, Landroidx/media3/common/MediaItem;->liveConfiguration:Landroidx/media3/common/MediaItem$LiveConfiguration;

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    move-object v14, v1

    iget-object v1, v0, Landroidx/media3/cast/CastTimeline;->defaultPositionsUs:[J

    aget-wide v15, v1, p1

    const-wide/16 v21, 0x0

    const/4 v5, 0x0

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    move/from16 v20, p1

    move/from16 v19, p1

    move-object/from16 v2, p2

    .line 158
    invoke-virtual/range {v2 .. v22}, Landroidx/media3/common/Timeline$Window;->set(Ljava/lang/Object;Landroidx/media3/common/MediaItem;Ljava/lang/Object;JJJZZLandroidx/media3/common/MediaItem$LiveConfiguration;JJIIJ)Landroidx/media3/common/Timeline$Window;

    move-result-object v1

    return-object v1
.end method

.method public getWindowCount()I
    .locals 1

    .line 151
    iget-object v0, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    array-length v0, v0

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 221
    iget-object v0, p0, Landroidx/media3/cast/CastTimeline;->ids:[I

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 222
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->durationsUs:[J

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 223
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->defaultPositionsUs:[J

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 224
    iget-object v1, p0, Landroidx/media3/cast/CastTimeline;->isLive:[Z

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method
