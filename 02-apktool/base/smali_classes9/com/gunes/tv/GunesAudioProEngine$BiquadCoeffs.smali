.class public final Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;
.super Ljava/lang/Object;
.source "GunesAudioProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesAudioProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BiquadCoeffs"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\n\u0008\u0001\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0019\u001a\u00020\u001bJ&\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u0005J&\u0010!\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010\"\u001a\u00020\u0005J&\u0010#\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010\"\u001a\u00020\u0005J&\u0010$\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010\"\u001a\u00020\u0005R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\"\u0004\u0008\u000c\u0010\tR\u001a\u0010\r\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u0007\"\u0004\u0008\u000f\u0010\tR\u001a\u0010\u0010\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0007\"\u0004\u0008\u0012\u0010\tR\u001a\u0010\u0013\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0007\"\u0004\u0008\u0015\u0010\tR\u001a\u0010\u0016\u001a\u00020\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0018\"\u0004\u0008\u0019\u0010\u001a\u00a8\u0006%"
    }
    d2 = {
        "Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;",
        "",
        "<init>",
        "()V",
        "b0",
        "",
        "getB0",
        "()F",
        "setB0",
        "(F)V",
        "b1",
        "getB1",
        "setB1",
        "b2",
        "getB2",
        "setB2",
        "a1",
        "getA1",
        "setA1",
        "a2",
        "getA2",
        "setA2",
        "isIdentity",
        "",
        "()Z",
        "setIdentity",
        "(Z)V",
        "",
        "setHighPass",
        "fs",
        "freqHz",
        "q",
        "mixStrength",
        "setLowShelf",
        "gainDb",
        "setHighShelf",
        "setPeakingEq",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private a1:F

.field private a2:F

.field private b0:F

.field private b1:F

.field private b2:F

.field private isIdentity:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 530
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 531
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    const/4 v0, 0x1

    .line 536
    iput-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return-void
.end method


# virtual methods
.method public final getA1()F
    .locals 1

    .line 534
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a1:F

    return v0
.end method

.method public final getA2()F
    .locals 1

    .line 535
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a2:F

    return v0
.end method

.method public final getB0()F
    .locals 1

    .line 531
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    return v0
.end method

.method public final getB1()F
    .locals 1

    .line 532
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b1:F

    return v0
.end method

.method public final getB2()F
    .locals 1

    .line 533
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b2:F

    return v0
.end method

.method public final isIdentity()Z
    .locals 1

    .line 536
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return v0
.end method

.method public final setA1(F)V
    .locals 0

    .line 534
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a1:F

    return-void
.end method

.method public final setA2(F)V
    .locals 0

    .line 535
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a2:F

    return-void
.end method

.method public final setB0(F)V
    .locals 0

    .line 531
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    return-void
.end method

.method public final setB1(F)V
    .locals 0

    .line 532
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b1:F

    return-void
.end method

.method public final setB2(F)V
    .locals 0

    .line 533
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b2:F

    return-void
.end method

.method public final setHighPass(FFFF)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p4

    const v3, 0x3ca3d70a    # 0.02f

    cmpg-float v3, v2, v3

    if-lez v3, :cond_1

    const/high16 v3, 0x45fa0000    # 8000.0f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v1

    const/high16 v4, 0x41f00000    # 30.0f

    move/from16 v5, p2

    .line 548
    invoke-static {v5, v4, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v6, v3

    mul-double/2addr v6, v4

    float-to-double v3, v1

    div-double/2addr v6, v3

    .line 550
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    .line 551
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const v1, 0x3e4ccccd    # 0.2f

    move/from16 v7, p3

    invoke-static {v7, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v1

    float-to-double v7, v1

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    mul-double/2addr v7, v9

    div-double/2addr v5, v7

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    add-double v9, v5, v7

    add-double v11, v3, v7

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v13, v11

    div-double/2addr v13, v9

    neg-double v11, v11

    div-double/2addr v11, v9

    const/4 v1, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    .line 556
    invoke-static {v2, v1, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    float-to-double v1, v1

    sub-double v15, v7, v1

    mul-double/2addr v13, v1

    move-wide/from16 p1, v7

    add-double v7, v15, v13

    double-to-float v7, v7

    .line 558
    iput v7, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    mul-double/2addr v11, v1

    double-to-float v7, v11

    .line 559
    iput v7, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b1:F

    double-to-float v7, v13

    .line 560
    iput v7, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b2:F

    const-wide/high16 v7, -0x4000000000000000L    # -2.0

    mul-double/2addr v3, v7

    div-double/2addr v3, v9

    mul-double/2addr v3, v1

    double-to-float v3, v3

    .line 561
    iput v3, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a1:F

    sub-double v7, p1, v5

    div-double/2addr v7, v9

    mul-double/2addr v7, v1

    double-to-float v1, v7

    .line 562
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a2:F

    const/4 v1, 0x0

    .line 563
    iput-boolean v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return-void

    .line 545
    :cond_1
    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setIdentity()V

    return-void
.end method

.method public final setHighShelf(FFFF)V
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 589
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3e19999a    # 0.15f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_1

    const/high16 v2, 0x45fa0000    # 8000.0f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_0

    goto/16 :goto_0

    :cond_0
    move/from16 v2, p4

    float-to-double v2, v2

    const-wide/high16 v4, 0x4044000000000000L    # 40.0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    .line 593
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v4, v1

    const/high16 v5, 0x447a0000    # 1000.0f

    move/from16 v6, p2

    .line 594
    invoke-static {v6, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v7, v4

    mul-double/2addr v7, v5

    float-to-double v4, v1

    div-double/2addr v7, v4

    .line 596
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    .line 597
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const/high16 v1, 0x3e800000    # 0.25f

    move/from16 v8, p3

    .line 598
    invoke-static {v8, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v1

    float-to-double v8, v1

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v10

    div-double/2addr v6, v8

    .line 599
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    mul-double/2addr v8, v10

    mul-double/2addr v8, v6

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    add-double v12, v2, v6

    sub-double v6, v2, v6

    mul-double v14, v6, v4

    sub-double v16, v12, v14

    add-double v18, v16, v8

    add-double/2addr v14, v12

    add-double v20, v14, v8

    mul-double v20, v20, v2

    move-wide/from16 p1, v10

    div-double v10, v20, v18

    double-to-float v1, v10

    .line 602
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    const-wide/high16 v10, -0x4000000000000000L    # -2.0

    mul-double/2addr v10, v2

    mul-double/2addr v12, v4

    add-double v4, v6, v12

    mul-double/2addr v10, v4

    div-double v10, v10, v18

    double-to-float v1, v10

    .line 603
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b1:F

    sub-double/2addr v14, v8

    mul-double/2addr v2, v14

    div-double v2, v2, v18

    double-to-float v1, v2

    .line 604
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b2:F

    sub-double/2addr v6, v12

    mul-double v6, v6, p1

    div-double v6, v6, v18

    double-to-float v1, v6

    .line 605
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a1:F

    sub-double v16, v16, v8

    div-double v1, v16, v18

    double-to-float v1, v1

    .line 606
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a2:F

    const/4 v1, 0x0

    .line 607
    iput-boolean v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return-void

    .line 590
    :cond_1
    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setIdentity()V

    return-void
.end method

.method public final setIdentity()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 539
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b1:F

    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b2:F

    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a1:F

    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a2:F

    const/4 v0, 0x1

    .line 540
    iput-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return-void
.end method

.method public final setIdentity(Z)V
    .locals 0

    .line 536
    iput-boolean p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return-void
.end method

.method public final setLowShelf(FFFF)V
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 567
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3e19999a    # 0.15f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_1

    const/high16 v2, 0x45fa0000    # 8000.0f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_0

    goto/16 :goto_0

    :cond_0
    move/from16 v2, p4

    float-to-double v2, v2

    const-wide/high16 v4, 0x4044000000000000L    # 40.0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    .line 571
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v4, v1

    const/high16 v5, 0x420c0000    # 35.0f

    move/from16 v6, p2

    .line 572
    invoke-static {v6, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v7, v4

    mul-double/2addr v7, v5

    float-to-double v4, v1

    div-double/2addr v7, v4

    .line 574
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    .line 575
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const/high16 v1, 0x3e800000    # 0.25f

    move/from16 v8, p3

    .line 576
    invoke-static {v8, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v1

    float-to-double v8, v1

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v10

    div-double/2addr v6, v8

    .line 577
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    mul-double/2addr v8, v10

    mul-double/2addr v8, v6

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    add-double v12, v2, v6

    sub-double v6, v2, v6

    mul-double v14, v6, v4

    add-double v16, v12, v14

    add-double v18, v16, v8

    sub-double v14, v12, v14

    add-double v20, v14, v8

    mul-double v20, v20, v2

    move-wide/from16 p1, v10

    div-double v10, v20, v18

    double-to-float v1, v10

    .line 580
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    mul-double v10, v2, p1

    mul-double/2addr v12, v4

    sub-double v4, v6, v12

    mul-double/2addr v10, v4

    div-double v10, v10, v18

    double-to-float v1, v10

    .line 581
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b1:F

    sub-double/2addr v14, v8

    mul-double/2addr v2, v14

    div-double v2, v2, v18

    double-to-float v1, v2

    .line 582
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b2:F

    const-wide/high16 v1, -0x4000000000000000L    # -2.0

    add-double/2addr v6, v12

    mul-double/2addr v6, v1

    div-double v6, v6, v18

    double-to-float v1, v6

    .line 583
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a1:F

    sub-double v16, v16, v8

    div-double v1, v16, v18

    double-to-float v1, v1

    .line 584
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a2:F

    const/4 v1, 0x0

    .line 585
    iput-boolean v1, v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return-void

    .line 568
    :cond_1
    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setIdentity()V

    return-void
.end method

.method public final setPeakingEq(FFFF)V
    .locals 8

    .line 611
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3e19999a    # 0.15f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    const/high16 v0, 0x45fa0000    # 8000.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    float-to-double v0, p4

    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    .line 615
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const p4, 0x3ee147ae    # 0.44f

    mul-float/2addr p4, p1

    const/high16 v2, 0x42a00000    # 80.0f

    .line 616
    invoke-static {p2, v2, p4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v4, p2

    mul-double/2addr v4, v2

    float-to-double p1, p1

    div-double/2addr v4, p1

    .line 618
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide p1

    .line 619
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const/high16 p4, 0x3e800000    # 0.25f

    invoke-static {p3, p4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result p3

    float-to-double p3, p3

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr p3, v4

    div-double/2addr v2, p3

    div-double p3, v2, v0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double v6, p3, v4

    mul-double/2addr v2, v0

    add-double v0, v2, v4

    div-double/2addr v0, v6

    double-to-float v0, v0

    .line 622
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b0:F

    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    mul-double/2addr p1, v0

    div-double/2addr p1, v6

    double-to-float p1, p1

    .line 623
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b1:F

    sub-double v0, v4, v2

    div-double/2addr v0, v6

    double-to-float p2, v0

    .line 624
    iput p2, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->b2:F

    .line 625
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a1:F

    sub-double/2addr v4, p3

    div-double/2addr v4, v6

    double-to-float p1, v4

    .line 626
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->a2:F

    const/4 p1, 0x0

    .line 627
    iput-boolean p1, p0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity:Z

    return-void

    .line 612
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setIdentity()V

    return-void
.end method
