.class public final Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;
.super Ljava/lang/Object;
.source "UserM3uListManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0081\u0008\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0007H\u00c6\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003JI\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u001fH\u00d6\u0001J\t\u0010 \u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\r\u00a8\u0006!"
    }
    d2 = {
        "Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;",
        "",
        "listName",
        "",
        "categoryName",
        "contentType",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "sourceProviderStableId",
        "sourceChannelName",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V",
        "getListName",
        "()Ljava/lang/String;",
        "getCategoryName",
        "getContentType",
        "getChannel",
        "()Lcom/gunes/tv/Channel;",
        "getSourceProviderStableId",
        "getSourceChannelName",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final categoryName:Ljava/lang/String;

.field private final channel:Lcom/gunes/tv/Channel;

.field private final contentType:Ljava/lang/String;

.field private final listName:Ljava/lang/String;

.field private final sourceChannelName:Ljava/lang/String;

.field private final sourceProviderStableId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "listName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "categoryName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    .line 43
    iput-object p3, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    .line 44
    iput-object p4, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    .line 45
    iput-object p5, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    .line 46
    iput-object p6, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p8, p7, 0x10

    const/4 v0, 0x0

    if-eqz p8, :cond_0

    move-object p5, v0

    :cond_0
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_1

    move-object p7, v0

    goto :goto_0

    :cond_1
    move-object p7, p6

    :goto_0
    move-object p6, p5

    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 40
    invoke-direct/range {p1 .. p7}, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;
    .locals 0

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    :cond_3
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_4

    iget-object p5, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    :cond_4
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_5

    iget-object p6, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    :cond_5
    move-object p7, p5

    move-object p8, p6

    move-object p5, p3

    move-object p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Lcom/gunes/tv/Channel;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;
    .locals 8

    const-string v0, "listName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "categoryName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;

    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    iget-object v3, p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getCategoryName()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    return-object v0
.end method

.method public final getChannel()Lcom/gunes/tv/Channel;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public final getContentType()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public final getListName()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    return-object v0
.end method

.method public final getSourceChannelName()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    return-object v0
.end method

.method public final getSourceProviderStableId()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v1}, Lcom/gunes/tv/Channel;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->listName:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->categoryName:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->contentType:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->channel:Lcom/gunes/tv/Channel;

    iget-object v4, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceProviderStableId:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;->sourceChannelName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "SaveChannelToManagedUserM3uListRequest(listName="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", categoryName="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", contentType="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", channel="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", sourceProviderStableId="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", sourceChannelName="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
