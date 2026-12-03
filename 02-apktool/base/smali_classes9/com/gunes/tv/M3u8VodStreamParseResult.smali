.class final Lcom/gunes/tv/M3u8VodStreamParseResult;
.super Ljava/lang/Object;
.source "MainActivityM3u8Vod.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000f\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00052\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u000c\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/M3u8VodStreamParseResult;",
        "",
        "insertedCount",
        "",
        "completed",
        "",
        "isJsonFormat",
        "<init>",
        "(IZZ)V",
        "getInsertedCount",
        "()I",
        "getCompleted",
        "()Z",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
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


# instance fields
.field private final completed:Z

.field private final insertedCount:I

.field private final isJsonFormat:Z


# direct methods
.method public constructor <init>(IZZ)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput p1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    .line 22
    iput-boolean p2, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    .line 23
    iput-boolean p3, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    return-void
.end method

.method public synthetic constructor <init>(IZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 20
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/M3u8VodStreamParseResult;-><init>(IZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/M3u8VodStreamParseResult;IZZILjava/lang/Object;)Lcom/gunes/tv/M3u8VodStreamParseResult;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-boolean p2, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/M3u8VodStreamParseResult;->copy(IZZ)Lcom/gunes/tv/M3u8VodStreamParseResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    return v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    return v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    return v0
.end method

.method public final copy(IZZ)Lcom/gunes/tv/M3u8VodStreamParseResult;
    .locals 1

    new-instance v0, Lcom/gunes/tv/M3u8VodStreamParseResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/gunes/tv/M3u8VodStreamParseResult;-><init>(IZZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/M3u8VodStreamParseResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/M3u8VodStreamParseResult;

    iget v1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    iget v3, p1, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    iget-boolean v3, p1, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    iget-boolean p1, p1, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    if-eq v1, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getCompleted()Z
    .locals 1

    .line 22
    iget-boolean v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    return v0
.end method

.method public final getInsertedCount()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isJsonFormat()Z
    .locals 1

    .line 23
    iget-boolean v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->insertedCount:I

    iget-boolean v1, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->completed:Z

    iget-boolean v2, p0, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "M3u8VodStreamParseResult(insertedCount="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", completed="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isJsonFormat="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
