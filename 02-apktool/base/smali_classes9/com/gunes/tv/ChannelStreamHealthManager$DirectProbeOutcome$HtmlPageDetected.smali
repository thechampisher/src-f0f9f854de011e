.class public final Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;
.super Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;
.source "ChannelStreamHealthManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HtmlPageDetected"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;",
        "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;",
        "httpCode",
        "",
        "latencyMs",
        "",
        "<init>",
        "(IJ)V",
        "getHttpCode",
        "()I",
        "getLatencyMs",
        "()J",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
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
.field public static final $stable:I


# instance fields
.field private final httpCode:I

.field private final latencyMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IJ)V
    .locals 1

    const/4 v0, 0x0

    .line 1146
    invoke-direct {p0, v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    iput-wide p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;IJILjava/lang/Object;)Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    iget-wide p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->copy(IJ)Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    return v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    return-wide v0
.end method

.method public final copy(IJ)Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;
    .locals 1

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-direct {v0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;-><init>(IJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    iget v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    iget v3, p1, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    iget-wide v5, p1, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getHttpCode()I
    .locals 1

    .line 1146
    iget v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    return v0
.end method

.method public final getLatencyMs()J
    .locals 2

    .line 1146
    iget-wide v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->httpCode:I

    iget-wide v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->latencyMs:J

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "HtmlPageDetected(httpCode="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", latencyMs="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
