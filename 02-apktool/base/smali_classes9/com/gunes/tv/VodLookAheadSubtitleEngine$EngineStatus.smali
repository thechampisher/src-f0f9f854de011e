.class public final Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;
.super Ljava/lang/Object;
.source "VodLookAheadSubtitleEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EngineStatus"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0015\u0008\u0087\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00032\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0002\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u000c\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;",
        "",
        "isActive",
        "",
        "summaryText",
        "",
        "leadSeconds",
        "",
        "generatedCueCount",
        "isError",
        "<init>",
        "(ZLjava/lang/String;IIZ)V",
        "()Z",
        "getSummaryText",
        "()Ljava/lang/String;",
        "getLeadSeconds",
        "()I",
        "getGeneratedCueCount",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final generatedCueCount:I

.field private final isActive:Z

.field private final isError:Z

.field private final leadSeconds:I

.field private final summaryText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;IIZ)V
    .locals 1

    const-string/jumbo v0, "summaryText"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-boolean p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    .line 107
    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    .line 108
    iput p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    .line 109
    iput p4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    .line 110
    iput-boolean p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    return-void
.end method

.method public synthetic constructor <init>(ZLjava/lang/String;IIZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 105
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;-><init>(ZLjava/lang/String;IIZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;ZLjava/lang/String;IIZILjava/lang/Object;)Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-boolean p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget p4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget-boolean p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    :cond_4
    move p6, p4

    move p7, p5

    move-object p4, p2

    move p5, p3

    move-object p2, p0

    move p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->copy(ZLjava/lang/String;IIZ)Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    return v0
.end method

.method public final component5()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    return v0
.end method

.method public final copy(ZLjava/lang/String;IIZ)Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;
    .locals 7

    const-string/jumbo v0, "summaryText"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;-><init>(ZLjava/lang/String;IIZ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    iget-boolean v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    iget-boolean v3, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    iget v3, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    iget v3, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    iget-boolean p1, p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    if-eq v1, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getGeneratedCueCount()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    return v0
.end method

.method public final getLeadSeconds()I
    .locals 1

    .line 108
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    return v0
.end method

.method public final getSummaryText()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isActive()Z
    .locals 1

    .line 106
    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    return v0
.end method

.method public final isError()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive:Z

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->summaryText:Ljava/lang/String;

    iget v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->leadSeconds:I

    iget v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->generatedCueCount:I

    iget-boolean v4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isError:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "EngineStatus(isActive="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", summaryText="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", leadSeconds="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", generatedCueCount="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isError="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
