.class public final Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;
.super Ljava/lang/Object;
.source "CastTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/CastTrackSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CastTrackSelectorRequest"
.end annotation


# instance fields
.field public final currentlySelectedTrackGroups:Lcom/google/common/collect/ImmutableSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableSet<",
            "Landroidx/media3/common/TrackGroup;",
            ">;"
        }
    .end annotation
.end field

.field public final mediaItemId:I

.field public final mediaTracks:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/google/android/gms/cast/MediaTrack;",
            ">;"
        }
    .end annotation
.end field

.field public final trackGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/TrackGroup;",
            ">;"
        }
    .end annotation
.end field

.field public final trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

.field public final trackSelectionRequestReason:I


# direct methods
.method public constructor <init>(ILandroidx/media3/common/TrackSelectionParameters;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableSet;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/media3/common/TrackSelectionParameters;",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/TrackGroup;",
            ">;",
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/google/android/gms/cast/MediaTrack;",
            ">;",
            "Lcom/google/common/collect/ImmutableSet<",
            "Landroidx/media3/common/TrackGroup;",
            ">;I)V"
        }
    .end annotation

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput p1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaItemId:I

    .line 99
    iput-object p2, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    .line 100
    iput-object p3, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackGroupList:Lcom/google/common/collect/ImmutableList;

    .line 101
    iput-object p4, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaTracks:Lcom/google/common/collect/ImmutableList;

    .line 102
    iput-object p5, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->currentlySelectedTrackGroups:Lcom/google/common/collect/ImmutableSet;

    .line 103
    iput p6, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionRequestReason:I

    return-void
.end method


# virtual methods
.method public buildResultUpon()Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;
    .locals 1

    .line 112
    new-instance v0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;

    invoke-direct {v0, p0}, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;-><init>(Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 117
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    check-cast p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;

    .line 121
    iget v1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaItemId:I

    iget v2, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaItemId:I

    if-ne v1, v2, :cond_1

    iget v1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionRequestReason:I

    iget v2, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionRequestReason:I

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    iget-object v2, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    .line 123
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackGroupList:Lcom/google/common/collect/ImmutableList;

    iget-object v2, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackGroupList:Lcom/google/common/collect/ImmutableList;

    .line 124
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaTracks:Lcom/google/common/collect/ImmutableList;

    iget-object v2, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaTracks:Lcom/google/common/collect/ImmutableList;

    .line 125
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->currentlySelectedTrackGroups:Lcom/google/common/collect/ImmutableSet;

    iget-object p1, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->currentlySelectedTrackGroups:Lcom/google/common/collect/ImmutableSet;

    .line 126
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 7

    .line 131
    iget v0, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaItemId:I

    .line 132
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    iget-object v3, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackGroupList:Lcom/google/common/collect/ImmutableList;

    iget-object v4, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->mediaTracks:Lcom/google/common/collect/ImmutableList;

    iget-object v5, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->currentlySelectedTrackGroups:Lcom/google/common/collect/ImmutableSet;

    iget v0, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionRequestReason:I

    .line 137
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 131
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
