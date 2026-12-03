.class public final Lcom/gunes/tv/UserChannelListChannelEntry;
.super Ljava/lang/Object;
.source "UserChannelListsDatabase.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0081\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\nH\u00c6\u0003J;\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u001d2\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020\u0008H\u00d6\u0001J\t\u0010 \u001a\u00020\u0006H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006!"
    }
    d2 = {
        "Lcom/gunes/tv/UserChannelListChannelEntry;",
        "",
        "itemId",
        "",
        "listId",
        "categoryName",
        "",
        "itemOrder",
        "",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "<init>",
        "(JJLjava/lang/String;ILcom/gunes/tv/Channel;)V",
        "getItemId",
        "()J",
        "getListId",
        "getCategoryName",
        "()Ljava/lang/String;",
        "getItemOrder",
        "()I",
        "getChannel",
        "()Lcom/gunes/tv/Channel;",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final categoryName:Ljava/lang/String;

.field private final channel:Lcom/gunes/tv/Channel;

.field private final itemId:J

.field private final itemOrder:I

.field private final listId:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JJLjava/lang/String;ILcom/gunes/tv/Channel;)V
    .locals 1

    const-string v0, "categoryName"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-wide p1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    .line 46
    iput-wide p3, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    .line 47
    iput-object p5, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    .line 48
    iput p6, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    .line 49
    iput-object p7, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/UserChannelListChannelEntry;JJLjava/lang/String;ILcom/gunes/tv/Channel;ILjava/lang/Object;)Lcom/gunes/tv/UserChannelListChannelEntry;
    .locals 8

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p8, 0x4

    if-eqz p1, :cond_2

    iget-object p5, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    :cond_2
    move-object v5, p5

    and-int/lit8 p1, p8, 0x8

    if-eqz p1, :cond_3

    iget p6, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    :cond_3
    move v6, p6

    and-int/lit8 p1, p8, 0x10

    if-eqz p1, :cond_4

    iget-object p7, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    :cond_4
    move-object v0, p0

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/gunes/tv/UserChannelListChannelEntry;->copy(JJLjava/lang/String;ILcom/gunes/tv/Channel;)Lcom/gunes/tv/UserChannelListChannelEntry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    return-wide v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    return v0
.end method

.method public final component5()Lcom/gunes/tv/Channel;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public final copy(JJLjava/lang/String;ILcom/gunes/tv/Channel;)Lcom/gunes/tv/UserChannelListChannelEntry;
    .locals 9

    const-string v0, "categoryName"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/UserChannelListChannelEntry;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/UserChannelListChannelEntry;-><init>(JJLjava/lang/String;ILcom/gunes/tv/Channel;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/UserChannelListChannelEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/UserChannelListChannelEntry;

    iget-wide v3, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    iget-wide v5, p1, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    iget-wide v5, p1, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    iget v3, p1, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    iget-object p1, p1, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCategoryName()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    return-object v0
.end method

.method public final getChannel()Lcom/gunes/tv/Channel;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public final getItemId()J
    .locals 2

    .line 45
    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    return-wide v0
.end method

.method public final getItemOrder()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    return v0
.end method

.method public final getListId()J
    .locals 2

    .line 46
    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-wide v0, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemId:J

    iget-wide v2, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->listId:J

    iget-object v4, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->categoryName:Ljava/lang/String;

    iget v5, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->itemOrder:I

    iget-object v6, p0, Lcom/gunes/tv/UserChannelListChannelEntry;->channel:Lcom/gunes/tv/Channel;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "UserChannelListChannelEntry(itemId="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", listId="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", categoryName="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", itemOrder="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", channel="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
