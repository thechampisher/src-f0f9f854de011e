.class public final Landroidx/media3/extractor/Av1Config;
.super Ljava/lang/Object;
.source "Av1Config.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Av1Config"


# instance fields
.field public final bitdepth:I

.field public final codecs:Ljava/lang/String;

.field public final colorRange:I

.field public final colorSpace:I

.field public final colorTransfer:I


# direct methods
.method private constructor <init>(ILjava/lang/String;)V
    .locals 6

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v3, -0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    .line 229
    invoke-direct/range {v0 .. v5}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;III)V

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;III)V
    .locals 0

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 243
    iput p1, p0, Landroidx/media3/extractor/Av1Config;->bitdepth:I

    .line 244
    iput-object p2, p0, Landroidx/media3/extractor/Av1Config;->codecs:Ljava/lang/String;

    .line 245
    iput p3, p0, Landroidx/media3/extractor/Av1Config;->colorSpace:I

    .line 246
    iput p4, p0, Landroidx/media3/extractor/Av1Config;->colorRange:I

    .line 247
    iput p5, p0, Landroidx/media3/extractor/Av1Config;->colorTransfer:I

    return-void
.end method

.method private static buildCodecString(IIZI)Ljava/lang/String;
    .locals 2

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "av01."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%02d"

    invoke-static {v1, p1}, Landroidx/media3/common/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    .line 223
    const-string p1, "H"

    goto :goto_0

    :cond_0
    const-string p1, "M"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Landroidx/media3/common/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parse([B)Landroidx/media3/extractor/Av1Config;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    const-string v0, "Unsupported obu_type: "

    const-string v1, "Unsupported av1C version: "

    .line 84
    :try_start_0
    new-instance v2, Landroidx/media3/common/util/ParsableBitArray;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Landroidx/media3/common/util/ParsableBitArray;-><init>([B)V

    .line 85
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    const/4 v3, 0x7

    .line 86
    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    const-string v5, "Av1Config"

    const/4 v6, 0x1

    if-eq v4, v6, :cond_0

    .line 88
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v1, 0x3

    .line 91
    invoke-virtual {v2, v1}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v4

    const/4 v7, 0x5

    .line 92
    invoke-virtual {v2, v7}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 93
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v9

    .line 94
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v10

    .line 95
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v11

    const/16 v12, 0xc

    const/16 v13, 0x8

    if-eqz v10, :cond_2

    if-eqz v11, :cond_1

    move v10, v12

    goto :goto_0

    :cond_1
    const/16 v10, 0xa

    :goto_0
    move v15, v10

    goto :goto_1

    :cond_2
    move v15, v13

    :goto_1
    const/16 v10, 0xd

    .line 104
    invoke-virtual {v2, v10}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 105
    invoke-static {v4, v8, v9, v15}, Landroidx/media3/extractor/Av1Config;->buildCodecString(IIZI)Ljava/lang/String;

    move-result-object v4

    .line 107
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->bitsLeft()I

    move-result v8

    if-gtz v8, :cond_3

    .line 108
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 112
    :cond_3
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    const/4 v8, 0x4

    .line 113
    invoke-virtual {v2, v8}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v9

    if-eq v9, v6, :cond_4

    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 118
    :cond_4
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 119
    const-string v0, "Unsupported obu_extension_flag"

    invoke-static {v5, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 122
    :cond_5
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v0

    .line 123
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    if-eqz v0, :cond_6

    .line 126
    invoke-virtual {v2, v13}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v0

    const/16 v9, 0x7f

    if-le v0, v9, :cond_6

    .line 127
    const-string v0, "Excessive obu_size"

    invoke-static {v5, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 131
    :cond_6
    invoke-virtual {v2, v1}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 132
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    .line 133
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 134
    const-string v0, "Unsupported reduced_still_picture_header"

    invoke-static {v5, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 137
    :cond_7
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 138
    const-string v0, "Unsupported timing_info_present_flag"

    invoke-static {v5, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 141
    :cond_8
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 142
    const-string v0, "Unsupported initial_display_delay_present_flag"

    invoke-static {v5, v0}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 145
    :cond_9
    invoke-virtual {v2, v7}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v5

    const/4 v9, 0x0

    move v11, v9

    :goto_2
    if-gt v11, v5, :cond_b

    .line 147
    invoke-virtual {v2, v12}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 148
    invoke-virtual {v2, v7}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v14

    if-le v14, v3, :cond_a

    .line 150
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    :cond_a
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 153
    :cond_b
    invoke-virtual {v2, v8}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 154
    invoke-virtual {v2, v8}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v7

    add-int/2addr v5, v6

    .line 155
    invoke-virtual {v2, v5}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    add-int/2addr v7, v6

    .line 156
    invoke-virtual {v2, v7}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 157
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 158
    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 160
    :cond_c
    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 161
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v3

    const/4 v5, 0x2

    if-eqz v3, :cond_d

    .line 163
    invoke-virtual {v2, v5}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 166
    :cond_d
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_e

    move v7, v5

    goto :goto_3

    .line 168
    :cond_e
    invoke-virtual {v2, v6}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v7

    :goto_3
    if-lez v7, :cond_f

    .line 170
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v7

    if-nez v7, :cond_f

    .line 171
    invoke-virtual {v2, v6}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    :cond_f
    if-eqz v3, :cond_10

    .line 175
    invoke-virtual {v2, v1}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 177
    :cond_10
    invoke-virtual {v2, v1}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 179
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v1

    if-ne v0, v5, :cond_11

    if-eqz v1, :cond_11

    .line 181
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    :cond_11
    if-eq v0, v6, :cond_12

    .line 184
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v0

    if-eqz v0, :cond_12

    move v9, v6

    .line 186
    :cond_12
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v0

    if-nez v0, :cond_13

    .line 187
    new-instance v0, Landroidx/media3/extractor/Av1Config;

    invoke-direct {v0, v15, v4}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 189
    :cond_13
    invoke-virtual {v2, v13}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 190
    invoke-virtual {v2, v13}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 191
    invoke-virtual {v2, v13}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v3

    if-nez v9, :cond_14

    if-ne v0, v6, :cond_14

    if-ne v1, v10, :cond_14

    if-nez v3, :cond_14

    move v2, v6

    goto :goto_4

    .line 198
    :cond_14
    invoke-virtual {v2, v6}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 199
    :goto_4
    invoke-static {v0}, Landroidx/media3/common/ColorInfo;->isoColorPrimariesToColorSpace(I)I

    move-result v17

    if-ne v2, v6, :cond_15

    move/from16 v18, v6

    goto :goto_5

    :cond_15
    move/from16 v18, v5

    .line 204
    :goto_5
    invoke-static {v1}, Landroidx/media3/common/ColorInfo;->isoTransferCharacteristicsToColorTransfer(I)I

    move-result v19

    .line 205
    new-instance v14, Landroidx/media3/extractor/Av1Config;

    move-object/from16 v16, v4

    invoke-direct/range {v14 .. v19}, Landroidx/media3/extractor/Av1Config;-><init>(ILjava/lang/String;III)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v14

    :catch_0
    move-exception v0

    .line 208
    const-string v1, "Error parsing AV1 config"

    invoke-static {v1, v0}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0
.end method
