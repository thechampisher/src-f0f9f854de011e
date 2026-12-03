.class public final Lcom/gunes/tv/UserChannelListSummary;
.super Ljava/lang/Object;
.source "UserChannelListsDatabase.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0081\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\tH\u00c6\u0003J;\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\tH\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0016\u0010\u0006\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0016\u0010\u0007\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0016\u0010\u0008\u001a\u00020\t8\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/gunes/tv/UserChannelListSummary;",
        "",
        "id",
        "",
        "name",
        "",
        "contentType",
        "updatedAt",
        "itemCount",
        "",
        "<init>",
        "(JLjava/lang/String;Ljava/lang/String;JI)V",
        "getId",
        "()J",
        "getName",
        "()Ljava/lang/String;",
        "getContentType",
        "getUpdatedAt",
        "getItemCount",
        "()I",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final contentType:Ljava/lang/String;

.field private final id:J

.field private final itemCount:I

.field private final name:Ljava/lang/String;

.field private final updatedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;JI)V
    .locals 1

    const-string v0, "name"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-wide p1, p0, Lcom/gunes/tv/UserChannelListSummary;->id:J

    .line 38
    iput-object p3, p0, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    .line 39
    iput-object p4, p0, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    .line 40
    iput-wide p5, p0, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    .line 41
    iput p7, p0, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/UserChannelListSummary;JLjava/lang/String;Ljava/lang/String;JIILjava/lang/Object;)Lcom/gunes/tv/UserChannelListSummary;
    .locals 8

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/UserChannelListSummary;->id:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_1

    iget-object p3, p0, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    :cond_1
    move-object v3, p3

    and-int/lit8 p1, p8, 0x4

    if-eqz p1, :cond_2

    iget-object p4, p0, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    :cond_2
    move-object v4, p4

    and-int/lit8 p1, p8, 0x8

    if-eqz p1, :cond_3

    iget-wide p5, p0, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    :cond_3
    move-wide v5, p5

    and-int/lit8 p1, p8, 0x10

    if-eqz p1, :cond_4

    iget p7, p0, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    :cond_4
    move-object v0, p0

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/gunes/tv/UserChannelListSummary;->copy(JLjava/lang/String;Ljava/lang/String;JI)Lcom/gunes/tv/UserChannelListSummary;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListSummary;->id:J

    return-wide v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    return-wide v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    return v0
.end method

.method public final copy(JLjava/lang/String;Ljava/lang/String;JI)Lcom/gunes/tv/UserChannelListSummary;
    .locals 9

    const-string v0, "name"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/UserChannelListSummary;

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/UserChannelListSummary;-><init>(JLjava/lang/String;Ljava/lang/String;JI)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/UserChannelListSummary;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/UserChannelListSummary;

    iget-wide v3, p0, Lcom/gunes/tv/UserChannelListSummary;->id:J

    iget-wide v5, p1, Lcom/gunes/tv/UserChannelListSummary;->id:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    iget-wide v5, p1, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    iget p1, p1, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    if-eq v1, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getContentType()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListSummary;->id:J

    return-wide v0
.end method

.method public final getItemCount()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getUpdatedAt()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListSummary;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListSummary;->id:J

    iget-object v2, p0, Lcom/gunes/tv/UserChannelListSummary;->name:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/UserChannelListSummary;->contentType:Ljava/lang/String;

    iget-wide v4, p0, Lcom/gunes/tv/UserChannelListSummary;->updatedAt:J

    iget v6, p0, Lcom/gunes/tv/UserChannelListSummary;->itemCount:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "UserChannelListSummary(id="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", name="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", contentType="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", updatedAt="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", itemCount="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
