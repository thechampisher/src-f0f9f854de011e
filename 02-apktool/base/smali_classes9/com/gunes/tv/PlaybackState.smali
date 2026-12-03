.class public final Lcom/gunes/tv/PlaybackState;
.super Ljava/lang/Object;
.source "Database.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0017\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001BA\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0013J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0005H\u00c6\u0003JN\u0010\u001d\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u001eJ\u0013\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\"\u001a\u00020\u0008H\u00d6\u0001J\t\u0010#\u001a\u00020\u0003H\u00d6\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0016\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0016\u0010\u0006\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u001a\u0010\u0007\u001a\u0004\u0018\u00010\u00088\u0006X\u0087\u0004\u00a2\u0006\n\n\u0002\u0010\u0014\u001a\u0004\u0008\u0012\u0010\u0013R\u0018\u0010\t\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u000eR\u0016\u0010\n\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0010\u00a8\u0006$"
    }
    d2 = {
        "Lcom/gunes/tv/PlaybackState;",
        "",
        "streamId",
        "",
        "lastPositionMs",
        "",
        "durationMs",
        "episodeNumber",
        "",
        "episodeTitle",
        "lastUpdated",
        "<init>",
        "(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)V",
        "getStreamId",
        "()Ljava/lang/String;",
        "getLastPositionMs",
        "()J",
        "getDurationMs",
        "getEpisodeNumber",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getEpisodeTitle",
        "getLastUpdated",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)Lcom/gunes/tv/PlaybackState;",
        "equals",
        "",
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
.field private final durationMs:J

.field private final episodeNumber:Ljava/lang/Integer;

.field private final episodeTitle:Ljava/lang/String;

.field private final lastPositionMs:J

.field private final lastUpdated:J

.field private final streamId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)V
    .locals 1

    const-string/jumbo v0, "streamId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    iput-object p1, p0, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    .line 139
    iput-wide p2, p0, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    .line 141
    iput-wide p4, p0, Lcom/gunes/tv/PlaybackState;->durationMs:J

    .line 143
    iput-object p6, p0, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    .line 145
    iput-object p7, p0, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    .line 147
    iput-wide p8, p0, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p11, p10, 0x8

    const/4 v0, 0x0

    if-eqz p11, :cond_0

    move-object p6, v0

    :cond_0
    and-int/lit8 p11, p10, 0x10

    if-eqz p11, :cond_1

    move-object p7, v0

    :cond_1
    and-int/lit8 p10, p10, 0x20

    if-eqz p10, :cond_2

    .line 148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p8

    :cond_2
    move-wide p9, p8

    move-object p8, p7

    move-object p7, p6

    move-wide p5, p4

    move-wide p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 135
    invoke-direct/range {p1 .. p10}, Lcom/gunes/tv/PlaybackState;-><init>(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/PlaybackState;Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;JILjava/lang/Object;)Lcom/gunes/tv/PlaybackState;
    .locals 0

    and-int/lit8 p11, p10, 0x1

    if-eqz p11, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    :cond_0
    and-int/lit8 p11, p10, 0x2

    if-eqz p11, :cond_1

    iget-wide p2, p0, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    :cond_1
    and-int/lit8 p11, p10, 0x4

    if-eqz p11, :cond_2

    iget-wide p4, p0, Lcom/gunes/tv/PlaybackState;->durationMs:J

    :cond_2
    and-int/lit8 p11, p10, 0x8

    if-eqz p11, :cond_3

    iget-object p6, p0, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    :cond_3
    and-int/lit8 p11, p10, 0x10

    if-eqz p11, :cond_4

    iget-object p7, p0, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    :cond_4
    and-int/lit8 p10, p10, 0x20

    if-eqz p10, :cond_5

    iget-wide p8, p0, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    :cond_5
    move-wide p10, p8

    move-object p8, p6

    move-object p9, p7

    move-wide p6, p4

    move-wide p4, p2

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p11}, Lcom/gunes/tv/PlaybackState;->copy(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)Lcom/gunes/tv/PlaybackState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackState;->durationMs:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    return-wide v0
.end method

.method public final copy(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)Lcom/gunes/tv/PlaybackState;
    .locals 11

    const-string/jumbo v0, "streamId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/PlaybackState;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-wide/from16 v9, p8

    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/PlaybackState;-><init>(Ljava/lang/String;JJLjava/lang/Integer;Ljava/lang/String;J)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/PlaybackState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/PlaybackState;

    iget-object v1, p0, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackState;->durationMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackState;->durationMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getDurationMs()J
    .locals 2

    .line 142
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackState;->durationMs:J

    return-wide v0
.end method

.method public final getEpisodeNumber()Ljava/lang/Integer;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getEpisodeTitle()Ljava/lang/String;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastPositionMs()J
    .locals 2

    .line 140
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    return-wide v0
.end method

.method public final getLastUpdated()J
    .locals 2

    .line 148
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    return-wide v0
.end method

.method public final getStreamId()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackState;->durationMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 11

    iget-object v0, p0, Lcom/gunes/tv/PlaybackState;->streamId:Ljava/lang/String;

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackState;->lastPositionMs:J

    iget-wide v3, p0, Lcom/gunes/tv/PlaybackState;->durationMs:J

    iget-object v5, p0, Lcom/gunes/tv/PlaybackState;->episodeNumber:Ljava/lang/Integer;

    iget-object v6, p0, Lcom/gunes/tv/PlaybackState;->episodeTitle:Ljava/lang/String;

    iget-wide v7, p0, Lcom/gunes/tv/PlaybackState;->lastUpdated:J

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "PlaybackState(streamId="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lastPositionMs="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", durationMs="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", episodeNumber="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", episodeTitle="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lastUpdated="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
