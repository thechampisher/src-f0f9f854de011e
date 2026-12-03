.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;
.super Ljava/lang/Object;
.source "FixedTrackSelection.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final data:Ljava/lang/Object;

.field private final reason:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;->reason:I

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;->data:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;->reason:I

    .line 55
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;->data:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public createTrackSelections([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 0

    .line 61
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;)V

    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionUtil;->createTrackSelectionsForDefinitions([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionUtil$AdaptiveTrackSelectionFactory;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$createTrackSelections$0$org-mozilla-thirdparty-com-google-android-exoplayer2-trackselection-FixedTrackSelection$Factory(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 4

    .line 64
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->group:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    const/4 v2, 0x0

    aget p1, p1, v2

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;->reason:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;->data:Ljava/lang/Object;

    invoke-direct {v0, v1, p1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;IILjava/lang/Object;)V

    return-object v0
.end method
