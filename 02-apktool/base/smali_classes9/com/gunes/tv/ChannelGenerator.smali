.class public final Lcom/gunes/tv/ChannelGenerator;
.super Ljava/lang/Object;
.source "ChannelGenerator.kt"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u00002\u00020\u0001B\u001d\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0006\u0010\t\u001a\u00020\nJ\u0006\u0010\u000b\u001a\u00020\nJ\u0006\u0010\u000c\u001a\u00020\rJ\u0006\u0010\u000e\u001a\u00020\rJ\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0006J\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0004J\u0006\u0010\u0012\u001a\u00020\u0006J\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelGenerator;",
        "Ljava/io/Serializable;",
        "channels",
        "",
        "Lcom/gunes/tv/Channel;",
        "currentIndex",
        "",
        "<init>",
        "(Ljava/util/List;I)V",
        "hasNext",
        "",
        "hasPrev",
        "next",
        "",
        "prev",
        "goTo",
        "index",
        "getCurrent",
        "getCurrentIndex",
        "getChannels",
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
.field private final channels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private currentIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;I)V"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lcom/gunes/tv/ChannelGenerator;->channels:Ljava/util/List;

    .line 7
    iput p2, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    return-void
.end method


# virtual methods
.method public final getChannels()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/gunes/tv/ChannelGenerator;->channels:Ljava/util/List;

    return-object v0
.end method

.method public final getCurrent()Lcom/gunes/tv/Channel;
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/gunes/tv/ChannelGenerator;->channels:Ljava/util/List;

    iget v1, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public final getCurrentIndex()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    return v0
.end method

.method public final goTo(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 27
    iget-object v0, p0, Lcom/gunes/tv/ChannelGenerator;->channels:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 28
    iput p1, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    :cond_0
    return-void
.end method

.method public final hasNext()Z
    .locals 3

    .line 11
    iget v0, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    iget-object v1, p0, Lcom/gunes/tv/ChannelGenerator;->channels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final hasPrev()Z
    .locals 1

    .line 15
    iget v0, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final next()V
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelGenerator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    :cond_0
    return-void
.end method

.method public final prev()V
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelGenerator;->hasPrev()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/gunes/tv/ChannelGenerator;->currentIndex:I

    :cond_0
    return-void
.end method
