.class public final Lcom/gunes/tv/PlayerState$Content;
.super Lcom/gunes/tv/PlayerState;
.source "PlayerViewModel.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/PlayerState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Content"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\t\u0010\u0008\u001a\u00020\u0003H\u00c6\u0003J\u0013\u0010\t\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u00d6\u0003J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001J\t\u0010\u0010\u001a\u00020\u0011H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/gunes/tv/PlayerState$Content;",
        "Lcom/gunes/tv/PlayerState;",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "<init>",
        "(Lcom/gunes/tv/Channel;)V",
        "getChannel",
        "()Lcom/gunes/tv/Channel;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final channel:Lcom/gunes/tv/Channel;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/Channel;)V
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 9
    invoke-direct {p0, v0}, Lcom/gunes/tv/PlayerState;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object p1, p0, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/PlayerState$Content;Lcom/gunes/tv/Channel;ILjava/lang/Object;)Lcom/gunes/tv/PlayerState$Content;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerState$Content;->copy(Lcom/gunes/tv/Channel;)Lcom/gunes/tv/PlayerState$Content;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/gunes/tv/Channel;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public final copy(Lcom/gunes/tv/Channel;)Lcom/gunes/tv/PlayerState$Content;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/PlayerState$Content;

    invoke-direct {v0, p1}, Lcom/gunes/tv/PlayerState$Content;-><init>(Lcom/gunes/tv/Channel;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/PlayerState$Content;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/PlayerState$Content;

    iget-object v1, p0, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    iget-object p1, p1, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getChannel()Lcom/gunes/tv/Channel;
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/PlayerState$Content;->channel:Lcom/gunes/tv/Channel;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Content(channel="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
