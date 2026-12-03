.class public Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;
.super Ljava/lang/Object;
.source "HlsRedundantGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Factory"
.end annotation


# instance fields
.field private final audioGroupIdToPathwayId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final contentSteeringEnabled:Z

.field private final multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

.field private final subtitleGroupIdToPathwayId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final videoGroupIdToPathwayId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;)V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 103
    iget-object p1, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->contentSteeringInfo:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    .line 104
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoGroupIdToPathwayId:Ljava/util/Map;

    .line 105
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioGroupIdToPathwayId:Ljava/util/Map;

    .line 106
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleGroupIdToPathwayId:Ljava/util/Map;

    return-void
.end method

.method private createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 228
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 229
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 230
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x0

    move v3, v0

    .line 231
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_3

    .line 232
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;

    .line 233
    iget-object v1, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->url:Landroid/net/Uri;

    if-nez v1, :cond_0

    :goto_1
    move-object v0, p0

    goto :goto_2

    .line 236
    :cond_0
    new-instance v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v1, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->format:Landroidx/media3/common/Format;

    iget-object v2, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->stableRenditionId:Ljava/lang/String;

    iget-object v8, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->name:Ljava/lang/String;

    invoke-direct {v5, v1, v2, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;-><init>(Landroidx/media3/common/Format;Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    iget-boolean v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-eqz v1, :cond_1

    .line 240
    iget-object v1, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->groupId:Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_2

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :cond_2
    move-object v2, v1

    .line 248
    iget-object v1, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->url:Landroid/net/Uri;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->propagateRedundantGroupList(Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move-object v0, p0

    .line 257
    invoke-direct {p0, v4}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->validateRenditionRedundantGroupList(Ljava/util/List;)V

    .line 258
    invoke-static {v4}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    return-object p1
.end method

.method private ensureVariantRedundantGroupListCreated()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_4

    .line 190
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 191
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 192
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x0

    move v4, v0

    .line 193
    :goto_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->variants:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_3

    .line 194
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->variants:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    .line 195
    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v1, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->format:Landroidx/media3/common/Format;

    iget-object v2, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->stableVariantId:Ljava/lang/String;

    invoke-direct {v6, v1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;-><init>(Landroidx/media3/common/Format;Ljava/lang/String;)V

    .line 196
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->url:Landroid/net/Uri;

    iget-object v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->pathwayId:Ljava/lang/String;

    move-object v1, p0

    .line 197
    invoke-direct/range {v1 .. v8}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->propagateRedundantGroupList(Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 205
    iget-boolean v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-eqz v3, :cond_2

    .line 206
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->videoGroupId:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 207
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoGroupIdToPathwayId:Ljava/util/Map;

    iget-object v6, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->videoGroupId:Ljava/lang/String;

    invoke-static {v3, v6, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    :cond_0
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->audioGroupId:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 211
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioGroupIdToPathwayId:Ljava/util/Map;

    iget-object v6, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->audioGroupId:Ljava/lang/String;

    invoke-static {v3, v6, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    :cond_1
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->subtitleGroupId:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 215
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleGroupIdToPathwayId:Ljava/util/Map;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->subtitleGroupId:Ljava/lang/String;

    invoke-static {v3, v0, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    move-object v1, p0

    .line 220
    invoke-static {v5}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 221
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->validateVariantRedundantGroupList()V

    return-void

    :cond_4
    move-object v1, p0

    return-void
.end method

.method private propagateRedundantGroupList(Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;",
            "Ljava/util/Map<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 320
    invoke-interface {p6, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 321
    const-string v1, "."

    const/4 v2, 0x1

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    .line 325
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p7, p5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p2, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 327
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p7, p5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    :goto_0
    new-instance p7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-direct {p7, p5, p2, p1, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/String;Landroid/net/Uri;I)V

    .line 331
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p6, p5, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    invoke-interface {p4, p7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2

    :cond_1
    const/4 p6, 0x0

    if-nez p2, :cond_4

    .line 337
    invoke-interface {p7, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 338
    iget-boolean v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-eqz v3, :cond_3

    if-ge p2, v2, :cond_2

    goto :goto_1

    .line 339
    :cond_2
    const-string p1, "At most one playlist URL within an HlsRedundantGroup can have an undefined pathway when Content Steering is enabled"

    invoke-static {p1, p6}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object p1

    throw p1

    :cond_3
    :goto_1
    add-int/2addr p2, v2

    .line 344
    invoke-static {v1, p2}, Lcom/google/common/base/Strings;->repeat(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 345
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p7, p5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p2, v1

    .line 347
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p5

    invoke-interface {p4, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 348
    invoke-virtual {p4, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getPlaylistUrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p5

    if-eqz p5, :cond_6

    .line 349
    invoke-virtual {p1, p5}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_5

    goto :goto_2

    .line 350
    :cond_5
    const-string p1, "Different playlist URLs are found for pathway ID %s within the HlsRedundantGroup"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 351
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 350
    invoke-static {p1, p6}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object p1

    throw p1

    .line 357
    :cond_6
    :goto_2
    invoke-virtual {p4, p2, p1, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->put(Ljava/lang/String;Landroid/net/Uri;I)V

    return-object p2
.end method

.method private static updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 264
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 265
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 266
    :cond_0
    const-string p0, "The group ID %s is associated with more than one pathway from variants"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 267
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    .line 266
    invoke-static {p0, p1}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object p0

    throw p0

    .line 272
    :cond_1
    :goto_0
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private validateRenditionRedundantGroupList(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 381
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 384
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    .line 385
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 386
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 387
    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/common/collect/ImmutableSet;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 388
    :cond_1
    const-string p1, "The set of available pathway IDs of a rendition redundant group is inconsistent with variant redundant groups"

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object p1

    throw p1

    :cond_2
    :goto_1
    return-void
.end method

.method private validateVariantRedundantGroupList()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 364
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 367
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    const/4 v1, 0x1

    .line 368
    :goto_0
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 369
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 370
    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/common/collect/ImmutableSet;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 371
    :cond_1
    const-string v0, "The set of available pathway IDs is inconsistent among variant redundant groups"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public createRenditionRedundantGroupList(I)Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 158
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->ensureVariantRedundantGroupListCreated()V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 175
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez p1, :cond_0

    .line 176
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object p1, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->subtitles:Ljava/util/List;

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleGroupIdToPathwayId:Ljava/util/Map;

    .line 177
    invoke-direct {p0, p1, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 180
    :cond_0
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object p1

    .line 182
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid type for creating rendition redundant group list"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 168
    :cond_2
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez p1, :cond_3

    .line 169
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object p1, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->audios:Ljava/util/List;

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioGroupIdToPathwayId:Ljava/util/Map;

    .line 170
    invoke-direct {p0, p1, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 173
    :cond_3
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object p1

    .line 161
    :cond_4
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez p1, :cond_5

    .line 162
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object p1, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->videos:Ljava/util/List;

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoGroupIdToPathwayId:Ljava/util/Map;

    .line 163
    invoke-direct {p0, p1, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 166
    :cond_5
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object p1
.end method

.method public createVariantRedundantGroupList()Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 130
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->ensureVariantRedundantGroupListCreated()V

    .line 131
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object v0
.end method
