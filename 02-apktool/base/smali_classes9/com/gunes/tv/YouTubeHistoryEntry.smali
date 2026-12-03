.class public final Lcom/gunes/tv/YouTubeHistoryEntry;
.super Ljava/lang/Object;
.source "YouTubeLibraryManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u000e\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\r\u0008\u0087\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010 \u001a\u00020\u0003H\u00c6\u0003J\t\u0010!\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0007H\u00c6\u0003J\t\u0010#\u001a\u00020\u0007H\u00c6\u0003J\t\u0010$\u001a\u00020\nH\u00c6\u0003JE\u0010%\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010&\u001a\u00020\u001d2\u0008\u0010\'\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010(\u001a\u00020\u0019H\u00d6\u0001J\t\u0010)\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0016\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u000eR\u0011\u0010\u0018\u001a\u00020\u00198F\u00a2\u0006\u0006\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u001c\u001a\u00020\u001d8F\u00a2\u0006\u0006\u001a\u0004\u0008\u001c\u0010\u001e\u00a8\u0006*"
    }
    d2 = {
        "Lcom/gunes/tv/YouTubeHistoryEntry;",
        "",
        "videoId",
        "",
        "title",
        "channelName",
        "lastPositionSec",
        "",
        "durationSec",
        "updatedAt",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)V",
        "getVideoId",
        "()Ljava/lang/String;",
        "getTitle",
        "getChannelName",
        "getLastPositionSec",
        "()F",
        "getDurationSec",
        "getUpdatedAt",
        "()J",
        "thumbnailUrl",
        "getThumbnailUrl",
        "progressPercent",
        "",
        "getProgressPercent",
        "()I",
        "isInProgress",
        "",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final channelName:Ljava/lang/String;

.field private final durationSec:F

.field private final lastPositionSec:F

.field private final title:Ljava/lang/String;

.field private final updatedAt:J

.field private final videoId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)V
    .locals 1

    const-string/jumbo v0, "videoId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    .line 30
    iput p4, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    .line 31
    iput p5, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    .line 32
    iput-wide p6, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/YouTubeHistoryEntry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJILjava/lang/Object;)Lcom/gunes/tv/YouTubeHistoryEntry;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget p4, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    iget p5, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    :cond_4
    and-int/lit8 p8, p8, 0x20

    if-eqz p8, :cond_5

    iget-wide p6, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    :cond_5
    move-wide p8, p6

    move p6, p4

    move p7, p5

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/YouTubeHistoryEntry;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)Lcom/gunes/tv/YouTubeHistoryEntry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()F
    .locals 1

    iget v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    return v0
.end method

.method public final component5()F
    .locals 1

    iget v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    return v0
.end method

.method public final component6()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    return-wide v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)Lcom/gunes/tv/YouTubeHistoryEntry;
    .locals 9

    const-string/jumbo v0, "videoId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/YouTubeHistoryEntry;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move-wide v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/YouTubeHistoryEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFJ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/YouTubeHistoryEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/YouTubeHistoryEntry;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    iget v3, p1, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    iget v3, p1, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    iget-wide v5, p1, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getChannelName()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    return-object v0
.end method

.method public final getDurationSec()F
    .locals 1

    .line 31
    iget v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    return v0
.end method

.method public final getLastPositionSec()F
    .locals 1

    .line 30
    iget v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    return v0
.end method

.method public final getProgressPercent()I
    .locals 3

    .line 38
    iget v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    .line 39
    iget v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    div-float/2addr v1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr v1, v0

    float-to-int v0, v1

    const/16 v1, 0x64

    invoke-static {v0, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    return v0

    :cond_0
    return v2
.end method

.method public final getThumbnailUrl()Ljava/lang/String;
    .locals 3

    .line 35
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://i.ytimg.com/vi/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/mqdefault.jpg"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUpdatedAt()J
    .locals 2

    .line 32
    iget-wide v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    return-wide v0
.end method

.method public final getVideoId()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isInProgress()Z
    .locals 3

    .line 43
    iget v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    const/high16 v1, 0x40a00000    # 5.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_1

    iget v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-lez v2, :cond_0

    sub-float/2addr v1, v0

    const/high16 v0, 0x41a00000    # 20.0f

    cmpl-float v0, v1, v0

    if-lez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->videoId:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->channelName:Ljava/lang/String;

    iget v3, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->lastPositionSec:F

    iget v4, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->durationSec:F

    iget-wide v5, p0, Lcom/gunes/tv/YouTubeHistoryEntry;->updatedAt:J

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "YouTubeHistoryEntry(videoId="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", title="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", channelName="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lastPositionSec="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", durationSec="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", updatedAt="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
