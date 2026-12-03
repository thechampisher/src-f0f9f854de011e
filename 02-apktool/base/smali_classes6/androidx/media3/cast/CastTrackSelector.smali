.class public abstract Landroidx/media3/cast/CastTrackSelector;
.super Ljava/lang/Object;
.source "CastTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/CastTrackSelector$InvalidationListener;,
        Landroidx/media3/cast/CastTrackSelector$TrackSelectionRequestReason;,
        Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;,
        Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;
    }
.end annotation


# static fields
.field private static final INVALIDATION_LISTENER_UNINITIALIZED:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

.field public static final TRACK_SELECTION_REQUEST_REASON_INVALIDATION:I = 0x0

.field public static final TRACK_SELECTION_REQUEST_REASON_PARAMETER_CHANGE:I = 0x2

.field public static final TRACK_SELECTION_REQUEST_REASON_RECEIVER_UPDATE:I = 0x1


# instance fields
.field private invalidationListener:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 260
    new-instance v0, Landroidx/media3/cast/CastTrackSelector$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/media3/cast/CastTrackSelector$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Landroidx/media3/cast/CastTrackSelector;->INVALIDATION_LISTENER_UNINITIALIZED:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    sget-object v0, Landroidx/media3/cast/CastTrackSelector;->INVALIDATION_LISTENER_UNINITIALIZED:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

    iput-object v0, p0, Landroidx/media3/cast/CastTrackSelector;->invalidationListener:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

    return-void
.end method

.method static synthetic lambda$static$0()V
    .locals 0

    return-void
.end method


# virtual methods
.method public abstract evaluate(Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorRequest;)Landroidx/media3/cast/CastTrackSelector$CastTrackSelectorResult;
.end method

.method final init(Landroidx/media3/cast/CastTrackSelector$InvalidationListener;)V
    .locals 2

    .line 310
    iget-object v0, p0, Landroidx/media3/cast/CastTrackSelector;->invalidationListener:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

    sget-object v1, Landroidx/media3/cast/CastTrackSelector;->INVALIDATION_LISTENER_UNINITIALIZED:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "CastTrackSelector must not be reused by different RemoteCastPlayers."

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 313
    iput-object p1, p0, Landroidx/media3/cast/CastTrackSelector;->invalidationListener:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

    return-void
.end method

.method public final invalidate()V
    .locals 1

    .line 298
    iget-object v0, p0, Landroidx/media3/cast/CastTrackSelector;->invalidationListener:Landroidx/media3/cast/CastTrackSelector$InvalidationListener;

    invoke-interface {v0}, Landroidx/media3/cast/CastTrackSelector$InvalidationListener;->onTrackSelectionsInvalidated()V

    return-void
.end method
