.class final Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsVideoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HlsSegment"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0014\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\tH\u00c6\u0003J1\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u00072\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\tH\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;",
        "",
        "url",
        "",
        "durationSec",
        "",
        "hasDiscontinuity",
        "",
        "sequenceNumber",
        "",
        "<init>",
        "(Ljava/lang/String;DZI)V",
        "getUrl",
        "()Ljava/lang/String;",
        "getDurationSec",
        "()D",
        "getHasDiscontinuity",
        "()Z",
        "getSequenceNumber",
        "()I",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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

.field private final sequenceNumber:I

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;DZI)V
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    .line 140
    iput-wide p2, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    .line 141
    iput-boolean p4, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    .line 142
    iput p5, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;Ljava/lang/String;DZIILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-wide p2, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-boolean p4, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    :cond_2
    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_3

    iget p5, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    :cond_3
    move p6, p4

    move p7, p5

    move-wide p4, p2

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->copy(Ljava/lang/String;DZI)Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    return-wide v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    return v0
.end method

.method public final copy(Ljava/lang/String;DZI)Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;
    .locals 7

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;-><init>(Ljava/lang/String;DZI)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    iget-boolean v3, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    iget p1, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDurationSec()D
    .locals 2

    .line 140
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    return-wide v0
.end method

.method public final getHasDiscontinuity()Z
    .locals 1

    .line 141
    iget-boolean v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    return v0
.end method

.method public final getSequenceNumber()I
    .locals 1

    .line 142
    iget v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    return v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->url:Ljava/lang/String;

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->durationSec:D

    iget-boolean v3, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->hasDiscontinuity:Z

    iget v4, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->sequenceNumber:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "HlsSegment(url="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", durationSec="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", hasDiscontinuity="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", sequenceNumber="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
