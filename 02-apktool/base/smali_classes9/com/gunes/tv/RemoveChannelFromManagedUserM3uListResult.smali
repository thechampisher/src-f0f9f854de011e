.class public final Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;
.super Ljava/lang/Object;
.source "UserM3uListManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0013\u0008\u0081\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0008H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00032\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u0008H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;",
        "",
        "removed",
        "",
        "listName",
        "",
        "providerId",
        "remainingCount",
        "",
        "<init>",
        "(ZLjava/lang/String;Ljava/lang/String;I)V",
        "getRemoved",
        "()Z",
        "getListName",
        "()Ljava/lang/String;",
        "getProviderId",
        "getRemainingCount",
        "()I",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final listName:Ljava/lang/String;

.field private final providerId:Ljava/lang/String;

.field private final remainingCount:I

.field private final removed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;Ljava/lang/String;I)V
    .locals 1

    const-string v0, "listName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-boolean p1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    .line 58
    iput-object p2, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    .line 59
    iput-object p3, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    .line 60
    iput p4, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;ZLjava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-boolean p1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->copy(ZLjava/lang/String;Ljava/lang/String;I)Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    return v0
.end method

.method public final copy(ZLjava/lang/String;Ljava/lang/String;I)Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;
    .locals 1

    const-string v0, "listName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;-><init>(ZLjava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;

    iget-boolean v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    iget-boolean v3, p1, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    iget p1, p1, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getListName()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    return-object v0
.end method

.method public final getProviderId()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    return-object v0
.end method

.method public final getRemainingCount()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    return v0
.end method

.method public final getRemoved()Z
    .locals 1

    .line 57
    iget-boolean v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-boolean v0, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->removed:Z

    iget-object v1, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->listName:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->providerId:Ljava/lang/String;

    iget v3, p0, Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;->remainingCount:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "RemoveChannelFromManagedUserM3uListResult(removed="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", listName="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", providerId="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", remainingCount="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
