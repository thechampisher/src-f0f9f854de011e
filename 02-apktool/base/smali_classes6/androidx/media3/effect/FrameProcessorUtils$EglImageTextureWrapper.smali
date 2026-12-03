.class public final Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;
.super Ljava/lang/Object;
.source "FrameProcessorUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/FrameProcessorUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EglImageTextureWrapper"
.end annotation


# instance fields
.field final eglImage:J

.field final fboId:I

.field final outputTexId:I

.field final texId:I


# direct methods
.method constructor <init>(JII)V
    .locals 6

    move v5, p3

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    .line 74
    invoke-direct/range {v0 .. v5}, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;-><init>(JIII)V

    return-void
.end method

.method private constructor <init>(JIII)V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-wide p1, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->eglImage:J

    .line 79
    iput p3, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->texId:I

    .line 80
    iput p4, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->fboId:I

    .line 81
    iput p5, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->outputTexId:I

    return-void
.end method


# virtual methods
.method public withOutputTexId(I)Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;
    .locals 6

    .line 85
    new-instance v0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;

    iget-wide v1, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->eglImage:J

    iget v3, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->texId:I

    iget v4, p0, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;->fboId:I

    move v5, p1

    invoke-direct/range {v0 .. v5}, Landroidx/media3/effect/FrameProcessorUtils$EglImageTextureWrapper;-><init>(JIII)V

    return-object v0
.end method
