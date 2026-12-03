.class final Landroidx/media3/effect/GlCompositionFrame;
.super Ljava/lang/Object;
.source "GlCompositionFrame.java"


# instance fields
.field public final glTextureInfo:Landroidx/media3/common/GlTextureInfo;

.field public final overlaySettings:Landroidx/media3/common/OverlaySettings;

.field public final transformationMatrix:[F


# direct methods
.method public constructor <init>(Landroidx/media3/common/GlTextureInfo;Landroidx/media3/common/OverlaySettings;)V
    .locals 1

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, p1, p2, v0}, Landroidx/media3/effect/GlCompositionFrame;-><init>(Landroidx/media3/common/GlTextureInfo;Landroidx/media3/common/OverlaySettings;[F)V

    return-void
.end method

.method public constructor <init>(Landroidx/media3/common/GlTextureInfo;Landroidx/media3/common/OverlaySettings;[F)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Landroidx/media3/effect/GlCompositionFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    .line 39
    iput-object p2, p0, Landroidx/media3/effect/GlCompositionFrame;->overlaySettings:Landroidx/media3/common/OverlaySettings;

    .line 40
    iput-object p3, p0, Landroidx/media3/effect/GlCompositionFrame;->transformationMatrix:[F

    return-void
.end method
