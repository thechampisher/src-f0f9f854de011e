.class public final Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;
.super Ljava/lang/Object;
.source "VodLookAheadSubtitleEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CapturedAudioChunk"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0017\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0006H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
        "",
        "startMs",
        "",
        "durationMs",
        "pcm16Mono",
        "",
        "<init>",
        "(JJ[S)V",
        "getStartMs",
        "()J",
        "getDurationMs",
        "getPcm16Mono",
        "()[S",
        "component1",
        "component2",
        "component3",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final durationMs:J

.field private final pcm16Mono:[S

.field private final startMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JJ[S)V
    .locals 1

    const-string v0, "pcm16Mono"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    .line 101
    iput-wide p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    .line 102
    iput-object p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;JJ[SILjava/lang/Object;)Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_2

    iget-object p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    :cond_2
    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->copy(JJ[S)Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    return-wide v0
.end method

.method public final component3()[S
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    return-object v0
.end method

.method public final copy(JJ[S)Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;
    .locals 7

    const-string v0, "pcm16Mono"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;-><init>(JJ[S)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-wide v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    iget-wide v5, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    iget-wide v5, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    iget-object p1, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDurationMs()J
    .locals 2

    .line 101
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    return-wide v0
.end method

.method public final getPcm16Mono()[S
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    return-object v0
.end method

.method public final getStartMs()J
    .locals 2

    .line 100
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([S)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->startMs:J

    iget-wide v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->durationMs:J

    iget-object v4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->pcm16Mono:[S

    invoke-static {v4}, Ljava/util/Arrays;->toString([S)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "CapturedAudioChunk(startMs="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", durationMs="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", pcm16Mono="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
