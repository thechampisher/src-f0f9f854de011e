.class public final Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
.super Ljava/lang/Object;
.source "HlsContentSteeringTracker.java"

# interfaces
.implements Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;,
        Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;
    }
.end annotation


# static fields
.field private static final PATHWAY_PARAM:Ljava/lang/String; = "_HLS_pathway"

.field private static final THROUGHPUT_PARAM:Ljava/lang/String; = "_HLS_throughput"


# instance fields
.field private final audioRenditionRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final availablePathwayIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final bandwidthMeter:Landroidx/media3/exoplayer/upstream/BandwidthMeter;

.field private final callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

.field private currentPathwayId:Ljava/lang/String;

.field private currentPathwayPriority:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final excludedPathwayIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroidx/media3/common/util/HandlerWrapper;

.field private isActive:Z

.field private final steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

.field private final subtitleRenditionRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final variantRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final videoRenditionRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;Lcom/google/common/base/Supplier;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;Landroidx/media3/exoplayer/upstream/BandwidthMeter;Landroidx/media3/common/util/Clock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;",
            "Lcom/google/common/base/Supplier<",
            "Landroidx/media3/exoplayer/util/ReleasableExecutor;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;",
            "Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;",
            "Landroidx/media3/exoplayer/upstream/BandwidthMeter;",
            "Landroidx/media3/common/util/Clock;",
            ")V"
        }
    .end annotation

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;)V

    invoke-direct {v0, v1, p2}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;-><init>(Landroidx/media3/datasource/DataSource$Factory;Lcom/google/common/base/Supplier;)V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    .line 129
    iput-object p4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    .line 130
    iput-object p5, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->bandwidthMeter:Landroidx/media3/exoplayer/upstream/BandwidthMeter;

    const/4 p1, 0x0

    .line 132
    invoke-interface {p3, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    iput-object p2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->variantRedundantGroups:Ljava/util/List;

    const/4 p4, 0x1

    .line 134
    invoke-interface {p3, p4}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object p5

    invoke-static {p5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/util/List;

    iput-object p5, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->videoRenditionRedundantGroups:Ljava/util/List;

    const/4 p5, 0x2

    .line 136
    invoke-interface {p3, p5}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object p5

    invoke-static {p5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/util/List;

    iput-object p5, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->audioRenditionRedundantGroups:Ljava/util/List;

    const/4 p5, 0x3

    .line 138
    invoke-interface {p3, p5}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object p3

    invoke-static {p3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    iput-object p3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->subtitleRenditionRedundantGroups:Ljava/util/List;

    .line 139
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p3

    xor-int/2addr p3, p4

    invoke-static {p3}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 140
    new-instance p3, Ljava/util/HashSet;

    .line 141
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-static {p4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {p4}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object p4

    invoke-direct {p3, p4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    .line 142
    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    iput-object p3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    .line 143
    invoke-static {}, Landroidx/media3/common/util/Util;->getCurrentOrMainLooper()Landroid/os/Looper;

    move-result-object p3

    const/4 p4, 0x0

    invoke-interface {p6, p3, p4}, Landroidx/media3/common/util/Clock;->createHandler(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object p3

    iput-object p3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->handler:Landroidx/media3/common/util/HandlerWrapper;

    .line 144
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {p1}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPathwayId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    return p0
.end method

.method static synthetic access$200(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Landroidx/media3/exoplayer/upstream/BandwidthMeter;
    .locals 0

    .line 50
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->bandwidthMeter:Landroidx/media3/exoplayer/upstream/BandwidthMeter;

    return-object p0
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Lcom/google/common/collect/ImmutableList;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClones(Lcom/google/common/collect/ImmutableList;)V

    return-void
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Lcom/google/common/collect/ImmutableList;
    .locals 0

    .line 50
    iget-object p0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    return-object p0
.end method

.method static synthetic access$502(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Lcom/google/common/collect/ImmutableList;)Lcom/google/common/collect/ImmutableList;
    .locals 0

    .line 50
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    return-object p1
.end method

.method static synthetic access$600(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;J)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayEvaluationAndUpdate(J)V

    return-void
.end method

.method static synthetic access$700(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->stopInternal()V

    return-void
.end method

.method private expireExclusion(Ljava/lang/String;)V
    .locals 2

    .line 195
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 196
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 197
    iget-object p1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    if-eqz p1, :cond_0

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 198
    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayEvaluationAndUpdate(J)V

    :cond_0
    return-void
.end method

.method private getUriBuilder(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;)Landroid/net/Uri$Builder;
    .locals 5

    .line 298
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->clearQuery()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 299
    iget-object v1, p2, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->host:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 300
    iget-object v1, p2, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 303
    :cond_0
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 305
    invoke-virtual {p1}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 306
    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 309
    :cond_1
    iget-object p1, p2, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->params:Lcom/google/common/collect/ImmutableMap;

    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 311
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 312
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, v1, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method static synthetic lambda$new$0(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;)Landroidx/media3/datasource/DataSource;
    .locals 1

    const/16 v0, 0x8

    .line 127
    invoke-interface {p0, v0}, Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;->createDataSource(I)Landroidx/media3/datasource/DataSource;

    move-result-object p0

    return-object p0
.end method

.method private notifyOnCurrentPathwayUpdated(Ljava/lang/String;J)V
    .locals 2

    .line 319
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    if-eqz v0, :cond_0

    .line 320
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;->onCurrentPathwayUpdated(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method private performPathwayClones(Lcom/google/common/collect/ImmutableList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;",
            ">;)V"
        }
    .end annotation

    .line 227
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;

    .line 228
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    iget-object v2, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    iget-object v2, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->id:Ljava/lang/String;

    .line 229
    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 234
    :cond_1
    new-instance v1, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v1}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 235
    new-instance v2, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v2}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 236
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->variantRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v0, v3, v1, v2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForVariants(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 238
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->videoRenditionRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v0, v3, v1, v2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 240
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->audioRenditionRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v0, v3, v1, v2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 242
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->subtitleRenditionRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v0, v3, v1, v2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 244
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    iget-object v4, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 245
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    if-eqz v3, :cond_0

    .line 246
    iget-object v4, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->id:Ljava/lang/String;

    iget-object v0, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    .line 249
    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    .line 250
    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    .line 246
    invoke-interface {v3, v4, v0, v1, v2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;->onNewPathwayAvailable(Ljava/lang/String;Ljava/lang/String;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 281
    iget-object v0, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    iget-object v0, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->perRenditionUris:Lcom/google/common/collect/ImmutableMap;

    .line 282
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 283
    iget-object v2, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    .line 284
    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getPlaylistUrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 287
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 288
    iget-object v1, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v1, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    goto :goto_1

    .line 289
    :cond_1
    iget-object v1, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    invoke-direct {p0, v2, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->getUriBuilder(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    :goto_1
    if-eqz v1, :cond_0

    .line 291
    invoke-virtual {p3, v1}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 292
    invoke-virtual {p4, v2}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    goto :goto_0

    :cond_2
    return-void
.end method

.method private performPathwayClonesForVariants(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 260
    iget-object v0, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    iget-object v0, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->perVariantUris:Lcom/google/common/collect/ImmutableMap;

    .line 261
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 262
    iget-object v2, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    .line 263
    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getPlaylistUrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 266
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 267
    iget-object v1, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v1, v1, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    goto :goto_1

    .line 268
    :cond_1
    iget-object v1, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    invoke-direct {p0, v2, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->getUriBuilder(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    :goto_1
    if-eqz v1, :cond_0

    .line 270
    invoke-virtual {p3, v1}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 271
    invoke-virtual {p4, v2}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    goto :goto_0

    :cond_2
    return-void
.end method

.method private performPathwayEvaluationAndUpdate(J)V
    .locals 5
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "currentPathwayPriority"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 211
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, p1, v3

    if-eqz v3, :cond_1

    .line 213
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 216
    :cond_1
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 217
    iput-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 221
    :cond_2
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 222
    invoke-direct {p0, v0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->notifyOnCurrentPathwayUpdated(Ljava/lang/String;J)V

    :cond_3
    return-void
.end method

.method private stopInternal()V
    .locals 2

    .line 203
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->stop()V

    .line 204
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->handler:Landroidx/media3/common/util/HandlerWrapper;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroidx/media3/common/util/HandlerWrapper;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 205
    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    return-void
.end method


# virtual methods
.method public excludeCurrentPathway(J)Z
    .locals 3

    .line 171
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 173
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayEvaluationAndUpdate(J)V

    .line 175
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 176
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 177
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->handler:Landroidx/media3/common/util/HandlerWrapper;

    new-instance v2, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Ljava/lang/String;)V

    invoke-interface {v1, v2, p1, p2}, Landroidx/media3/common/util/HandlerWrapper;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isActive()Z
    .locals 1

    .line 186
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    return v0
.end method

.method synthetic lambda$excludeCurrentPathway$1$androidx-media3-exoplayer-hls-HlsContentSteeringTracker(Ljava/lang/String;)V
    .locals 0

    .line 177
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->expireExclusion(Ljava/lang/String;)V

    return-void
.end method

.method public start(Landroid/net/Uri;Ljava/lang/String;Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 159
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 160
    iput-object p2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    :cond_0
    const/4 p2, 0x1

    .line 162
    iput-boolean p2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    const/4 p2, 0x0

    .line 163
    invoke-direct {p0, p2, v0, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->notifyOnCurrentPathwayUpdated(Ljava/lang/String;J)V

    .line 165
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;

    invoke-direct {v1, p0, p2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;-><init>(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$1;)V

    invoke-virtual {v0, p1, v1, p3}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->start(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;)V

    return-void
.end method

.method public stop()V
    .locals 0

    .line 191
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->stopInternal()V

    return-void
.end method
