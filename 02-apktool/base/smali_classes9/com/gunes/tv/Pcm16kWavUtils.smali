.class public final Lcom/gunes/tv/Pcm16kWavUtils;
.super Ljava/lang/Object;
.source "AiSubtitleProviderClients.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0017\n\u0002\u0008\u0003\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u0013B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u0005J\u001e\u0010\u000b\u001a\u00020\t2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0005J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/gunes/tv/Pcm16kWavUtils;",
        "",
        "<init>",
        "()V",
        "TARGET_SAMPLE_RATE",
        "",
        "analyzeSpeechActivity",
        "Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;",
        "pcm16Mono",
        "",
        "count",
        "resampleMonoFloatTo16kShort",
        "inputMono",
        "",
        "inputCount",
        "inputSampleRateHz",
        "encodePcm16MonoToWav",
        "",
        "sampleCount",
        "SpeechActivityResult",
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
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

.field public static final TARGET_SAMPLE_RATE:I = 0x3e80


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/Pcm16kWavUtils;

    invoke-direct {v0}, Lcom/gunes/tv/Pcm16kWavUtils;-><init>()V

    sput-object v0, Lcom/gunes/tv/Pcm16kWavUtils;->INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic analyzeSpeechActivity$default(Lcom/gunes/tv/Pcm16kWavUtils;[SIILjava/lang/Object;)Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 63
    array-length p2, p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/Pcm16kWavUtils;->analyzeSpeechActivity([SI)Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic encodePcm16MonoToWav$default(Lcom/gunes/tv/Pcm16kWavUtils;[SIILjava/lang/Object;)[B
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 149
    array-length p2, p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/Pcm16kWavUtils;->encodePcm16MonoToWav([SI)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final analyzeSpeechActivity([SI)Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;
    .locals 20

    move-object/from16 v0, p1

    const-string v1, "pcm16Mono"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    array-length v1, v0

    move/from16 v2, p2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0xfa0

    if-ge v1, v2, :cond_0

    .line 66
    new-instance v3, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const-wide/16 v4, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;-><init>(DDZ)V

    return-object v3

    :cond_0
    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x1

    if-ge v5, v1, :cond_4

    add-int/lit16 v11, v5, 0x320

    .line 76
    invoke-static {v11, v1}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 78
    aget-short v12, v0, v5

    move v13, v5

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    :goto_1
    if-ge v13, v11, :cond_1

    .line 81
    aget-short v2, v0, v13

    int-to-double v3, v2

    const-wide/high16 v18, 0x40e0000000000000L    # 32768.0

    div-double v3, v3, v18

    mul-double/2addr v3, v3

    add-double/2addr v14, v3

    sub-int v3, v2, v12

    int-to-double v3, v3

    div-double v3, v3, v18

    mul-double/2addr v3, v3

    add-double v16, v16, v3

    add-int/lit8 v13, v13, 0x1

    move v12, v2

    goto :goto_1

    :cond_1
    add-double/2addr v6, v14

    sub-int v2, v11, v5

    .line 89
    invoke-static {v2, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    int-to-double v2, v2

    div-double/2addr v14, v2

    .line 90
    invoke-static {v14, v15}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    div-double v16, v16, v2

    .line 91
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    add-int/lit8 v8, v8, 0x1

    const-wide v12, 0x3f7a9fbe76c8b439L    # 0.0065

    cmpl-double v10, v4, v12

    if-gez v10, :cond_2

    const-wide v12, 0x3f6f212d77318fc5L    # 0.0038

    cmpl-double v4, v4, v12

    if-ltz v4, :cond_3

    const-wide v4, 0x3f6205bc01a36e2fL    # 0.0022

    cmpl-double v2, v2, v4

    if-ltz v2, :cond_3

    :cond_2
    add-int/lit8 v9, v9, 0x1

    :cond_3
    move v5, v11

    goto :goto_0

    :cond_4
    int-to-double v0, v1

    div-double/2addr v6, v0

    .line 100
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    if-lez v8, :cond_5

    int-to-double v3, v9

    int-to-double v5, v8

    div-double/2addr v3, v5

    goto :goto_2

    :cond_5
    const-wide/16 v3, 0x0

    :goto_2
    const-wide v5, 0x3f6a36e2eb1c432dL    # 0.0032

    cmpl-double v0, v1, v5

    if-ltz v0, :cond_6

    const-wide v5, 0x3fa999999999999aL    # 0.05

    cmpl-double v0, v3, v5

    if-ltz v0, :cond_6

    move v5, v10

    goto :goto_3

    :cond_6
    const/4 v5, 0x0

    .line 103
    :goto_3
    new-instance v0, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;-><init>(DDZ)V

    return-object v0
.end method

.method public final encodePcm16MonoToWav([SI)[B
    .locals 6

    const-string v0, "pcm16Mono"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    array-length v0, p1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    mul-int/lit8 v1, p2, 0x2

    add-int/lit8 v2, v1, 0x2c

    .line 153
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/16 v3, 0x52

    .line 156
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x49

    .line 157
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x46

    .line 158
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 159
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v1, 0x24

    .line 160
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 v3, 0x57

    .line 161
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x41

    .line 162
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x56

    .line 163
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x45

    .line 164
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x66

    .line 167
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x6d

    .line 168
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x74

    .line 169
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v4, 0x20

    .line 170
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v4, 0x10

    .line 171
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v5, 0x1

    .line 172
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 173
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 v5, 0x3e80

    .line 174
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 v5, 0x7d00

    .line 175
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v5, 0x2

    .line 176
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 177
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 v4, 0x64

    .line 180
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v4, 0x61

    .line 181
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 182
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 183
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 184
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_0
    if-ge v0, p2, :cond_0

    .line 187
    aget-short v1, p1, v0

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 189
    :cond_0
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const-string p2, "array(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final resampleMonoFloatTo16kShort([FII)[S
    .locals 16

    move-object/from16 v0, p1

    move/from16 v1, p3

    const-string v2, "inputMono"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    array-length v2, v0

    move/from16 v3, p2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_6

    if-gtz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const/16 v4, 0x3e80

    const/16 v5, 0x7fff

    const/16 v6, -0x8000

    const v7, 0x46fffe00    # 32767.0f

    if-ne v1, v4, :cond_2

    .line 118
    new-array v1, v2, [S

    :goto_0
    if-ge v3, v2, :cond_1

    .line 119
    aget v4, v0, v3

    mul-float/2addr v4, v7

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    invoke-static {v4, v6, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    int-to-short v4, v4

    aput-short v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1

    :cond_2
    int-to-double v8, v1

    const-wide v10, 0x40cf400000000000L    # 16000.0

    div-double/2addr v8, v10

    int-to-double v10, v2

    div-double/2addr v10, v8

    double-to-int v1, v10

    const/4 v4, 0x1

    .line 123
    invoke-static {v1, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    .line 124
    new-array v10, v1, [S

    double-to-int v11, v8

    .line 125
    invoke-static {v11, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    move v11, v3

    :goto_1
    if-ge v11, v1, :cond_5

    int-to-double v12, v11

    mul-double/2addr v12, v8

    double-to-int v14, v12

    add-int/lit8 v15, v2, -0x1

    .line 129
    invoke-static {v14, v3, v15}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    move/from16 p2, v7

    const/4 v7, 0x2

    if-lt v4, v7, :cond_4

    add-int v7, v14, v4

    .line 132
    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v12, 0x0

    move v13, v14

    :goto_2
    if-ge v13, v7, :cond_3

    .line 134
    aget v15, v0, v13

    add-float/2addr v12, v15

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_3
    sub-int/2addr v7, v14

    int-to-float v7, v7

    div-float/2addr v12, v7

    move/from16 p3, v4

    goto :goto_3

    :cond_4
    add-int/lit8 v7, v14, 0x1

    .line 137
    invoke-static {v7, v15}, Ljava/lang/Math;->min(II)I

    move-result v7

    move/from16 p3, v4

    int-to-double v3, v14

    sub-double/2addr v12, v3

    double-to-float v3, v12

    .line 139
    aget v4, v0, v14

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v12, v3

    mul-float/2addr v4, v12

    aget v7, v0, v7

    mul-float/2addr v7, v3

    add-float v12, v4, v7

    :goto_3
    mul-float v12, v12, p2

    .line 141
    invoke-static {v12}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v3

    invoke-static {v3, v6, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    int-to-short v3, v3

    aput-short v3, v10, v11

    add-int/lit8 v11, v11, 0x1

    move/from16 v7, p2

    move/from16 v4, p3

    const/4 v3, 0x0

    goto :goto_1

    :cond_5
    return-object v10

    :cond_6
    :goto_4
    move v15, v3

    .line 116
    new-array v0, v15, [S

    return-object v0
.end method
