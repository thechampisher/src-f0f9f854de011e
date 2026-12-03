.class public final Lcom/gunes/tv/QualityAssessment;
.super Ljava/lang/Object;
.source "LiveStreamQualityMonitor.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u0007\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\tH\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u000cH\u00c6\u0003JE\u0010 \u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000cH\u00c6\u0001J\u0013\u0010!\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010$\u001a\u00020\u0007H\u00d6\u0001J\t\u0010%\u001a\u00020\u000cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\n\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0014R\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u0006&"
    }
    d2 = {
        "Lcom/gunes/tv/QualityAssessment;",
        "",
        "verdict",
        "Lcom/gunes/tv/QualityVerdict;",
        "ongoingBufferingMs",
        "",
        "rebufferCountInWindow",
        "",
        "bufferingRatio",
        "",
        "behindLiveCountInWindow",
        "reason",
        "",
        "<init>",
        "(Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;)V",
        "getVerdict",
        "()Lcom/gunes/tv/QualityVerdict;",
        "getOngoingBufferingMs",
        "()J",
        "getRebufferCountInWindow",
        "()I",
        "getBufferingRatio",
        "()F",
        "getBehindLiveCountInWindow",
        "getReason",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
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
.field private final behindLiveCountInWindow:I

.field private final bufferingRatio:F

.field private final ongoingBufferingMs:J

.field private final reason:Ljava/lang/String;

.field private final rebufferCountInWindow:I

.field private final verdict:Lcom/gunes/tv/QualityVerdict;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "verdict"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "reason"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    .line 20
    iput-wide p2, p0, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    .line 21
    iput p4, p0, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    .line 22
    iput p5, p0, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    .line 23
    iput p6, p0, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    .line 24
    iput-object p7, p0, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/QualityAssessment;Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/QualityAssessment;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-wide p2, p0, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget p4, p0, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget p5, p0, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    iget p6, p0, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    :cond_4
    and-int/lit8 p8, p8, 0x20

    if-eqz p8, :cond_5

    iget-object p7, p0, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    :cond_5
    move p8, p6

    move-object p9, p7

    move p6, p4

    move p7, p5

    move-wide p4, p2

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/QualityAssessment;->copy(Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;)Lcom/gunes/tv/QualityAssessment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/gunes/tv/QualityVerdict;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    return-object v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    return-wide v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    return v0
.end method

.method public final component4()F
    .locals 1

    iget v0, p0, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    return v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;)Lcom/gunes/tv/QualityAssessment;
    .locals 9

    const-string/jumbo v0, "verdict"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "reason"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/QualityAssessment;

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/QualityAssessment;-><init>(Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/QualityAssessment;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/QualityAssessment;

    iget-object v1, p0, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    iget-object v3, p1, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    iget-wide v5, p1, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    iget v3, p1, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    iget v3, p1, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    iget v3, p1, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getBehindLiveCountInWindow()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    return v0
.end method

.method public final getBufferingRatio()F
    .locals 1

    .line 22
    iget v0, p0, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    return v0
.end method

.method public final getOngoingBufferingMs()J
    .locals 2

    .line 20
    iget-wide v0, p0, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    return-wide v0
.end method

.method public final getReason()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    return-object v0
.end method

.method public final getRebufferCountInWindow()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    return v0
.end method

.method public final getVerdict()Lcom/gunes/tv/QualityVerdict;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    invoke-virtual {v0}, Lcom/gunes/tv/QualityVerdict;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/QualityAssessment;->verdict:Lcom/gunes/tv/QualityVerdict;

    iget-wide v1, p0, Lcom/gunes/tv/QualityAssessment;->ongoingBufferingMs:J

    iget v3, p0, Lcom/gunes/tv/QualityAssessment;->rebufferCountInWindow:I

    iget v4, p0, Lcom/gunes/tv/QualityAssessment;->bufferingRatio:F

    iget v5, p0, Lcom/gunes/tv/QualityAssessment;->behindLiveCountInWindow:I

    iget-object v6, p0, Lcom/gunes/tv/QualityAssessment;->reason:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "QualityAssessment(verdict="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", ongoingBufferingMs="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", rebufferCountInWindow="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", bufferingRatio="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", behindLiveCountInWindow="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", reason="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
