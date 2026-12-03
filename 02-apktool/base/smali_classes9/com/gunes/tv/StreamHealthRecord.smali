.class public final Lcom/gunes/tv/StreamHealthRecord;
.super Ljava/lang/Object;
.source "ChannelStreamHealthManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u001c\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001BU\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\t\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\tH\u00c6\u0003J\t\u0010 \u001a\u00020\tH\u00c6\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0007H\u00c6\u0003J\t\u0010#\u001a\u00020\u0007H\u00c6\u0003J[\u0010$\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\t2\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00072\u0008\u0008\u0002\u0010\r\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010%\u001a\u00020&2\u0008\u0010\'\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010(\u001a\u00020\u0007H\u00d6\u0001J\t\u0010)\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0017R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0011R\u0011\u0010\u000c\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0015R\u0011\u0010\r\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0015\u00a8\u0006*"
    }
    d2 = {
        "Lcom/gunes/tv/StreamHealthRecord;",
        "",
        "url",
        "",
        "status",
        "Lcom/gunes/tv/StreamHealthStatus;",
        "httpCode",
        "",
        "latencyMs",
        "",
        "checkedAtElapsedMs",
        "errorDetail",
        "estimatedKbps",
        "rebufferPenalty",
        "<init>",
        "(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)V",
        "getUrl",
        "()Ljava/lang/String;",
        "getStatus",
        "()Lcom/gunes/tv/StreamHealthStatus;",
        "getHttpCode",
        "()I",
        "getLatencyMs",
        "()J",
        "getCheckedAtElapsedMs",
        "getErrorDetail",
        "getEstimatedKbps",
        "getRebufferPenalty",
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
.field private final checkedAtElapsedMs:J

.field private final errorDetail:Ljava/lang/String;

.field private final estimatedKbps:I

.field private final httpCode:I

.field private final latencyMs:J

.field private final rebufferPenalty:I

.field private final status:Lcom/gunes/tv/StreamHealthStatus;

.field private final url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)V
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "status"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    .line 44
    iput-object p2, p0, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    .line 45
    iput p3, p0, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    .line 46
    iput-wide p4, p0, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    .line 47
    iput-wide p6, p0, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    .line 48
    iput-object p8, p0, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    .line 49
    iput p9, p0, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    .line 50
    iput p10, p0, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p12, p11, 0x4

    const/4 v0, 0x0

    if-eqz p12, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p12, p11, 0x8

    if-eqz p12, :cond_1

    const-wide/16 p4, -0x1

    :cond_1
    and-int/lit8 p12, p11, 0x10

    if-eqz p12, :cond_2

    .line 47
    sget-object p6, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {p6}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide p6

    :cond_2
    and-int/lit8 p12, p11, 0x20

    if-eqz p12, :cond_3

    const/4 p8, 0x0

    :cond_3
    and-int/lit8 p12, p11, 0x40

    if-eqz p12, :cond_4

    const/4 p9, -0x1

    :cond_4
    and-int/lit16 p11, p11, 0x80

    if-eqz p11, :cond_5

    move p11, v0

    goto :goto_0

    :cond_5
    move p11, p10

    :goto_0
    move p10, p9

    move-object p9, p8

    move-wide p7, p6

    move-wide p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 42
    invoke-direct/range {p1 .. p11}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/StreamHealthRecord;Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILjava/lang/Object;)Lcom/gunes/tv/StreamHealthRecord;
    .locals 0

    and-int/lit8 p12, p11, 0x1

    if-eqz p12, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    :cond_0
    and-int/lit8 p12, p11, 0x2

    if-eqz p12, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    :cond_1
    and-int/lit8 p12, p11, 0x4

    if-eqz p12, :cond_2

    iget p3, p0, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    :cond_2
    and-int/lit8 p12, p11, 0x8

    if-eqz p12, :cond_3

    iget-wide p4, p0, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    :cond_3
    and-int/lit8 p12, p11, 0x10

    if-eqz p12, :cond_4

    iget-wide p6, p0, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    :cond_4
    and-int/lit8 p12, p11, 0x20

    if-eqz p12, :cond_5

    iget-object p8, p0, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    :cond_5
    and-int/lit8 p12, p11, 0x40

    if-eqz p12, :cond_6

    iget p9, p0, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    :cond_6
    and-int/lit16 p11, p11, 0x80

    if-eqz p11, :cond_7

    iget p10, p0, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    :cond_7
    move p11, p9

    move p12, p10

    move-object p10, p8

    move-wide p8, p6

    move-wide p6, p4

    move-object p4, p2

    move p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p12}, Lcom/gunes/tv/StreamHealthRecord;->copy(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Lcom/gunes/tv/StreamHealthStatus;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    return v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    return-wide v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    return-wide v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    return v0
.end method

.method public final copy(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)Lcom/gunes/tv/StreamHealthRecord;
    .locals 12

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "status"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/StreamHealthRecord;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v1 .. v11}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/StreamHealthRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v1, p0, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    iget-object v3, p1, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    iget v3, p1, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    iget-wide v5, p1, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    iget-wide v5, p1, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    iget v3, p1, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget v1, p0, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    iget p1, p1, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    if-eq v1, p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getCheckedAtElapsedMs()J
    .locals 2

    .line 47
    iget-wide v0, p0, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    return-wide v0
.end method

.method public final getErrorDetail()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    return-object v0
.end method

.method public final getEstimatedKbps()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    return v0
.end method

.method public final getHttpCode()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    return v0
.end method

.method public final getLatencyMs()J
    .locals 2

    .line 46
    iget-wide v0, p0, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    return-wide v0
.end method

.method public final getRebufferPenalty()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    return v0
.end method

.method public final getStatus()Lcom/gunes/tv/StreamHealthStatus;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthStatus;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 12

    iget-object v0, p0, Lcom/gunes/tv/StreamHealthRecord;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/StreamHealthRecord;->status:Lcom/gunes/tv/StreamHealthStatus;

    iget v2, p0, Lcom/gunes/tv/StreamHealthRecord;->httpCode:I

    iget-wide v3, p0, Lcom/gunes/tv/StreamHealthRecord;->latencyMs:J

    iget-wide v5, p0, Lcom/gunes/tv/StreamHealthRecord;->checkedAtElapsedMs:J

    iget-object v7, p0, Lcom/gunes/tv/StreamHealthRecord;->errorDetail:Ljava/lang/String;

    iget v8, p0, Lcom/gunes/tv/StreamHealthRecord;->estimatedKbps:I

    iget v9, p0, Lcom/gunes/tv/StreamHealthRecord;->rebufferPenalty:I

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "StreamHealthRecord(url="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", status="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", httpCode="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", latencyMs="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", checkedAtElapsedMs="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", errorDetail="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", estimatedKbps="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", rebufferPenalty="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
