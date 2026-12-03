.class public Lorg/mozilla/geckoview/MediaSession$PositionState;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PositionState"
.end annotation


# instance fields
.field public final duration:D

.field public final playbackRate:D

.field public final position:D


# direct methods
.method protected constructor <init>(DDD)V
    .locals 0

    .line 453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 454
    iput-wide p1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 455
    iput-wide p3, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 456
    iput-wide p5, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$PositionState;
    .locals 7

    .line 460
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$PositionState;

    const-string v1, "duration"

    .line 461
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    const-string v3, "position"

    .line 462
    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    const-string v5, "playbackRate"

    .line 463
    invoke-virtual {p0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/MediaSession$PositionState;-><init>(DDD)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 468
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PositionState {duration="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 470
    iget-wide v1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 471
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", position="

    .line 472
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 473
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", playbackRate="

    .line 474
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    .line 475
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    .line 476
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
