.class final Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;
.super Ljava/lang/Object;
.source "SeekThumbnailProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SeekThumbnailProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ThumbnailCue"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u001d\u0008\u0082\u0008\u0018\u00002\u00020\u0001BQ\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0006H\u00c6\u0003J\t\u0010 \u001a\u00020\u0008H\u00c6\u0003J\t\u0010!\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0008H\u00c6\u0003J\t\u0010#\u001a\u00020\u0008H\u00c6\u0003J\t\u0010$\u001a\u00020\rH\u00c6\u0003JY\u0010%\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00082\u0008\u0008\u0002\u0010\n\u001a\u00020\u00082\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00082\u0008\u0008\u0002\u0010\u000c\u001a\u00020\rH\u00c6\u0001J\u0013\u0010&\u001a\u00020\r2\u0008\u0010\'\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010(\u001a\u00020\u0008H\u00d6\u0001J\t\u0010)\u001a\u00020\u0006H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0016R\u0011\u0010\n\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0016R\u0011\u0010\u000b\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0016R\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u001aR\u0011\u0010\u001b\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u001c\u0010\u0014\u00a8\u0006*"
    }
    d2 = {
        "Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;",
        "",
        "startMs",
        "",
        "endMs",
        "imageUrl",
        "",
        "cropX",
        "",
        "cropY",
        "cropW",
        "cropH",
        "isSpriteSheet",
        "",
        "<init>",
        "(JJLjava/lang/String;IIIIZ)V",
        "getStartMs",
        "()J",
        "getEndMs",
        "getImageUrl",
        "()Ljava/lang/String;",
        "getCropX",
        "()I",
        "getCropY",
        "getCropW",
        "getCropH",
        "()Z",
        "cacheKey",
        "getCacheKey",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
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
.field private final cropH:I

.field private final cropW:I

.field private final cropX:I

.field private final cropY:I

.field private final endMs:J

.field private final imageUrl:Ljava/lang/String;

.field private final isSpriteSheet:Z

.field private final startMs:J


# direct methods
.method public constructor <init>(JJLjava/lang/String;IIIIZ)V
    .locals 1

    const-string v0, "imageUrl"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-wide p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    .line 117
    iput-wide p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    .line 118
    iput-object p5, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    .line 119
    iput p6, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    .line 120
    iput p7, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    .line 121
    iput p8, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    .line 122
    iput p9, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    .line 123
    iput-boolean p10, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    return-void
.end method

.method public synthetic constructor <init>(JJLjava/lang/String;IIIIZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p12, p11, 0x8

    const/4 v0, 0x0

    if-eqz p12, :cond_0

    move p6, v0

    :cond_0
    and-int/lit8 p12, p11, 0x10

    if-eqz p12, :cond_1

    move p7, v0

    :cond_1
    and-int/lit8 p12, p11, 0x20

    if-eqz p12, :cond_2

    move p8, v0

    :cond_2
    and-int/lit8 p12, p11, 0x40

    if-eqz p12, :cond_3

    move p9, v0

    :cond_3
    and-int/lit16 p11, p11, 0x80

    if-eqz p11, :cond_4

    move p11, v0

    goto :goto_0

    :cond_4
    move p11, p10

    :goto_0
    move p10, p9

    move p9, p8

    move p8, p7

    move p7, p6

    move-object p6, p5

    move-wide p4, p3

    move-wide p2, p1

    move-object p1, p0

    .line 115
    invoke-direct/range {p1 .. p11}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;-><init>(JJLjava/lang/String;IIIIZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;JJLjava/lang/String;IIIIZILjava/lang/Object;)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;
    .locals 11

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, v0, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, v0, 0x4

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    move-object v5, p1

    goto :goto_0

    :cond_2
    move-object/from16 v5, p5

    :goto_0
    and-int/lit8 p1, v0, 0x8

    if-eqz p1, :cond_3

    iget p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    move v6, p1

    goto :goto_1

    :cond_3
    move/from16 v6, p6

    :goto_1
    and-int/lit8 p1, v0, 0x10

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    move v7, p1

    goto :goto_2

    :cond_4
    move/from16 v7, p7

    :goto_2
    and-int/lit8 p1, v0, 0x20

    if-eqz p1, :cond_5

    iget p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    move v8, p1

    goto :goto_3

    :cond_5
    move/from16 v8, p8

    :goto_3
    and-int/lit8 p1, v0, 0x40

    if-eqz p1, :cond_6

    iget p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    move v9, p1

    goto :goto_4

    :cond_6
    move/from16 v9, p9

    :goto_4
    and-int/lit16 p1, v0, 0x80

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    move v10, p1

    goto :goto_5

    :cond_7
    move/from16 v10, p10

    :goto_5
    move-object v0, p0

    invoke-virtual/range {v0 .. v10}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->copy(JJLjava/lang/String;IIIIZ)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    return-wide v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    return v0
.end method

.method public final component8()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    return v0
.end method

.method public final copy(JJLjava/lang/String;IIIIZ)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;
    .locals 12

    const-string v0, "imageUrl"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    move-wide v2, p1

    move-wide v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v1 .. v11}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;-><init>(JJLjava/lang/String;IIIIZ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    iget-wide v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    iget-wide v5, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    iget-wide v5, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    iget v3, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    iget v3, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    iget v3, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    iget v3, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    iget-boolean p1, p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    if-eq v1, p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getCacheKey()Ljava/lang/String;
    .locals 6

    .line 126
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    iget v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    iget v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    iget v4, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getCropH()I
    .locals 1

    .line 122
    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    return v0
.end method

.method public final getCropW()I
    .locals 1

    .line 121
    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    return v0
.end method

.method public final getCropX()I
    .locals 1

    .line 119
    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    return v0
.end method

.method public final getCropY()I
    .locals 1

    .line 120
    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    return v0
.end method

.method public final getEndMs()J
    .locals 2

    .line 117
    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    return-wide v0
.end method

.method public final getImageUrl()Ljava/lang/String;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getStartMs()J
    .locals 2

    .line 116
    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isSpriteSheet()Z
    .locals 1

    .line 123
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 12

    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->startMs:J

    iget-wide v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->endMs:J

    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->imageUrl:Ljava/lang/String;

    iget v5, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropX:I

    iget v6, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropY:I

    iget v7, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropW:I

    iget v8, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->cropH:I

    iget-boolean v9, p0, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet:Z

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ThumbnailCue(startMs="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", endMs="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", imageUrl="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", cropX="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", cropY="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", cropW="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", cropH="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isSpriteSheet="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
