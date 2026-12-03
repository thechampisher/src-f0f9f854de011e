.class public final Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;
.super Ljava/lang/Object;
.source "CastTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/CastTrackSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CastTrackSelectorResult"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult$Builder;
    }
.end annotation


# instance fields
.field public final selections:Lcom/google/common/collect/ImmutableSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableSet<",
            "Landroidx/media3/common/TrackGroup;",
            ">;"
        }
    .end annotation
.end field

.field public final trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;


# direct methods
.method constructor <init>(Lcom/google/common/collect/ImmutableSet;Landroidx/media3/common/TrackSelectionParameters;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableSet<",
            "Landroidx/media3/common/TrackGroup;",
            ">;",
            "Landroidx/media3/common/TrackSelectionParameters;",
            ")V"
        }
    .end annotation

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput-object p1, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;->selections:Lcom/google/common/collect/ImmutableSet;

    .line 159
    iput-object p2, p0, Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;->trackSelectionParameters:Landroidx/media3/common/TrackSelectionParameters;

    return-void
.end method
