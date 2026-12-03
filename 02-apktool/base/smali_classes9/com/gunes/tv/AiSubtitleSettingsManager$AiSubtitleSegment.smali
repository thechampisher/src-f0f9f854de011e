.class public final Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;
.super Ljava/lang/Object;
.source "AiSubtitleSettingsManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AiSubtitleSettingsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AiSubtitleSegment"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0006H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0006H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000e\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
        "",
        "startMs",
        "",
        "endMs",
        "originalText",
        "",
        "translatedText",
        "<init>",
        "(JJLjava/lang/String;Ljava/lang/String;)V",
        "getStartMs",
        "()J",
        "getEndMs",
        "getOriginalText",
        "()Ljava/lang/String;",
        "getTranslatedText",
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
.field private final endMs:J

.field private final originalText:Ljava/lang/String;

.field private final startMs:J

.field private final translatedText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JJLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "originalText"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "translatedText"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput-wide p1, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    .line 173
    iput-wide p3, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    .line 174
    iput-object p5, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    .line 175
    iput-object p6, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;JJLjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget-object p5, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    :cond_2
    move-object v5, p5

    and-int/lit8 p1, p7, 0x8

    if-eqz p1, :cond_3

    iget-object p6, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    :cond_3
    move-object v0, p0

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->copy(JJLjava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    return-wide v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(JJLjava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;
    .locals 8

    const-string v0, "originalText"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "translatedText"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;-><init>(JJLjava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    iget-wide v3, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    iget-wide v5, p1, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    iget-wide v5, p1, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getEndMs()J
    .locals 2

    .line 173
    iget-wide v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    return-wide v0
.end method

.method public final getOriginalText()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    return-object v0
.end method

.method public final getStartMs()J
    .locals 2

    .line 172
    iget-wide v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    return-wide v0
.end method

.method public final getTranslatedText()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->startMs:J

    iget-wide v2, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->endMs:J

    iget-object v4, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->originalText:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->translatedText:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "AiSubtitleSegment(startMs="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", endMs="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", originalText="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", translatedText="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
