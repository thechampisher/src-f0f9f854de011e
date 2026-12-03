.class public final Landroidx/media3/cast/CastParams$Builder;
.super Ljava/lang/Object;
.source "CastParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/CastParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field receiverApplicationId:Ljava/lang/String;

.field remoteToLocalEnabled:Ljava/lang/Boolean;

.field showSystemOutputSwitcherOnCastButtonClick:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/cast/CastParams;
    .locals 2

    .line 94
    new-instance v0, Landroidx/media3/cast/CastParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/cast/CastParams;-><init>(Landroidx/media3/cast/CastParams$Builder;Landroidx/media3/cast/CastParams$1;)V

    return-object v0
.end method

.method public setReceiverApplicationId(Ljava/lang/String;)Landroidx/media3/cast/CastParams$Builder;
    .locals 0

    .line 73
    iput-object p1, p0, Landroidx/media3/cast/CastParams$Builder;->receiverApplicationId:Ljava/lang/String;

    return-object p0
.end method

.method public setRemoteToLocalEnabled(Z)Landroidx/media3/cast/CastParams$Builder;
    .locals 0

    .line 80
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/cast/CastParams$Builder;->remoteToLocalEnabled:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setShowSystemOutputSwitcherOnCastButtonClick(Z)Landroidx/media3/cast/CastParams$Builder;
    .locals 0

    .line 88
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/cast/CastParams$Builder;->showSystemOutputSwitcherOnCastButtonClick:Ljava/lang/Boolean;

    return-object p0
.end method
