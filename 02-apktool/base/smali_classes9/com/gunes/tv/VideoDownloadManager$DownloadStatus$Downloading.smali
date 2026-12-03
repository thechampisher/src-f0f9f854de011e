.class public final Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;
.super Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;
.source "VideoDownloadManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Downloading"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0008\u0087\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0005H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000e\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;",
        "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;",
        "title",
        "",
        "percent",
        "",
        "speedText",
        "currentSegment",
        "totalSegments",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;II)V",
        "getTitle",
        "()Ljava/lang/String;",
        "getPercent",
        "()I",
        "getSpeedText",
        "getCurrentSegment",
        "getTotalSegments",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final currentSegment:I

.field private final percent:I

.field private final speedText:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final totalSegments:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;II)V
    .locals 1

    const-string/jumbo v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "speedText"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, v0}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 89
    iput-object p1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    .line 90
    iput p2, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    .line 91
    iput-object p3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    .line 92
    iput p4, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    .line 93
    iput p5, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Ljava/lang/String;ILjava/lang/String;IIILjava/lang/Object;)Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget p4, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget p5, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    :cond_4
    move p6, p4

    move p7, p5

    move p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->copy(Ljava/lang/String;ILjava/lang/String;II)Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    return v0
.end method

.method public final copy(Ljava/lang/String;ILjava/lang/String;II)Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;
    .locals 7

    const-string/jumbo v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "speedText"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    iget v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    iget v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    iget p1, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    if-eq v1, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCurrentSegment()I
    .locals 1

    .line 92
    iget v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    return v0
.end method

.method public final getPercent()I
    .locals 1

    .line 90
    iget v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    return v0
.end method

.method public final getSpeedText()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getTotalSegments()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->title:Ljava/lang/String;

    iget v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->percent:I

    iget-object v2, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->speedText:Ljava/lang/String;

    iget v3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->currentSegment:I

    iget v4, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->totalSegments:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Downloading(title="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", percent="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", speedText="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", currentSegment="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", totalSegments="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
