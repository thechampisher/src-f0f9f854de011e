.class public final Landroidx/media3/cast/DefaultCastPlayerTransferCallback;
.super Ljava/lang/Object;
.source "DefaultCastPlayerTransferCallback.java"

# interfaces
.implements Landroidx/media3/cast/CastPlayer$TransferCallback;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isPlayable(Landroidx/media3/common/MediaItem;)Z
    .locals 1

    .line 75
    iget-object v0, p0, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    if-eqz v0, :cond_0

    sget-object v0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    iget-object p0, p0, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    iget-object p0, p0, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    .line 76
    invoke-virtual {v0, p0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public transferState(Landroidx/media3/common/Player;Landroidx/media3/common/Player;)V
    .locals 9

    .line 38
    invoke-static {p1}, Landroidx/media3/common/PlayerTransferState;->fromPlayer(Landroidx/media3/common/Player;)Landroidx/media3/common/PlayerTransferState;

    move-result-object p1

    .line 39
    invoke-virtual {p1}, Landroidx/media3/common/PlayerTransferState;->getMediaItems()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    .line 40
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v1

    .line 41
    invoke-virtual {p1}, Landroidx/media3/common/PlayerTransferState;->getCurrentMediaItemIndex()I

    move-result v2

    const/4 v3, 0x0

    move v5, v2

    move v4, v3

    .line 44
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-ge v3, v6, :cond_3

    .line 45
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/common/MediaItem;

    .line 46
    invoke-static {v6}, Landroidx/media3/cast/DefaultCastPlayerTransferCallback;->isPlayable(Landroidx/media3/common/MediaItem;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 47
    invoke-virtual {v1, v6}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    goto :goto_1

    :cond_0
    if-ge v3, v2, :cond_1

    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    :cond_1
    if-ne v3, v2, :cond_2

    move v4, v7

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 54
    :cond_3
    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    .line 55
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_6

    .line 56
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, -0x1

    goto :goto_2

    .line 59
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v7

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 63
    :goto_2
    invoke-virtual {p1}, Landroidx/media3/common/PlayerTransferState;->buildUpon()Landroidx/media3/common/PlayerTransferState$Builder;

    move-result-object p1

    .line 64
    invoke-virtual {p1, v1}, Landroidx/media3/common/PlayerTransferState$Builder;->setMediaItems(Ljava/util/List;)Landroidx/media3/common/PlayerTransferState$Builder;

    move-result-object p1

    .line 65
    invoke-virtual {p1, v0}, Landroidx/media3/common/PlayerTransferState$Builder;->setCurrentMediaItemIndex(I)Landroidx/media3/common/PlayerTransferState$Builder;

    move-result-object p1

    if-eqz v4, :cond_5

    const-wide/16 v0, 0x0

    .line 67
    invoke-virtual {p1, v0, v1}, Landroidx/media3/common/PlayerTransferState$Builder;->setCurrentPosition(J)Landroidx/media3/common/PlayerTransferState$Builder;

    .line 69
    :cond_5
    invoke-virtual {p1}, Landroidx/media3/common/PlayerTransferState$Builder;->build()Landroidx/media3/common/PlayerTransferState;

    move-result-object p1

    .line 71
    :cond_6
    invoke-virtual {p1, p2}, Landroidx/media3/common/PlayerTransferState;->setToPlayer(Landroidx/media3/common/Player;)V

    return-void
.end method
