.class final Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsVideoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PlaylistDownloadResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J7\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000c\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
        "",
        "initOffset",
        "",
        "initLength",
        "segments",
        "",
        "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
        "totalBytesWritten",
        "<init>",
        "(JJLjava/util/List;J)V",
        "getInitOffset",
        "()J",
        "getInitLength",
        "getSegments",
        "()Ljava/util/List;",
        "getTotalBytesWritten",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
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
.field private final initLength:J

.field private final initOffset:J

.field private final segments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final totalBytesWritten:J


# direct methods
.method public constructor <init>(JJLjava/util/List;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
            ">;J)V"
        }
    .end annotation

    const-string/jumbo v0, "segments"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-wide p1, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    .line 154
    iput-wide p3, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    .line 155
    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    .line 156
    iput-wide p6, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;JJLjava/util/List;JILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;
    .locals 8

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p8, 0x4

    if-eqz p1, :cond_2

    iget-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    :cond_2
    move-object v5, p5

    and-int/lit8 p1, p8, 0x8

    if-eqz p1, :cond_3

    iget-wide p6, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    :cond_3
    move-object v0, p0

    move-wide v6, p6

    invoke-virtual/range {v0 .. v7}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->copy(JJLjava/util/List;J)Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    return-wide v0
.end method

.method public final component3()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    return-object v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    return-wide v0
.end method

.method public final copy(JJLjava/util/List;J)Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
            ">;J)",
            "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;"
        }
    .end annotation

    const-string/jumbo v0, "segments"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move-wide v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;-><init>(JJLjava/util/List;J)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getInitLength()J
    .locals 2

    .line 154
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    return-wide v0
.end method

.method public final getInitOffset()J
    .locals 2

    .line 153
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    return-wide v0
.end method

.method public final getSegments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
            ">;"
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    return-object v0
.end method

.method public final getTotalBytesWritten()J
    .locals 2

    .line 156
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initOffset:J

    iget-wide v2, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->initLength:J

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->segments:Ljava/util/List;

    iget-wide v5, p0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->totalBytesWritten:J

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "PlaylistDownloadResult(initOffset="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", initLength="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", segments="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", totalBytesWritten="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
