.class final Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;
.super Landroidx/media3/common/Timeline;
.source "MediaSessionStub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/session/MediaSessionStub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UidMappingTimeline"
.end annotation


# instance fields
.field private final periodUidMap:Lcom/google/common/collect/ImmutableBiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableBiMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final timeline:Landroidx/media3/common/Timeline;

.field private final windowUidMap:Lcom/google/common/collect/ImmutableBiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableBiMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/media3/common/Timeline;Lcom/google/common/collect/ImmutableBiMap;Lcom/google/common/collect/ImmutableBiMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/Timeline;",
            "Lcom/google/common/collect/ImmutableBiMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/google/common/collect/ImmutableBiMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2540
    invoke-direct {p0}, Landroidx/media3/common/Timeline;-><init>()V

    .line 2541
    iput-object p1, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    .line 2542
    iput-object p2, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->windowUidMap:Lcom/google/common/collect/ImmutableBiMap;

    .line 2543
    iput-object p3, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->periodUidMap:Lcom/google/common/collect/ImmutableBiMap;

    return-void
.end method


# virtual methods
.method public getFirstWindowIndex(Z)I
    .locals 1

    .line 2625
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1}, Landroidx/media3/common/Timeline;->getFirstWindowIndex(Z)I

    move-result p1

    return p1
.end method

.method public getIndexOfPeriod(Ljava/lang/Object;)I
    .locals 1

    .line 2590
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2591
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->periodUidMap:Lcom/google/common/collect/ImmutableBiMap;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableBiMap;->inverse()Lcom/google/common/collect/ImmutableBiMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/common/collect/ImmutableBiMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2593
    iget-object p1, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {p1, v0}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 2596
    :cond_0
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getLastWindowIndex(Z)I
    .locals 1

    .line 2620
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1}, Landroidx/media3/common/Timeline;->getLastWindowIndex(Z)I

    move-result p1

    return p1
.end method

.method public getNextWindowIndex(IIZ)I
    .locals 1

    .line 2615
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/media3/common/Timeline;->getNextWindowIndex(IIZ)I

    move-result p1

    return p1
.end method

.method public getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;
    .locals 1

    .line 2570
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    if-eqz p3, :cond_1

    .line 2572
    iget-object p1, p2, Landroidx/media3/common/Timeline$Period;->id:Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 2573
    iget-object p1, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->periodUidMap:Lcom/google/common/collect/ImmutableBiMap;

    iget-object p3, p2, Landroidx/media3/common/Timeline$Period;->id:Ljava/lang/Object;

    invoke-virtual {p1, p3}, Lcom/google/common/collect/ImmutableBiMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 2575
    iput-object p1, p2, Landroidx/media3/common/Timeline$Period;->id:Ljava/lang/Object;

    .line 2578
    :cond_0
    iget-object p1, p2, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 2579
    iget-object p1, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->periodUidMap:Lcom/google/common/collect/ImmutableBiMap;

    iget-object p3, p2, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    invoke-virtual {p1, p3}, Lcom/google/common/collect/ImmutableBiMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 2581
    iput-object p1, p2, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    :cond_1
    return-object p2
.end method

.method public getPeriodCount()I
    .locals 1

    .line 2565
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->getPeriodCount()I

    move-result v0

    return v0
.end method

.method public getPreviousWindowIndex(IIZ)I
    .locals 1

    .line 2609
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/media3/common/Timeline;->getPreviousWindowIndex(IIZ)I

    move-result p1

    return p1
.end method

.method public getUidOfPeriod(I)Ljava/lang/Object;
    .locals 1

    .line 2601
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1}, Landroidx/media3/common/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object p1

    .line 2602
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->periodUidMap:Lcom/google/common/collect/ImmutableBiMap;

    invoke-virtual {v0, p1}, Lcom/google/common/collect/ImmutableBiMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    return-object v0
.end method

.method public getWindow(ILandroidx/media3/common/Timeline$Window;J)Landroidx/media3/common/Timeline$Window;
    .locals 1

    .line 2553
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;J)Landroidx/media3/common/Timeline$Window;

    .line 2554
    iget-object p1, p2, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 2555
    iget-object p1, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->windowUidMap:Lcom/google/common/collect/ImmutableBiMap;

    iget-object p3, p2, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    invoke-virtual {p1, p3}, Lcom/google/common/collect/ImmutableBiMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 2557
    iput-object p1, p2, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    :cond_0
    return-object p2
.end method

.method public getWindowCount()I
    .locals 1

    .line 2548
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$UidMappingTimeline;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v0

    return v0
.end method
