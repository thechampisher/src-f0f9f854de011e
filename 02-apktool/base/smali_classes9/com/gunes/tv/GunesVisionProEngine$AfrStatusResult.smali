.class public final Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;
.super Ljava/lang/Object;
.source "GunesVisionProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesVisionProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AfrStatusResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0013\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\rJ\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0008H\u00c6\u0003J8\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u00032\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0008H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0002\u0010\u000bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;",
        "",
        "isHardwareMultiRateSupported",
        "",
        "matchedHz",
        "",
        "currentPanelHz",
        "summaryMessage",
        "",
        "<init>",
        "(ZLjava/lang/Float;FLjava/lang/String;)V",
        "()Z",
        "getMatchedHz",
        "()Ljava/lang/Float;",
        "Ljava/lang/Float;",
        "getCurrentPanelHz",
        "()F",
        "getSummaryMessage",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(ZLjava/lang/Float;FLjava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;",
        "equals",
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
.field private final currentPanelHz:F

.field private final isHardwareMultiRateSupported:Z

.field private final matchedHz:Ljava/lang/Float;

.field private final summaryMessage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZLjava/lang/Float;FLjava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "summaryMessage"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    iput-boolean p1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    .line 175
    iput-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    .line 176
    iput p3, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    .line 177
    iput-object p4, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;ZLjava/lang/Float;FLjava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-boolean p1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->copy(ZLjava/lang/Float;FLjava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    return v0
.end method

.method public final component2()Ljava/lang/Float;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    return-object v0
.end method

.method public final component3()F
    .locals 1

    iget v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    return v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(ZLjava/lang/Float;FLjava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;
    .locals 1

    const-string/jumbo v0, "summaryMessage"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;-><init>(ZLjava/lang/Float;FLjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    iget-boolean v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    iget-boolean v3, p1, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    iget-object v3, p1, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    iget v3, p1, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCurrentPanelHz()F
    .locals 1

    .line 176
    iget v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    return v0
.end method

.method public final getMatchedHz()Ljava/lang/Float;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    return-object v0
.end method

.method public final getSummaryMessage()Ljava/lang/String;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isHardwareMultiRateSupported()Z
    .locals 1

    .line 174
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->isHardwareMultiRateSupported:Z

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->matchedHz:Ljava/lang/Float;

    iget v2, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->currentPanelHz:F

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->summaryMessage:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "AfrStatusResult(isHardwareMultiRateSupported="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", matchedHz="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", currentPanelHz="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", summaryMessage="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
