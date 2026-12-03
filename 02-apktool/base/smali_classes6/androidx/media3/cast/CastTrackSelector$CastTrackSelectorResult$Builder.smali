.class public final Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;
.super Ljava/lang/Object;
.source "CastTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private selections:Lcom/google/common/collect/ImmutableSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableSet<",
            "Landroidx/media3/common/TrackGroup;",
            ">;"
        }
    .end annotation
.end field

.field private trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 177
    iput-object v0, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->selections:Lcom/google/common/collect/ImmutableSet;

    .line 178
    iput-object v0, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    return-void
.end method

.method constructor <init>(Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;)V
    .locals 1

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    iget-object v0, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->currentlySelectedTrackGroups:Lcom/google/common/collect/ImmutableSet;

    iput-object v0, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->selections:Lcom/google/common/collect/ImmutableSet;

    .line 189
    iget-object p1, p1, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    iput-object p1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;
    .locals 3

    .line 219
    new-instance v0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;

    iget-object v1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->selections:Lcom/google/common/collect/ImmutableSet;

    .line 220
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/common/collect/ImmutableSet;

    iget-object v2, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    .line 221
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/TrackSelectionParameters;

    invoke-direct {v0, v1, v2}, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;-><init>(Lcom/google/common/collect/ImmutableSet;Landroidx/media3/common/TrackSelectionParameters;)V

    return-object v0
.end method

.method public setSelections(Lcom/google/common/collect/ImmutableSet;)Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableSet<",
            "Landroidx/media3/common/TrackGroup;",
            ">;)",
            "Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;"
        }
    .end annotation

    .line 200
    invoke-static {p1}, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/common/collect/ImmutableSet;

    iput-object p1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->selections:Lcom/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method public setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;
    .locals 0

    .line 213
    invoke-static {p1}, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/common/TrackSelectionParameters;

    iput-object p1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    return-object p0
.end method
