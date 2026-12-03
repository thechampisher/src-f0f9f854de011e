.class final Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;
.super Ljava/lang/Object;
.source "GunesVisionProEngine.kt"

# interfaces
.implements Landroidx/media3/effect/GlEffect;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesVisionProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VisionProGlEffect"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005H\u0016J\u0018\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0003H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;",
        "Landroidx/media3/effect/GlEffect;",
        "useLiteShader",
        "",
        "poolCapacity",
        "",
        "<init>",
        "(ZI)V",
        "isNoOp",
        "inputWidth",
        "inputHeight",
        "toGlShaderProgram",
        "Landroidx/media3/effect/GlShaderProgram;",
        "context",
        "Landroid/content/Context;",
        "useHdr",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final poolCapacity:I

.field private final useLiteShader:Z


# direct methods
.method public constructor <init>(ZI)V
    .locals 0

    .line 1049
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1050
    iput-boolean p1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;->useLiteShader:Z

    .line 1051
    iput p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;->poolCapacity:I

    return-void
.end method


# virtual methods
.method public isNoOp(II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public toGlShaderProgram(Landroid/content/Context;Z)Landroidx/media3/effect/GlShaderProgram;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1056
    new-instance p1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;

    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;->useLiteShader:Z

    iget v1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;->poolCapacity:I

    invoke-direct {p1, p2, v0, v1}, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;-><init>(ZZI)V

    check-cast p1, Landroidx/media3/effect/GlShaderProgram;

    return-object p1
.end method
