.class public final Lcom/gunes/tv/SpeedTestState;
.super Ljava/lang/Object;
.source "SpeedTestManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u001c\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001Bc\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e\u0012\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010\u00a2\u0006\u0004\u0008\u0011\u0010\u0012J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\t\u0010#\u001a\u00020\u0005H\u00c6\u0003J\t\u0010$\u001a\u00020\u0005H\u00c6\u0003J\t\u0010%\u001a\u00020\u0008H\u00c6\u0003J\t\u0010&\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\'\u001a\u00020\u0008H\u00c6\u0003J\t\u0010(\u001a\u00020\u000cH\u00c6\u0003J\t\u0010)\u001a\u00020\u000eH\u00c6\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0010H\u00c6\u0003Je\u0010+\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00082\u0008\u0008\u0002\u0010\n\u001a\u00020\u00082\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u00c6\u0001J\u0013\u0010,\u001a\u00020-2\u0008\u0010.\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010/\u001a\u00020\u000cH\u00d6\u0001J\t\u00100\u001a\u00020\u0010H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0016R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0019R\u0011\u0010\n\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0019R\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001fR\u0013\u0010\u000f\u001a\u0004\u0018\u00010\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010!\u00a8\u00061"
    }
    d2 = {
        "Lcom/gunes/tv/SpeedTestState;",
        "",
        "stage",
        "Lcom/gunes/tv/SpeedTestStage;",
        "pingMs",
        "",
        "jitterMs",
        "currentSpeedMbps",
        "",
        "currentSpeedMbs",
        "peakSpeedMbps",
        "progressPercent",
        "",
        "verdict",
        "Lcom/gunes/tv/StreamQualityVerdict;",
        "errorMessage",
        "",
        "<init>",
        "(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;)V",
        "getStage",
        "()Lcom/gunes/tv/SpeedTestStage;",
        "getPingMs",
        "()J",
        "getJitterMs",
        "getCurrentSpeedMbps",
        "()D",
        "getCurrentSpeedMbs",
        "getPeakSpeedMbps",
        "getProgressPercent",
        "()I",
        "getVerdict",
        "()Lcom/gunes/tv/StreamQualityVerdict;",
        "getErrorMessage",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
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
.field private final currentSpeedMbps:D

.field private final currentSpeedMbs:D

.field private final errorMessage:Ljava/lang/String;

.field private final jitterMs:J

.field private final peakSpeedMbps:D

.field private final pingMs:J

.field private final progressPercent:I

.field private final stage:Lcom/gunes/tv/SpeedTestStage;

.field private final verdict:Lcom/gunes/tv/StreamQualityVerdict;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 17

    const/16 v15, 0x1ff

    const/16 v16, 0x0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v16}, Lcom/gunes/tv/SpeedTestState;-><init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "stage"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "verdict"

    invoke-static {p13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    .line 33
    iput-wide p2, p0, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    .line 34
    iput-wide p4, p0, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    .line 35
    iput-wide p6, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    .line 36
    iput-wide p8, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    .line 37
    iput-wide p10, p0, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    .line 38
    iput p12, p0, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    .line 39
    iput-object p13, p0, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    .line 40
    iput-object p14, p0, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 13

    move/from16 v0, p15

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 32
    sget-object p1, Lcom/gunes/tv/SpeedTestStage;->IDLE:Lcom/gunes/tv/SpeedTestStage;

    :cond_0
    and-int/lit8 v1, v0, 0x2

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_1

    move-wide v4, v2

    goto :goto_0

    :cond_1
    move-wide v4, p2

    :goto_0
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move-wide/from16 v2, p4

    :goto_1
    and-int/lit8 v1, v0, 0x8

    const-wide/16 v6, 0x0

    if-eqz v1, :cond_3

    move-wide v8, v6

    goto :goto_2

    :cond_3
    move-wide/from16 v8, p6

    :goto_2
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_4

    move-wide v10, v6

    goto :goto_3

    :cond_4
    move-wide/from16 v10, p8

    :goto_3
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move-wide/from16 v6, p10

    :goto_4
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_6

    const/4 v1, 0x0

    goto :goto_5

    :cond_6
    move/from16 v1, p12

    :goto_5
    and-int/lit16 v12, v0, 0x80

    if-eqz v12, :cond_7

    .line 39
    sget-object v12, Lcom/gunes/tv/StreamQualityVerdict;->GOOD:Lcom/gunes/tv/StreamQualityVerdict;

    goto :goto_6

    :cond_7
    move-object/from16 v12, p13

    :goto_6
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    move-object/from16 p16, v0

    goto :goto_7

    :cond_8
    move-object/from16 p16, p14

    :goto_7
    move-object p2, p0

    move-object/from16 p3, p1

    move/from16 p14, v1

    move-wide/from16 p6, v2

    move-wide/from16 p4, v4

    move-wide/from16 p12, v6

    move-wide/from16 p8, v8

    move-wide/from16 p10, v10

    move-object/from16 p15, v12

    .line 31
    invoke-direct/range {p2 .. p16}, Lcom/gunes/tv/SpeedTestState;-><init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/SpeedTestState;Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/SpeedTestState;
    .locals 14

    move/from16 v0, p15

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    iget-wide v2, p0, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    goto :goto_1

    :cond_1
    move-wide/from16 v2, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    iget-wide v4, p0, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    goto :goto_2

    :cond_2
    move-wide/from16 v4, p4

    :goto_2
    and-int/lit8 v6, v0, 0x8

    if-eqz v6, :cond_3

    iget-wide v6, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    goto :goto_3

    :cond_3
    move-wide/from16 v6, p6

    :goto_3
    and-int/lit8 v8, v0, 0x10

    if-eqz v8, :cond_4

    iget-wide v8, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    goto :goto_4

    :cond_4
    move-wide/from16 v8, p8

    :goto_4
    and-int/lit8 v10, v0, 0x20

    if-eqz v10, :cond_5

    iget-wide v10, p0, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    goto :goto_5

    :cond_5
    move-wide/from16 v10, p10

    :goto_5
    and-int/lit8 v12, v0, 0x40

    if-eqz v12, :cond_6

    iget v12, p0, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    goto :goto_6

    :cond_6
    move/from16 v12, p12

    :goto_6
    and-int/lit16 v13, v0, 0x80

    if-eqz v13, :cond_7

    iget-object v13, p0, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    goto :goto_7

    :cond_7
    move-object/from16 v13, p13

    :goto_7
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    move-object/from16 p15, v0

    goto :goto_8

    :cond_8
    move-object/from16 p15, p14

    :goto_8
    move-object p1, p0

    move-object/from16 p2, v1

    move-wide/from16 p3, v2

    move-wide/from16 p5, v4

    move-wide/from16 p7, v6

    move-wide/from16 p9, v8

    move-wide/from16 p11, v10

    move/from16 p13, v12

    move-object/from16 p14, v13

    invoke-virtual/range {p1 .. p15}, Lcom/gunes/tv/SpeedTestState;->copy(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;)Lcom/gunes/tv/SpeedTestState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/gunes/tv/SpeedTestStage;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    return-object v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    return-wide v0
.end method

.method public final component4()D
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    return-wide v0
.end method

.method public final component5()D
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    return-wide v0
.end method

.method public final component6()D
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    return-wide v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    return v0
.end method

.method public final component8()Lcom/gunes/tv/StreamQualityVerdict;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;)Lcom/gunes/tv/SpeedTestState;
    .locals 16

    const-string/jumbo v0, "stage"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "verdict"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/SpeedTestState;

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    move-wide/from16 v11, p10

    move/from16 v13, p12

    move-object/from16 v15, p14

    invoke-direct/range {v1 .. v15}, Lcom/gunes/tv/SpeedTestState;-><init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/SpeedTestState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/SpeedTestState;

    iget-object v1, p0, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    iget-object v3, p1, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    iget-wide v5, p1, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    iget-wide v5, p1, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    iget-wide v5, p1, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    iget-wide v5, p1, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    iget-wide v5, p1, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    iget v3, p1, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    iget-object v3, p1, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final getCurrentSpeedMbps()D
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    return-wide v0
.end method

.method public final getCurrentSpeedMbs()D
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    return-wide v0
.end method

.method public final getErrorMessage()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public final getJitterMs()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    return-wide v0
.end method

.method public final getPeakSpeedMbps()D
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    return-wide v0
.end method

.method public final getPingMs()J
    .locals 2

    .line 33
    iget-wide v0, p0, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    return-wide v0
.end method

.method public final getProgressPercent()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    return v0
.end method

.method public final getStage()Lcom/gunes/tv/SpeedTestStage;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    return-object v0
.end method

.method public final getVerdict()Lcom/gunes/tv/StreamQualityVerdict;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    invoke-virtual {v0}, Lcom/gunes/tv/SpeedTestStage;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    invoke-virtual {v1}, Lcom/gunes/tv/StreamQualityVerdict;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/SpeedTestState;->stage:Lcom/gunes/tv/SpeedTestStage;

    iget-wide v2, v0, Lcom/gunes/tv/SpeedTestState;->pingMs:J

    iget-wide v4, v0, Lcom/gunes/tv/SpeedTestState;->jitterMs:J

    iget-wide v6, v0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbps:D

    iget-wide v8, v0, Lcom/gunes/tv/SpeedTestState;->currentSpeedMbs:D

    iget-wide v10, v0, Lcom/gunes/tv/SpeedTestState;->peakSpeedMbps:D

    iget v12, v0, Lcom/gunes/tv/SpeedTestState;->progressPercent:I

    iget-object v13, v0, Lcom/gunes/tv/SpeedTestState;->verdict:Lcom/gunes/tv/StreamQualityVerdict;

    iget-object v14, v0, Lcom/gunes/tv/SpeedTestState;->errorMessage:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v0, "SpeedTestState(stage="

    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", pingMs="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", jitterMs="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", currentSpeedMbps="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", currentSpeedMbs="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", peakSpeedMbps="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", progressPercent="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", verdict="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", errorMessage="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
