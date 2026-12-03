.class final Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsVideoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WrittenSegmentRecord"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0008H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00082\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
        "",
        "offset",
        "",
        "length",
        "durationSec",
        "",
        "hasDiscontinuity",
        "",
        "<init>",
        "(JJDZ)V",
        "getOffset",
        "()J",
        "getLength",
        "getDurationSec",
        "()D",
        "getHasDiscontinuity",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final durationSec:D

.field private final hasDiscontinuity:Z

.field private final length:J

.field private final offset:J


# direct methods
.method public constructor <init>(JJDZ)V
    .locals 0

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    iput-wide p1, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    .line 147
    iput-wide p3, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    .line 148
    iput-wide p5, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    .line 149
    iput-boolean p7, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;JJDZILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;
    .locals 8

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p8, 0x4

    if-eqz p1, :cond_2

    iget-wide p5, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    :cond_2
    move-wide v5, p5

    and-int/lit8 p1, p8, 0x8

    if-eqz p1, :cond_3

    iget-boolean p7, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    :cond_3
    move-object v0, p0

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->copy(JJDZ)Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    return-wide v0
.end method

.method public final component3()D
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    return-wide v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    return v0
.end method

.method public final copy(JJDZ)Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;
    .locals 8

    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    move v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;-><init>(JJDZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    iget-boolean p1, p1, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDurationSec()D
    .locals 2

    .line 148
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    return-wide v0
.end method

.method public final getHasDiscontinuity()Z
    .locals 1

    .line 149
    iget-boolean v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    return v0
.end method

.method public final getLength()J
    .locals 2

    .line 147
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    return-wide v0
.end method

.method public final getOffset()J
    .locals 2

    .line 146
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->offset:J

    iget-wide v2, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->length:J

    iget-wide v4, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->durationSec:D

    iget-boolean v6, p0, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->hasDiscontinuity:Z

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "WrittenSegmentRecord(offset="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", length="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", durationSec="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", hasDiscontinuity="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
