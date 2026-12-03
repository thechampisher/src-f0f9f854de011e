.class final Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;
.super Landroidx/media3/common/audio/BaseAudioProcessor;
.source "GunesAudioProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesAudioProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RealtimeStudioAudioProcessor"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGunesAudioProEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GunesAudioProEngine.kt\ncom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor\n*L\n1#1,960:1\n738#1,5:961\n738#1,5:966\n738#1,5:971\n738#1,5:976\n738#1,5:981\n*S KotlinDebug\n*F\n+ 1 GunesAudioProEngine.kt\ncom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor\n*L\n823#1:961,5\n824#1:966,5\n825#1:971,5\n826#1:976,5\n827#1:981,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020,H\u0014J\u0010\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\u0005H\u0002J\u0010\u00101\u001a\u00020/2\u0006\u00102\u001a\u00020\u0005H\u0002J \u00103\u001a\u00020/2\u0006\u00102\u001a\u00020\u00052\u0006\u00104\u001a\u0002052\u0006\u00106\u001a\u00020\'H\u0002J1\u00107\u001a\u00020\u001d2\u0006\u00108\u001a\u00020\u001d2\u0006\u00109\u001a\u00020\u00052\u0006\u0010:\u001a\u00020\u00122\u0006\u0010;\u001a\u00020\u00072\u0006\u0010<\u001a\u00020\u0007H\u0082\u0008J\u0010\u0010=\u001a\u00020/2\u0006\u0010>\u001a\u00020?H\u0016J\u0008\u0010@\u001a\u00020/H\u0014J\u0008\u0010A\u001a\u00020/H\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006B"
    }
    d2 = {
        "Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;",
        "Landroidx/media3/common/audio/BaseAudioProcessor;",
        "<init>",
        "()V",
        "maxCh",
        "",
        "z1Hpf",
        "",
        "z2Hpf",
        "z1Bass",
        "z2Bass",
        "z1Mud",
        "z2Mud",
        "z1Vocal",
        "z2Vocal",
        "z1Treble",
        "z2Treble",
        "cHpf",
        "Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;",
        "cBass",
        "cMud",
        "cVocal",
        "cTreble",
        "delayRingL",
        "delayRingR",
        "delayWritePos",
        "delayTapSamplesL",
        "delayTapSamplesR",
        "ambLpStateL",
        "",
        "ambLpStateR",
        "fastPeakEnv",
        "slowRmsEnv",
        "fastAttCoeff",
        "fastRelCoeff",
        "slowAttCoeff",
        "slowRelCoeff",
        "wetMixCurrent",
        "cachedGeneration",
        "",
        "cachedSampleRate",
        "frameBuf",
        "dryBuf",
        "onConfigure",
        "Landroidx/media3/common/audio/AudioProcessor$AudioFormat;",
        "inputAudioFormat",
        "ensureChannelArrays",
        "",
        "chCount",
        "configureDelayAndEnvelopeRates",
        "sr",
        "refreshCoefficientsIfNeeded",
        "p",
        "Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;",
        "gen",
        "processBiquadChannel",
        "x",
        "ch",
        "c",
        "z1",
        "z2",
        "queueInput",
        "inputBuffer",
        "Ljava/nio/ByteBuffer;",
        "onFlush",
        "onReset",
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
.field private ambLpStateL:F

.field private ambLpStateR:F

.field private final cBass:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

.field private final cHpf:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

.field private final cMud:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

.field private final cTreble:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

.field private final cVocal:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

.field private cachedGeneration:J

.field private cachedSampleRate:I

.field private delayRingL:[F

.field private delayRingR:[F

.field private delayTapSamplesL:I

.field private delayTapSamplesR:I

.field private delayWritePos:I

.field private final dryBuf:[F

.field private fastAttCoeff:F

.field private fastPeakEnv:F

.field private fastRelCoeff:F

.field private final frameBuf:[F

.field private maxCh:I

.field private slowAttCoeff:F

.field private slowRelCoeff:F

.field private slowRmsEnv:F

.field private wetMixCurrent:F

.field private z1Bass:[F

.field private z1Hpf:[F

.field private z1Mud:[F

.field private z1Treble:[F

.field private z1Vocal:[F

.field private z2Bass:[F

.field private z2Hpf:[F

.field private z2Mud:[F

.field private z2Treble:[F

.field private z2Vocal:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 631
    invoke-direct {p0}, Landroidx/media3/common/audio/BaseAudioProcessor;-><init>()V

    const/16 v0, 0x8

    .line 633
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->maxCh:I

    .line 634
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Hpf:[F

    .line 635
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Hpf:[F

    .line 636
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Bass:[F

    .line 637
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Bass:[F

    .line 638
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Mud:[F

    .line 639
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Mud:[F

    .line 640
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Vocal:[F

    .line 641
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Vocal:[F

    .line 642
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Treble:[F

    .line 643
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Treble:[F

    .line 645
    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cHpf:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    .line 646
    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cBass:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    .line 647
    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cMud:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    .line 648
    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cVocal:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    .line 649
    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cTreble:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    const/16 v0, 0x800

    .line 652
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingL:[F

    .line 653
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingR:[F

    const/16 v0, 0x208

    .line 655
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayTapSamplesL:I

    const/16 v0, 0x2c6

    .line 656
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayTapSamplesR:I

    const v0, 0x3d23d70a    # 0.04f

    .line 662
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRmsEnv:F

    const v0, 0x3dcccccd    # 0.1f

    .line 663
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastAttCoeff:F

    const v0, 0x3a83126f    # 0.001f

    .line 664
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastRelCoeff:F

    const v0, 0x3ba3d70a    # 0.005f

    .line 665
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowAttCoeff:F

    const v0, 0x3951b717    # 2.0E-4f

    .line 666
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRelCoeff:F

    const-wide/16 v0, -0x1

    .line 670
    iput-wide v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedGeneration:J

    const/4 v0, -0x1

    .line 671
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedSampleRate:I

    const/16 v0, 0x10

    .line 672
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    .line 673
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->dryBuf:[F

    return-void
.end method

.method private final configureDelayAndEnvelopeRates(I)V
    .locals 8

    int-to-float p1, p1

    const v0, 0x3d23d70a    # 0.04f

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 703
    invoke-static {v0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v0

    shl-int/lit8 v0, v0, 0x1

    const/16 v1, 0x800

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 704
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingL:[F

    array-length v1, v1

    if-eq v1, v0, :cond_0

    .line 705
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingL:[F

    .line 706
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingR:[F

    const/4 v1, 0x0

    .line 707
    iput v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayWritePos:I

    :cond_0
    const v1, 0x3c3c6a7f    # 0.0115f

    mul-float/2addr v1, p1

    .line 709
    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    add-int/lit8 v0, v0, -0x4

    const/16 v2, 0x40

    invoke-static {v1, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    iput v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayTapSamplesL:I

    const v1, 0x3c727bb3    # 0.0148f

    mul-float/2addr v1, p1

    .line 710
    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    const/16 v2, 0x50

    invoke-static {v1, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayTapSamplesR:I

    float-to-double v0, p1

    const-wide v2, 0x3f4a36e2eb1c432dL    # 8.0E-4

    mul-double/2addr v2, v0

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    div-double v2, v4, v2

    .line 713
    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double v2, v6, v2

    double-to-float p1, v2

    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastAttCoeff:F

    const-wide v2, 0x3fc1eb851eb851ecL    # 0.14

    mul-double/2addr v2, v0

    div-double v2, v4, v2

    .line 714
    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    sub-double v2, v6, v2

    double-to-float p1, v2

    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastRelCoeff:F

    const-wide v2, 0x3f96872b020c49baL    # 0.022

    mul-double/2addr v2, v0

    div-double v2, v4, v2

    .line 715
    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    sub-double v2, v6, v2

    double-to-float p1, v2

    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowAttCoeff:F

    const-wide v2, 0x3fd47ae147ae147bL    # 0.32

    mul-double/2addr v0, v2

    div-double/2addr v4, v0

    .line 716
    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    sub-double/2addr v6, v0

    double-to-float p1, v6

    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRelCoeff:F

    return-void
.end method

.method private final ensureChannelArrays(I)V
    .locals 1

    .line 692
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->maxCh:I

    if-le p1, v0, :cond_0

    .line 693
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->maxCh:I

    .line 694
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Hpf:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Hpf:[F

    .line 695
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Bass:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Bass:[F

    .line 696
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Mud:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Mud:[F

    .line 697
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Vocal:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Vocal:[F

    .line 698
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Treble:[F

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Treble:[F

    :cond_0
    return-void
.end method

.method private final processBiquadChannel(FILcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;[F[F)F
    .locals 3

    .line 738
    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity()Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    .line 739
    :cond_0
    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB0()F

    move-result v0

    mul-float/2addr v0, p1

    aget v1, p4, p2

    add-float/2addr v0, v1

    .line 740
    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB1()F

    move-result v1

    mul-float/2addr v1, p1

    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA1()F

    move-result v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    aget v2, p5, p2

    add-float/2addr v1, v2

    aput v1, p4, p2

    .line 741
    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB2()F

    move-result p4

    mul-float/2addr p4, p1

    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA2()F

    move-result p1

    mul-float/2addr p1, v0

    sub-float/2addr p4, p1

    aput p4, p5, p2

    return v0
.end method

.method private final refreshCoefficientsIfNeeded(ILcom/gunes/tv/GunesAudioProEngine$AudioDspParams;J)V
    .locals 3

    .line 720
    iget-wide v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedGeneration:J

    cmp-long v0, p3, v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedSampleRate:I

    if-ne p1, v0, :cond_0

    return-void

    .line 721
    :cond_0
    iput-wide p3, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedGeneration:J

    .line 722
    iput p1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedSampleRate:I

    int-to-float p1, p1

    .line 724
    iget-object p3, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cHpf:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    const/high16 p4, 0x42960000    # 75.0f

    invoke-virtual {p2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSubRumbleCut()F

    move-result v0

    const v1, 0x3f34fdf4    # 0.707f

    invoke-virtual {p3, p1, p4, v1, v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setHighPass(FFFF)V

    .line 725
    iget-object p3, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cBass:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    const p4, 0x3f3851ec    # 0.72f

    invoke-virtual {p2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getBassDb()F

    move-result v0

    const/high16 v2, 0x42b00000    # 88.0f

    invoke-virtual {p3, p1, v2, p4, v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setLowShelf(FFFF)V

    .line 726
    iget-object p3, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cMud:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    const p4, 0x3f933333    # 1.15f

    invoke-virtual {p2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getAntiMudCutDb()F

    move-result v0

    const v2, 0x43938000    # 295.0f

    invoke-virtual {p3, p1, v2, p4, v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setPeakingEq(FFFF)V

    .line 727
    iget-object p3, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cVocal:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    const p4, 0x3f6b851f    # 0.92f

    invoke-virtual {p2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getVocalPresenceDb()F

    move-result v0

    const v2, 0x4525a000    # 2650.0f

    invoke-virtual {p3, p1, v2, p4, v0}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setPeakingEq(FFFF)V

    .line 728
    iget-object p3, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cTreble:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    const p4, 0x45f3c000    # 7800.0f

    invoke-virtual {p2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getTrebleAirDb()F

    move-result p2

    invoke-virtual {p3, p1, p4, v1, p2}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->setHighShelf(FFFF)V

    return-void
.end method


# virtual methods
.method protected onConfigure(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .locals 3

    const-string v0, "inputAudioFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 676
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    const/4 v1, 0x2

    .line 677
    const-string v2, "NOT_SET"

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 678
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 680
    :cond_0
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    const/4 v1, 0x1

    if-gt v1, v0, :cond_2

    const/16 v1, 0x9

    if-ge v0, v1, :cond_2

    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    const/16 v1, 0x1f40

    if-ge v0, v1, :cond_1

    goto :goto_0

    .line 683
    :cond_1
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-static {v0}, Lcom/gunes/tv/GunesAudioProEngine;->access$setActiveSampleRateHz$p(I)V

    .line 684
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    invoke-static {v0}, Lcom/gunes/tv/GunesAudioProEngine;->access$setActiveChannelCount$p(I)V

    .line 685
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->ensureChannelArrays(I)V

    .line 686
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->configureDelayAndEnvelopeRates(I)V

    const/4 v0, -0x1

    .line 687
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedSampleRate:I

    return-object p1

    .line 681
    :cond_2
    :goto_0
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method protected onFlush()V
    .locals 12

    .line 936
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Hpf:[F

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    iget-object v6, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Hpf:[F

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 937
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Bass:[F

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    iget-object v6, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Bass:[F

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 938
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Mud:[F

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    iget-object v6, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Mud:[F

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 939
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Vocal:[F

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    iget-object v6, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Vocal:[F

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 940
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Treble:[F

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    iget-object v6, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Treble:[F

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 941
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingL:[F

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 942
    iget-object v6, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingR:[F

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    const/4 v0, 0x0

    .line 943
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayWritePos:I

    const/4 v0, 0x0

    .line 944
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->ambLpStateL:F

    .line 945
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->ambLpStateR:F

    .line 946
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastPeakEnv:F

    const v1, 0x3d23d70a    # 0.04f

    .line 947
    iput v1, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRmsEnv:F

    .line 948
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-static {v0}, Lcom/gunes/tv/GunesAudioProEngine;->access$setCurrentCompressionDb$p(F)V

    return-void
.end method

.method protected onReset()V
    .locals 2

    .line 952
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->onFlush()V

    .line 953
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/gunes/tv/GunesAudioProEngine;->access$setActiveSampleRateHz$p(I)V

    .line 954
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-static {v0}, Lcom/gunes/tv/GunesAudioProEngine;->access$setActiveChannelCount$p(I)V

    const-wide/16 v0, -0x1

    .line 955
    iput-wide v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedGeneration:J

    const/4 v0, -0x1

    .line 956
    iput v0, p0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cachedSampleRate:I

    return-void
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .locals 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "inputBuffer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 746
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 749
    :cond_0
    sget-object v3, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v3}, Lcom/gunes/tv/GunesAudioProEngine;->isProcessingActive()Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v3}, Lcom/gunes/tv/GunesAudioProEngine;->getCompareRawBypassActive()Z

    move-result v3

    if-nez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 751
    :goto_0
    const-string/jumbo v6, "replaceOutputBuffer(...)"

    const/4 v7, 0x0

    if-nez v3, :cond_2

    iget v8, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->wetMixCurrent:F

    const v9, 0x3a03126f    # 5.0E-4f

    cmpg-float v8, v8, v9

    if-gtz v8, :cond_2

    .line 752
    iput v7, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->wetMixCurrent:F

    .line 753
    sget-object v3, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-static {v7}, Lcom/gunes/tv/GunesAudioProEngine;->access$setCurrentCompressionDb$p(F)V

    .line 754
    invoke-virtual {v0, v2}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 755
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 756
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void

    .line 760
    :cond_2
    iget-object v8, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    const-string v9, "inputAudioFormat"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 761
    iget v9, v8, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    .line 762
    iget v10, v8, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    .line 763
    iget v8, v8, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    const/4 v11, 0x4

    if-ne v8, v11, :cond_3

    const/4 v8, 0x1

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_4

    move v13, v11

    goto :goto_2

    :cond_4
    const/4 v13, 0x2

    :goto_2
    mul-int/2addr v13, v9

    .line 766
    div-int v14, v2, v13

    if-gtz v14, :cond_5

    .line 768
    invoke-virtual {v0, v2}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 769
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 770
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void

    .line 774
    :cond_5
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine;->getActiveParams()Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object v2

    .line 775
    sget-object v15, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/16 v16, 0x0

    const/16 v17, 0x1

    invoke-virtual {v15}, Lcom/gunes/tv/GunesAudioProEngine;->getParamsGeneration()J

    move-result-wide v4

    invoke-direct {v0, v10, v2, v4, v5}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->refreshCoefficientsIfNeeded(ILcom/gunes/tv/GunesAudioProEngine$AudioDspParams;J)V

    mul-int/2addr v13, v14

    .line 777
    invoke-virtual {v0, v13}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 778
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 779
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_6

    move v3, v5

    goto :goto_3

    :cond_6
    move v3, v7

    :goto_3
    int-to-float v6, v10

    const v10, 0x3c75c28f    # 0.015f

    mul-float/2addr v6, v10

    const/high16 v10, 0x42800000    # 64.0f

    .line 782
    invoke-static {v6, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v6

    div-float v6, v5, v6

    .line 783
    iget-object v10, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingL:[F

    array-length v10, v10

    add-int/lit8 v10, v10, -0x1

    .line 785
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSubRumbleCut()F

    move-result v13

    const/high16 v15, 0x3f000000    # 0.5f

    cmpl-float v13, v13, v15

    if-lez v13, :cond_7

    .line 786
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSubRumbleCut()F

    move-result v13

    const/high16 v18, 0x3f400000    # 0.75f

    mul-float v13, v13, v18

    sub-float v13, v5, v13

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 v21, v8

    goto :goto_4

    :cond_7
    const/high16 v13, 0x41200000    # 10.0f

    move/from16 v18, v5

    move/from16 v19, v6

    float-to-double v5, v13

    .line 788
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getBassDb()F

    move-result v13

    const/high16 v20, 0x41a00000    # 20.0f

    div-float v13, v13, v20

    move/from16 v21, v8

    float-to-double v7, v13

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    const v6, 0x3e99999a    # 0.3f

    const v7, 0x400ccccd    # 2.2f

    invoke-static {v5, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v13

    .line 790
    :goto_4
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getCenterVocalFocus()F

    move-result v5

    const v6, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v6

    add-float v5, v5, v18

    .line 791
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSurroundWidth()F

    move-result v6

    const v7, 0x3f47ae14    # 0.78f

    mul-float/2addr v6, v7

    add-float v6, v6, v18

    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getCenterVocalFocus()F

    move-result v7

    const v8, 0x3e6147ae    # 0.22f

    mul-float/2addr v7, v8

    sub-float v7, v18, v7

    mul-float/2addr v6, v7

    .line 792
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getRoomAmbience()F

    move-result v7

    const v8, 0x3e75c28f    # 0.24f

    mul-float/2addr v7, v8

    .line 793
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getCenterVocalFocus()F

    move-result v8

    const v22, 0x3f147ae1    # 0.58f

    mul-float v8, v8, v22

    add-float v8, v8, v18

    .line 794
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSurroundWidth()F

    move-result v22

    mul-float v22, v22, v15

    add-float v22, v22, v18

    move/from16 v23, v11

    move/from16 v24, v15

    move/from16 v11, v16

    move/from16 v15, v18

    :goto_5
    if-ge v11, v14, :cond_22

    move/from16 v12, v16

    :goto_6
    if-ge v12, v9, :cond_9

    if-eqz v21, :cond_8

    .line 800
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    move-object/from16 v26, v2

    const/high16 v2, -0x40400000    # -1.5f

    move/from16 v27, v5

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v1, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    goto :goto_7

    :cond_8
    move-object/from16 v26, v2

    move/from16 v27, v5

    .line 802
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x47000000    # 32768.0f

    div-float/2addr v1, v2

    .line 804
    :goto_7
    iget-object v2, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aput v1, v2, v12

    .line 805
    iget-object v2, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->dryBuf:[F

    aput v1, v2, v12

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v26

    move/from16 v5, v27

    goto :goto_6

    :cond_9
    move-object/from16 v26, v2

    move/from16 v27, v5

    .line 809
    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->wetMixCurrent:F

    cmpg-float v2, v1, v3

    if-gez v2, :cond_a

    add-float v1, v1, v19

    .line 810
    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_8

    :cond_a
    sub-float v1, v1, v19

    .line 812
    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 809
    :goto_8
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->wetMixCurrent:F

    const/4 v1, 0x6

    .line 816
    invoke-static {v9, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    move/from16 v5, v16

    :goto_9
    if-ge v5, v2, :cond_11

    if-lt v9, v1, :cond_b

    const/4 v12, 0x3

    if-ne v5, v12, :cond_b

    move/from16 v28, v12

    .line 819
    iget-object v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aget v29, v12, v28

    mul-float v29, v29, v13

    aput v29, v12, v28

    goto/16 :goto_f

    .line 822
    :cond_b
    iget-object v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aget v12, v12, v5

    .line 823
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cHpf:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Hpf:[F

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Hpf:[F

    .line 961
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity()Z

    move-result v31

    if-eqz v31, :cond_c

    goto :goto_a

    .line 962
    :cond_c
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB0()F

    move-result v31

    mul-float v31, v31, v12

    aget v32, v30, v5

    add-float v31, v31, v32

    .line 963
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB1()F

    move-result v32

    mul-float v32, v32, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA1()F

    move-result v33

    mul-float v33, v33, v31

    sub-float v32, v32, v33

    aget v33, v1, v5

    add-float v32, v32, v33

    aput v32, v30, v5

    .line 964
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB2()F

    move-result v30

    mul-float v30, v30, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA2()F

    move-result v12

    mul-float v12, v12, v31

    sub-float v30, v30, v12

    aput v30, v1, v5

    move/from16 v12, v31

    .line 824
    :goto_a
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cBass:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Bass:[F

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Bass:[F

    .line 966
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity()Z

    move-result v31

    if-eqz v31, :cond_d

    goto :goto_b

    .line 967
    :cond_d
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB0()F

    move-result v31

    mul-float v31, v31, v12

    aget v32, v30, v5

    add-float v31, v31, v32

    .line 968
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB1()F

    move-result v32

    mul-float v32, v32, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA1()F

    move-result v33

    mul-float v33, v33, v31

    sub-float v32, v32, v33

    aget v33, v1, v5

    add-float v32, v32, v33

    aput v32, v30, v5

    .line 969
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB2()F

    move-result v30

    mul-float v30, v30, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA2()F

    move-result v12

    mul-float v12, v12, v31

    sub-float v30, v30, v12

    aput v30, v1, v5

    move/from16 v12, v31

    .line 825
    :goto_b
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cMud:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Mud:[F

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Mud:[F

    .line 971
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity()Z

    move-result v31

    if-eqz v31, :cond_e

    goto :goto_c

    .line 972
    :cond_e
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB0()F

    move-result v31

    mul-float v31, v31, v12

    aget v32, v30, v5

    add-float v31, v31, v32

    .line 973
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB1()F

    move-result v32

    mul-float v32, v32, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA1()F

    move-result v33

    mul-float v33, v33, v31

    sub-float v32, v32, v33

    aget v33, v1, v5

    add-float v32, v32, v33

    aput v32, v30, v5

    .line 974
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB2()F

    move-result v30

    mul-float v30, v30, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA2()F

    move-result v12

    mul-float v12, v12, v31

    sub-float v30, v30, v12

    aput v30, v1, v5

    move/from16 v12, v31

    .line 826
    :goto_c
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cVocal:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Vocal:[F

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Vocal:[F

    .line 976
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity()Z

    move-result v31

    if-eqz v31, :cond_f

    goto :goto_d

    .line 977
    :cond_f
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB0()F

    move-result v31

    mul-float v31, v31, v12

    aget v32, v30, v5

    add-float v31, v31, v32

    .line 978
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB1()F

    move-result v32

    mul-float v32, v32, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA1()F

    move-result v33

    mul-float v33, v33, v31

    sub-float v32, v32, v33

    aget v33, v1, v5

    add-float v32, v32, v33

    aput v32, v30, v5

    .line 979
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB2()F

    move-result v30

    mul-float v30, v30, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA2()F

    move-result v12

    mul-float v12, v12, v31

    sub-float v30, v30, v12

    aput v30, v1, v5

    move/from16 v12, v31

    .line 827
    :goto_d
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->cTreble:Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z1Treble:[F

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->z2Treble:[F

    .line 981
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->isIdentity()Z

    move-result v31

    if-eqz v31, :cond_10

    goto :goto_e

    .line 982
    :cond_10
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB0()F

    move-result v31

    mul-float v31, v31, v12

    aget v32, v30, v5

    add-float v31, v31, v32

    .line 983
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB1()F

    move-result v32

    mul-float v32, v32, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA1()F

    move-result v33

    mul-float v33, v33, v31

    sub-float v32, v32, v33

    aget v33, v1, v5

    add-float v32, v32, v33

    aput v32, v30, v5

    .line 984
    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getB2()F

    move-result v30

    mul-float v30, v30, v12

    invoke-virtual/range {v29 .. v29}, Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;->getA2()F

    move-result v12

    mul-float v12, v12, v31

    sub-float v30, v30, v12

    aput v30, v1, v5

    move/from16 v12, v31

    .line 828
    :goto_e
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aput v12, v1, v5

    :goto_f
    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x6

    goto/16 :goto_9

    :cond_11
    const v1, 0x3ca3d70a    # 0.02f

    const/4 v2, 0x2

    if-lt v9, v2, :cond_13

    .line 833
    iget-object v2, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aget v5, v2, v16

    .line 834
    aget v2, v2, v17

    add-float v12, v5, v2

    mul-float v12, v12, v24

    sub-float v29, v5, v2

    mul-float v29, v29, v24

    mul-float v12, v12, v27

    mul-float v29, v29, v6

    add-float v30, v12, v29

    sub-float v12, v12, v29

    .line 841
    invoke-virtual/range {v26 .. v26}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getRoomAmbience()F

    move-result v29

    cmpl-float v29, v29, v1

    if-lez v29, :cond_12

    move/from16 v29, v1

    .line 842
    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayWritePos:I

    move/from16 v31, v1

    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayTapSamplesL:I

    sub-int v1, v31, v1

    and-int/2addr v1, v10

    move/from16 v32, v1

    .line 843
    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayTapSamplesR:I

    sub-int v1, v31, v1

    and-int/2addr v1, v10

    move/from16 v33, v1

    .line 844
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingL:[F

    aget v32, v1, v32

    move-object/from16 v34, v1

    .line 845
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayRingR:[F

    aget v33, v1, v33

    move-object/from16 v35, v1

    .line 847
    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->ambLpStateL:F

    sub-float v36, v5, v1

    const v37, 0x3d23d70a    # 0.04f

    mul-float v36, v36, v37

    add-float v1, v1, v36

    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->ambLpStateL:F

    move/from16 v36, v1

    .line 848
    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->ambLpStateR:F

    sub-float v38, v2, v1

    mul-float v38, v38, v37

    add-float v1, v1, v38

    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->ambLpStateR:F

    sub-float v5, v5, v36

    const v36, 0x3e23d70a    # 0.16f

    mul-float v37, v33, v36

    add-float v5, v5, v37

    .line 849
    aput v5, v34, v31

    sub-float/2addr v2, v1

    mul-float v36, v36, v32

    sub-float v2, v2, v36

    .line 850
    aput v2, v35, v31

    add-int/lit8 v1, v31, 0x1

    and-int/2addr v1, v10

    .line 851
    iput v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->delayWritePos:I

    mul-float v33, v33, v7

    add-float v30, v30, v33

    mul-float v32, v32, v7

    add-float v12, v12, v32

    goto :goto_10

    :cond_12
    move/from16 v29, v1

    .line 857
    :goto_10
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aput v30, v1, v16

    .line 858
    aput v12, v1, v17

    const/4 v2, 0x6

    const/16 v25, 0x2

    if-lt v9, v2, :cond_14

    .line 861
    aget v2, v1, v25

    mul-float/2addr v2, v8

    aput v2, v1, v25

    .line 862
    aget v2, v1, v23

    mul-float v2, v2, v22

    aput v2, v1, v23

    const/4 v2, 0x5

    .line 863
    aget v5, v1, v2

    mul-float v5, v5, v22

    aput v5, v1, v2

    goto :goto_11

    :cond_13
    move/from16 v29, v1

    move/from16 v25, v2

    .line 868
    :cond_14
    :goto_11
    invoke-virtual/range {v26 .. v26}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getMakeupGain()F

    move-result v1

    .line 869
    invoke-virtual/range {v26 .. v26}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getNightLeveler()F

    move-result v2

    cmpl-float v2, v2, v29

    if-lez v2, :cond_1c

    move/from16 v5, v16

    const/4 v2, 0x0

    :goto_12
    if-ge v5, v9, :cond_16

    .line 872
    iget-object v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aget v12, v12, v5

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpl-float v28, v12, v2

    if-lez v28, :cond_15

    move v2, v12

    :cond_15
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    .line 875
    :cond_16
    iget v5, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastPeakEnv:F

    cmpl-float v12, v2, v5

    if-lez v12, :cond_17

    iget v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastAttCoeff:F

    goto :goto_13

    :cond_17
    iget v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastRelCoeff:F

    :goto_13
    sub-float v28, v2, v5

    mul-float v12, v12, v28

    add-float/2addr v5, v12

    iput v5, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastPeakEnv:F

    .line 876
    iget v5, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRmsEnv:F

    cmpl-float v12, v2, v5

    if-lez v12, :cond_18

    iget v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowAttCoeff:F

    goto :goto_14

    :cond_18
    iget v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRelCoeff:F

    :goto_14
    sub-float/2addr v2, v5

    mul-float/2addr v12, v2

    add-float/2addr v5, v12

    iput v5, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRmsEnv:F

    .line 878
    invoke-virtual/range {v26 .. v26}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getNightLeveler()F

    move-result v2

    .line 881
    iget v5, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRmsEnv:F

    const v12, 0x3b656042    # 0.0035f

    cmpl-float v28, v5, v12

    if-lez v28, :cond_19

    const v28, 0x3e4ccccd    # 0.2f

    cmpg-float v29, v5, v28

    if-gez v29, :cond_19

    sub-float v5, v28, v5

    div-float v5, v5, v28

    move/from16 v29, v1

    move/from16 v28, v12

    move/from16 v1, v18

    const/4 v12, 0x0

    .line 882
    invoke-static {v5, v12, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    .line 883
    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->slowRmsEnv:F

    sub-float v1, v1, v28

    const v20, 0x3c449ba6    # 0.012f

    div-float v1, v1, v20

    move/from16 v28, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v12, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    const v12, 0x3f933333    # 1.15f

    mul-float v12, v12, v28

    mul-float/2addr v12, v5

    mul-float/2addr v12, v1

    add-float v1, v12, v2

    goto :goto_15

    :cond_19
    move/from16 v29, v1

    move/from16 v28, v2

    const/high16 v1, 0x3f800000    # 1.0f

    .line 890
    :goto_15
    iget v2, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->fastPeakEnv:F

    mul-float/2addr v2, v1

    mul-float v2, v2, v29

    const/high16 v5, 0x3e800000    # 0.25f

    cmpl-float v12, v2, v5

    if-lez v12, :cond_1a

    sub-float v12, v2, v5

    const v30, 0x3f4ccccd    # 0.8f

    mul-float v28, v28, v30

    move/from16 v30, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v18, v5, v28

    mul-float v12, v12, v18

    add-float v12, v12, v30

    div-float/2addr v12, v2

    const v2, 0x3e3851ec    # 0.18f

    .line 893
    invoke-static {v12, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    cmpg-float v5, v2, v15

    if-gez v5, :cond_1b

    move v15, v2

    goto :goto_16

    :cond_1a
    const/high16 v2, 0x3f800000    # 1.0f

    :cond_1b
    :goto_16
    mul-float/2addr v1, v2

    mul-float v1, v1, v29

    goto :goto_17

    :cond_1c
    move/from16 v29, v1

    .line 902
    :goto_17
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine;->getLivePcmTapListener()Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 903
    sget-object v5, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v5}, Lcom/gunes/tv/GunesAudioProEngine;->getActiveSampleRateHz()I

    move-result v5

    if-lez v5, :cond_1e

    move/from16 v5, v16

    const/4 v12, 0x0

    :goto_18
    if-ge v5, v9, :cond_1d

    move/from16 v28, v1

    .line 906
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->dryBuf:[F

    aget v1, v1, v5

    add-float/2addr v12, v1

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, v28

    goto :goto_18

    :cond_1d
    move/from16 v28, v1

    int-to-float v1, v9

    div-float/2addr v12, v1

    .line 908
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine;->getActiveSampleRateHz()I

    move-result v1

    invoke-interface {v2, v12, v1}, Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;->onRawPcmFrame(FI)V

    goto :goto_19

    :cond_1e
    move/from16 v28, v1

    .line 910
    :goto_19
    iget v1, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->wetMixCurrent:F

    const/high16 v18, 0x3f800000    # 1.0f

    sub-float v5, v18, v1

    move/from16 v2, v16

    :goto_1a
    if-ge v2, v9, :cond_21

    .line 913
    iget-object v12, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->dryBuf:[F

    aget v12, v12, v2

    move/from16 v29, v1

    .line 914
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    move/from16 v30, v2

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;->frameBuf:[F

    aget v2, v2, v30

    mul-float v2, v2, v28

    invoke-virtual {v1, v2}, Lcom/gunes/tv/GunesAudioProEngine;->softLimitSample$app_release(F)F

    move-result v1

    const v2, 0x3f7fbe77    # 0.999f

    cmpl-float v2, v29, v2

    if-ltz v2, :cond_1f

    goto :goto_1b

    :cond_1f
    mul-float/2addr v12, v5

    mul-float v1, v1, v29

    add-float/2addr v1, v12

    :goto_1b
    if-eqz v21, :cond_20

    .line 917
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    goto :goto_1c

    :cond_20
    const v2, 0x46fffe00    # 32767.0f

    mul-float/2addr v1, v2

    .line 919
    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    const/16 v2, -0x8000

    const/16 v12, 0x7fff

    invoke-static {v1, v2, v12}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    int-to-short v1, v1

    .line 920
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    :goto_1c
    add-int/lit8 v2, v30, 0x1

    move/from16 v1, v29

    goto :goto_1a

    :cond_21
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v26

    move/from16 v5, v27

    goto/16 :goto_5

    :cond_22
    const v1, 0x3f7d70a4    # 0.99f

    cmpg-float v1, v15, v1

    if-gez v1, :cond_23

    float-to-double v1, v15

    .line 926
    invoke-static {v1, v2}, Ljava/lang/Math;->log10(D)D

    move-result-wide v1

    const-wide/high16 v5, -0x3fcc000000000000L    # -20.0

    mul-double/2addr v1, v5

    double-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    const/4 v12, 0x0

    invoke-static {v1, v12, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 927
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine;->getCurrentCompressionDb()F

    move-result v2

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v2, v3

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    invoke-static {v2}, Lcom/gunes/tv/GunesAudioProEngine;->access$setCurrentCompressionDb$p(F)V

    goto :goto_1d

    .line 929
    :cond_23
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine;->getCurrentCompressionDb()F

    move-result v1

    const v2, 0x3f51eb85    # 0.82f

    mul-float/2addr v1, v2

    invoke-static {v1}, Lcom/gunes/tv/GunesAudioProEngine;->access$setCurrentCompressionDb$p(F)V

    .line 932
    :goto_1d
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method
