.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;
.super Ljava/lang/Object;
.source "AtomParsers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StszSampleSizeBox;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$Stz2SampleSizeBox;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    }
.end annotation


# static fields
.field private static final MAX_GAPLESS_TRIM_SIZE_SAMPLES:I = 0x4

.field private static final TAG:Ljava/lang/String; = "AtomParsers"

.field private static final TYPE_clcp:I = 0x636c6370

.field private static final TYPE_mdta:I = 0x6d647461

.field private static final TYPE_meta:I = 0x6d657461

.field private static final TYPE_sbtl:I = 0x7362746c

.field private static final TYPE_soun:I = 0x736f756e

.field private static final TYPE_subt:I = 0x73756274

.field private static final TYPE_text:I = 0x74657874

.field private static final TYPE_vide:I = 0x76696465

.field private static final opusMagic:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 81
    const-string v0, "OpusHead"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->opusMagic:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1413
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canApplyEditWithGaplessInfo([JJJJ)Z
    .locals 7

    .line 1403
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    .line 1404
    invoke-static {v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v4

    .line 1405
    array-length v5, p0

    sub-int/2addr v5, v2

    .line 1406
    invoke-static {v5, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v0

    .line 1407
    aget-wide v5, p0, v3

    cmp-long v2, v5, p3

    if-gtz v2, :cond_0

    aget-wide v4, p0, v4

    cmp-long p3, p3, v4

    if-gez p3, :cond_0

    aget-wide p3, p0, v0

    cmp-long p0, p3, p5

    if-gez p0, :cond_0

    cmp-long p0, p5, p1

    if-gtz p0, :cond_0

    return v1

    :cond_0
    return v3
.end method

.method private static findEsdsPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)I
    .locals 4

    .line 1211
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_2

    .line 1213
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1214
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 1215
    :goto_1
    const-string v3, "childAtomSize should be positive"

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1216
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    const v3, 0x65736473

    if-ne v2, v3, :cond_1

    return v0

    :cond_1
    add-int/2addr v0, v1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private static getTrackTypeForHdlr(I)I
    .locals 1

    const v0, 0x736f756e

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const v0, 0x76696465

    if-ne p0, v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const v0, 0x74657874

    if-eq p0, v0, :cond_4

    const v0, 0x7362746c

    if-eq p0, v0, :cond_4

    const v0, 0x73756274

    if-eq p0, v0, :cond_4

    const v0, 0x636c6370

    if-ne p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const v0, 0x6d657461

    if-ne p0, v0, :cond_3

    const/4 p0, 0x4

    return p0

    :cond_3
    const/4 p0, -0x1

    return p0

    :cond_4
    :goto_0
    const/4 p0, 0x3

    return p0
.end method

.method private static parseAudioSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v11, p5

    move-object/from16 v3, p7

    move-object/from16 v14, p8

    add-int/lit8 v4, v1, 0x10

    .line 1036
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    const/4 v4, 0x6

    if-eqz p6, :cond_0

    .line 1040
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v5

    .line 1041
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_0

    :cond_0
    const/16 v5, 0x8

    .line 1043
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x2

    const/4 v7, 0x1

    const/16 v8, 0x10

    if-eqz v5, :cond_2

    if-ne v5, v7, :cond_1

    goto :goto_1

    :cond_1
    if-ne v5, v6, :cond_27

    .line 1059
    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1061
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readDouble()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    .line 1062
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v5

    const/16 v8, 0x14

    .line 1066
    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_2

    .line 1051
    :cond_2
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v9

    .line 1052
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1053
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedFixedPoint1616()I

    move-result v4

    if-ne v5, v7, :cond_3

    .line 1056
    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    :cond_3
    move v5, v9

    .line 1072
    :goto_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v8

    const v9, 0x656e6361

    const/16 v16, 0x0

    move/from16 v10, p1

    if-ne v10, v9, :cond_6

    .line 1074
    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseSampleEntryEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v9

    if-eqz v9, :cond_5

    .line 1077
    iget-object v10, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-nez v3, :cond_4

    move-object/from16 v3, v16

    goto :goto_3

    .line 1079
    :cond_4
    iget-object v12, v9, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;->schemeType:Ljava/lang/String;

    invoke-virtual {v3, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->copyWithSchemeType(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v3

    .line 1080
    :goto_3
    iget-object v12, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->trackEncryptionBoxes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v9, v9, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    aput-object v9, v12, p9

    .line 1082
    :cond_5
    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    :cond_6
    move-object v9, v3

    const v3, 0x61632d33

    const v12, 0x616c6163

    const/4 v13, -0x1

    if-ne v10, v3, :cond_7

    .line 1092
    const-string v3, "audio/ac3"

    :goto_4
    move/from16 v17, v13

    goto/16 :goto_7

    :cond_7
    const v3, 0x65632d33

    if-ne v10, v3, :cond_8

    .line 1094
    const-string v3, "audio/eac3"

    goto :goto_4

    :cond_8
    const v3, 0x61632d34

    if-ne v10, v3, :cond_9

    .line 1096
    const-string v3, "audio/ac4"

    goto :goto_4

    :cond_9
    const v3, 0x64747363

    if-ne v10, v3, :cond_a

    .line 1098
    const-string v3, "audio/vnd.dts"

    goto :goto_4

    :cond_a
    const v3, 0x64747368

    if-eq v10, v3, :cond_18

    const v3, 0x6474736c

    if-ne v10, v3, :cond_b

    goto/16 :goto_6

    :cond_b
    const v3, 0x64747365

    if-ne v10, v3, :cond_c

    .line 1102
    const-string v3, "audio/vnd.dts.hd;profile=lbr"

    goto :goto_4

    :cond_c
    const v3, 0x73616d72

    if-ne v10, v3, :cond_d

    .line 1104
    const-string v3, "audio/3gpp"

    goto :goto_4

    :cond_d
    const v3, 0x73617762

    if-ne v10, v3, :cond_e

    .line 1106
    const-string v3, "audio/amr-wb"

    goto :goto_4

    :cond_e
    const v3, 0x6c70636d

    .line 1107
    const-string v17, "audio/raw"

    if-eq v10, v3, :cond_17

    const v3, 0x736f7774

    if-ne v10, v3, :cond_f

    goto :goto_5

    :cond_f
    const v3, 0x74776f73

    if-ne v10, v3, :cond_10

    const/high16 v3, 0x10000000

    move-object/from16 v24, v17

    move/from16 v17, v3

    move-object/from16 v3, v24

    goto :goto_7

    :cond_10
    const v3, 0x2e6d7033

    if-ne v10, v3, :cond_11

    .line 1114
    const-string v3, "audio/mpeg"

    goto :goto_4

    :cond_11
    if-ne v10, v12, :cond_12

    .line 1116
    const-string v3, "audio/alac"

    goto :goto_4

    :cond_12
    const v3, 0x616c6177

    if-ne v10, v3, :cond_13

    .line 1118
    const-string v3, "audio/g711-alaw"

    goto :goto_4

    :cond_13
    const v3, 0x756c6177

    if-ne v10, v3, :cond_14

    .line 1120
    const-string v3, "audio/g711-mlaw"

    goto :goto_4

    :cond_14
    const v3, 0x4f707573

    if-ne v10, v3, :cond_15

    .line 1122
    const-string v3, "audio/opus"

    goto :goto_4

    :cond_15
    const v3, 0x664c6143

    if-ne v10, v3, :cond_16

    .line 1124
    const-string v3, "audio/flac"

    goto/16 :goto_4

    :cond_16
    move/from16 v17, v13

    move-object/from16 v3, v16

    goto :goto_7

    :cond_17
    :goto_5
    move-object/from16 v3, v17

    move/from16 v17, v6

    goto :goto_7

    .line 1100
    :cond_18
    :goto_6
    const-string v3, "audio/vnd.dts.hd"

    goto/16 :goto_4

    :goto_7
    move/from16 v18, v4

    move-object v4, v3

    move/from16 v3, v18

    move/from16 v18, v8

    move v8, v5

    move/from16 v5, v18

    move-object/from16 v18, v16

    :goto_8
    sub-int v10, v5, v1

    if-ge v10, v2, :cond_25

    .line 1129
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1130
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    if-lez v10, :cond_19

    move v6, v7

    goto :goto_9

    :cond_19
    const/4 v6, 0x0

    .line 1131
    :goto_9
    const-string v7, "childAtomSize should be positive"

    invoke-static {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1132
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    const v7, 0x65736473

    if-eq v6, v7, :cond_22

    if-eqz p6, :cond_1a

    const v12, 0x77617665

    if-ne v6, v12, :cond_1a

    const v1, 0x616c6163

    move v12, v5

    move-object v11, v9

    move v15, v10

    const/4 v5, 0x0

    const/16 v20, 0x2

    const/16 v21, 0x1

    move v9, v3

    goto/16 :goto_e

    :cond_1a
    const v7, 0x64616333

    if-ne v6, v7, :cond_1b

    add-int/lit8 v6, v5, 0x8

    .line 1151
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1152
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v11, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->parseAc3AnnexFFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v6

    iput-object v6, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    :goto_a
    move v12, v5

    move-object v11, v9

    move v15, v10

    const v1, 0x616c6163

    const/4 v5, 0x0

    const/16 v20, 0x2

    const/16 v21, 0x1

    move v9, v3

    goto/16 :goto_c

    :cond_1b
    const v7, 0x64656333

    if-ne v6, v7, :cond_1c

    add-int/lit8 v6, v5, 0x8

    .line 1155
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1156
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v11, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->parseEAc3AnnexFFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v6

    iput-object v6, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_a

    :cond_1c
    const v7, 0x64616334

    if-ne v6, v7, :cond_1d

    add-int/lit8 v6, v5, 0x8

    .line 1159
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1161
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v11, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->parseAc4AnnexEFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v6

    iput-object v6, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_a

    :cond_1d
    const v7, 0x64647473

    if-ne v6, v7, :cond_1f

    move-object v11, v9

    move v9, v3

    .line 1163
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    move v6, v10

    const/4 v10, 0x0

    const/4 v12, 0x0

    move v7, v5

    const/4 v5, 0x0

    move/from16 v21, v6

    const/4 v6, -0x1

    move/from16 v22, v7

    const/4 v7, -0x1

    move-object/from16 v13, p5

    move/from16 v15, v21

    move/from16 v23, v22

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v21, 0x1

    invoke-static/range {v3 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    iput-object v3, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move/from16 v12, v23

    :cond_1e
    const/4 v5, 0x0

    goto/16 :goto_c

    :cond_1f
    move/from16 v23, v5

    move-object v11, v9

    move v15, v10

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v21, 0x1

    move v9, v3

    const v3, 0x644f7073

    if-ne v6, v3, :cond_20

    add-int/lit8 v10, v15, -0x8

    .line 1170
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->opusMagic:[B

    array-length v5, v3

    add-int/2addr v5, v10

    new-array v5, v5, [B

    .line 1171
    array-length v6, v3

    const/4 v7, 0x0

    invoke-static {v3, v7, v5, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v12, v23

    add-int/lit8 v6, v12, 0x8

    .line 1172
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1173
    array-length v3, v3

    invoke-virtual {v0, v5, v3, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    move-object/from16 v18, v5

    :goto_b
    move v3, v9

    const/4 v5, 0x0

    goto :goto_d

    :cond_20
    move/from16 v12, v23

    const v3, 0x64664c61

    if-ne v6, v3, :cond_21

    add-int/lit8 v10, v15, -0xc

    add-int/lit8 v3, v15, -0x8

    .line 1176
    new-array v3, v3, [B

    const/16 v5, 0x66

    const/16 v19, 0x0

    .line 1177
    aput-byte v5, v3, v19

    const/16 v5, 0x4c

    .line 1178
    aput-byte v5, v3, v21

    const/16 v5, 0x61

    .line 1179
    aput-byte v5, v3, v20

    const/4 v5, 0x3

    const/16 v6, 0x43

    .line 1180
    aput-byte v6, v3, v5

    add-int/lit8 v5, v12, 0xc

    .line 1181
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    const/4 v5, 0x4

    .line 1182
    invoke-virtual {v0, v3, v5, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    move-object/from16 v18, v3

    goto :goto_b

    :cond_21
    if-ne v6, v1, :cond_1e

    add-int/lit8 v10, v15, -0xc

    .line 1185
    new-array v3, v10, [B

    add-int/lit8 v5, v12, 0xc

    .line 1186
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    const/4 v5, 0x0

    .line 1187
    invoke-virtual {v0, v3, v5, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1191
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/CodecSpecificDataUtil;->parseAlacAudioSpecificConfig([B)Landroid/util/Pair;

    move-result-object v6

    .line 1192
    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1193
    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move-object/from16 v18, v3

    move v8, v6

    move v3, v7

    goto :goto_d

    :goto_c
    move v3, v9

    :goto_d
    const/4 v6, -0x1

    goto :goto_10

    :cond_22
    move v1, v12

    move-object v11, v9

    move v15, v10

    const/16 v20, 0x2

    const/16 v21, 0x1

    move v9, v3

    move v12, v5

    const/4 v5, 0x0

    :goto_e
    if-ne v6, v7, :cond_23

    move v3, v12

    goto :goto_f

    .line 1135
    :cond_23
    invoke-static {v0, v12, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->findEsdsPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)I

    move-result v3

    :goto_f
    const/4 v6, -0x1

    if-eq v3, v6, :cond_24

    .line 1138
    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseEsdsFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Landroid/util/Pair;

    move-result-object v3

    .line 1139
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    .line 1140
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v18, v3

    check-cast v18, [B

    .line 1141
    const-string v3, "audio/mp4a-latm"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 1145
    invoke-static/range {v18 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/CodecSpecificDataUtil;->parseAacAudioSpecificConfig([B)Landroid/util/Pair;

    move-result-object v3

    .line 1146
    iget-object v7, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1147
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move v3, v7

    goto :goto_10

    :cond_24
    move v3, v9

    :goto_10
    add-int v7, v12, v15

    move v12, v1

    move v13, v6

    move v5, v7

    move-object v9, v11

    move/from16 v6, v20

    move/from16 v7, v21

    move/from16 v1, p2

    move-object/from16 v11, p5

    goto/16 :goto_8

    :cond_25
    move-object v11, v9

    move v9, v3

    .line 1198
    iget-object v0, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v0, :cond_27

    if-eqz v4, :cond_27

    .line 1199
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    if-nez v18, :cond_26

    goto :goto_11

    .line 1201
    :cond_26
    invoke-static/range {v18 .. v18}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    :goto_11
    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v1, v4

    const/4 v4, -0x1

    move v5, v8

    move v6, v9

    move-object v9, v11

    move-object/from16 v8, v16

    move/from16 v7, v17

    move-object/from16 v11, p5

    .line 1199
    invoke-static/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    iput-object v0, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    :cond_27
    return-void
.end method

.method static parseCommonEncryptionSinfFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;",
            ">;"
        }
    .end annotation

    add-int/lit8 v0, p1, 0x8

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v5, v1

    move v7, v2

    move-object v4, v3

    move-object v6, v4

    :goto_0
    sub-int v8, v0, p1

    if-ge v8, p2, :cond_3

    .line 1302
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1303
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v8

    .line 1304
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v9

    const v10, 0x66726d61

    if-ne v9, v10, :cond_0

    .line 1306
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_1

    :cond_0
    const v10, 0x7363686d

    if-ne v9, v10, :cond_1

    const/4 v4, 0x4

    .line 1308
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1310
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    const v10, 0x73636869

    if-ne v9, v10, :cond_2

    move v5, v0

    move v7, v8

    :cond_2
    :goto_1
    add-int/2addr v0, v8

    goto :goto_0

    .line 1318
    :cond_3
    const-string p1, "cenc"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "cbc1"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "cens"

    .line 1319
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "cbcs"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    return-object v3

    :cond_5
    :goto_2
    const/4 p1, 0x1

    if-eqz v6, :cond_6

    move p2, p1

    goto :goto_3

    :cond_6
    move p2, v2

    .line 1320
    :goto_3
    const-string v0, "frma atom is mandatory"

    invoke-static {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    if-eq v5, v1, :cond_7

    move p2, p1

    goto :goto_4

    :cond_7
    move p2, v2

    .line 1321
    :goto_4
    const-string v0, "schi atom is mandatory"

    invoke-static {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1323
    invoke-static {p0, v5, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseSchiFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    move-result-object p0

    if-eqz p0, :cond_8

    move v2, p1

    .line 1325
    :cond_8
    const-string p1, "tenc atom is mandatory"

    invoke-static {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1326
    invoke-static {v6, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private static parseEdts(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)Landroid/util/Pair;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;",
            ")",
            "Landroid/util/Pair<",
            "[J[J>;"
        }
    .end annotation

    if-eqz p0, :cond_5

    const v0, 0x656c7374

    .line 1002
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 1005
    :cond_0
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v0, 0x8

    .line 1006
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1007
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 1008
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v0

    .line 1009
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    .line 1010
    new-array v2, v1, [J

    .line 1011
    new-array v3, v1, [J

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_4

    const/4 v5, 0x1

    if-ne v0, v5, :cond_1

    .line 1014
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v6

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v6

    :goto_1
    aput-wide v6, v2, v4

    if-ne v0, v5, :cond_2

    .line 1015
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v6

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    int-to-long v6, v6

    :goto_2
    aput-wide v6, v3, v4

    .line 1016
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readShort()S

    move-result v6

    if-ne v6, v5, :cond_3

    const/4 v5, 0x2

    .line 1021
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1019
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unsupported media rate."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1023
    :cond_4
    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_3
    const/4 p0, 0x0

    .line 1003
    invoke-static {p0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private static parseEsdsFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "I)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation

    const/16 v0, 0xc

    add-int/2addr p1, v0

    .line 1229
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    const/4 p1, 0x1

    .line 1231
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1232
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    const/4 v1, 0x2

    .line 1233
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1235
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    and-int/lit16 v3, v2, 0x80

    if-eqz v3, :cond_0

    .line 1237
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    :cond_0
    and-int/lit8 v3, v2, 0x40

    if-eqz v3, :cond_1

    .line 1240
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v3

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    :cond_1
    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_2

    .line 1243
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1247
    :cond_2
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1248
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    .line 1251
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 1252
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getMimeTypeFromMp4ObjectType(I)Ljava/lang/String;

    move-result-object v1

    .line 1253
    const-string v2, "audio/mpeg"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "audio/vnd.dts"

    .line 1254
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "audio/vnd.dts.hd"

    .line 1255
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 1259
    :cond_3
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1262
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1263
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result p1

    .line 1264
    new-array v0, p1, [B

    const/4 v2, 0x0

    .line 1265
    invoke-virtual {p0, v0, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1266
    invoke-static {v1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_0
    const/4 p0, 0x0

    .line 1256
    invoke-static {v1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private static parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I
    .locals 3

    .line 1391
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    and-int/lit8 v1, v0, 0x7f

    :goto_0
    const/16 v2, 0x80

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_0

    .line 1394
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    shl-int/lit8 v1, v1, 0x7

    and-int/lit8 v2, v0, 0x7f

    or-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method private static parseHdlr(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I
    .locals 1

    const/16 v0, 0x10

    .line 695
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 696
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result p0

    return p0
.end method

.method private static parseIlst(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 2

    const/16 v0, 0x8

    .line 604
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 605
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 606
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    if-ge v1, p1, :cond_1

    .line 607
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/MetadataUtil;->parseIlstElement(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 609
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 612
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private static parseMdhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x8

    .line 722
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 723
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 724
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v1

    if-nez v1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    const/16 v2, 0x10

    .line 725
    :goto_0
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 726
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v2

    if-nez v1, :cond_1

    const/4 v0, 0x4

    .line 727
    :cond_1
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 728
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result p0

    .line 729
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    shr-int/lit8 v1, p0, 0xa

    and-int/lit8 v1, v1, 0x1f

    add-int/lit8 v1, v1, 0x60

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    shr-int/lit8 v1, p0, 0x5

    and-int/lit8 v1, v1, 0x1f

    add-int/lit8 v1, v1, 0x60

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 p0, p0, 0x1f

    add-int/lit8 p0, p0, 0x60

    int-to-char p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 734
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static parseMdtaFromMeta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 10

    const v0, 0x68646c72    # 4.3148E24f

    .line 540
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v0

    const v1, 0x6b657973

    .line 541
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v1

    const v2, 0x696c7374

    .line 542
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object p0

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    if-eqz p0, :cond_6

    .line 543
    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 546
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseHdlr(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v0

    const v3, 0x6d647461

    if-eq v0, v3, :cond_0

    goto/16 :goto_3

    .line 552
    :cond_0
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0xc

    .line 553
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 554
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 555
    new-array v3, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x8

    if-ge v4, v1, :cond_1

    .line 557
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    const/4 v7, 0x4

    .line 558
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    sub-int/2addr v6, v5

    .line 560
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 564
    :cond_1
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 565
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 566
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 567
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    if-le v4, v5, :cond_4

    .line 568
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v4

    .line 569
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    .line 570
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ltz v7, :cond_2

    if-ge v7, v1, :cond_2

    .line 572
    aget-object v7, v3, v7

    add-int v8, v4, v6

    .line 574
    invoke-static {p0, v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/MetadataUtil;->parseMdtaMetadataEntryFromIlst(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/MdtaMetadataEntry;

    move-result-object v7

    if-eqz v7, :cond_3

    .line 576
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 579
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Skipped metadata with unknown key index: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "AtomParsers"

    invoke-static {v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    add-int/2addr v4, v6

    .line 581
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    goto :goto_1

    .line 583
    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    return-object v2

    :cond_5
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    return-object p0

    :cond_6
    :goto_3
    return-object v2
.end method

.method private static parseMvhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 2

    const/16 v0, 0x8

    .line 622
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 623
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 624
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    .line 625
    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 626
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v0

    return-wide v0
.end method

.method private static parsePaspFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)F
    .locals 0

    add-int/lit8 p1, p1, 0x8

    .line 1027
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1028
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result p1

    .line 1029
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result p0

    int-to-float p1, p1

    int-to-float p0, p0

    div-float/2addr p1, p0

    return p1
.end method

.method private static parseProjFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)[B
    .locals 4

    add-int/lit8 v0, p1, 0x8

    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_1

    .line 1376
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1377
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1378
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    const v3, 0x70726f6a

    if-ne v2, v3, :cond_0

    .line 1380
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int/2addr v1, v0

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseSampleEntryEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;",
            ">;"
        }
    .end annotation

    .line 1276
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_2

    .line 1278
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1279
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 1280
    :goto_1
    const-string v3, "childAtomSize should be positive"

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1281
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    const v3, 0x73696e66

    if-ne v2, v3, :cond_1

    .line 1283
    invoke-static {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseCommonEncryptionSinfFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    add-int/2addr v0, v1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseSchiFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;
    .locals 11

    add-int/lit8 v0, p1, 0x8

    :goto_0
    sub-int v1, v0, p1

    const/4 v2, 0x0

    if-ge v1, p2, :cond_4

    .line 1336
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1337
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1338
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    const v4, 0x74656e63

    if-ne v3, v4, :cond_3

    .line 1340
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result p1

    .line 1341
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result p1

    const/4 p2, 0x1

    .line 1342
    invoke-virtual {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1346
    invoke-virtual {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    move v8, v0

    move v9, v8

    goto :goto_1

    .line 1348
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result p1

    and-int/lit16 v1, p1, 0xf0

    shr-int/lit8 v1, v1, 0x4

    and-int/lit8 p1, p1, 0xf

    move v9, p1

    move v8, v1

    .line 1352
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result p1

    if-ne p1, p2, :cond_1

    move v4, p2

    goto :goto_2

    :cond_1
    move v4, v0

    .line 1353
    :goto_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    const/16 p1, 0x10

    .line 1354
    new-array v7, p1, [B

    .line 1355
    invoke-virtual {p0, v7, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    if-eqz v4, :cond_2

    if-nez v6, :cond_2

    .line 1358
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result p1

    .line 1359
    new-array v2, p1, [B

    .line 1360
    invoke-virtual {p0, v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    :cond_2
    move-object v10, v2

    .line 1362
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    move-object v5, p3

    invoke-direct/range {v3 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;-><init>(ZLjava/lang/String;I[BII[B)V

    return-object v3

    :cond_3
    move-object v5, p3

    add-int/2addr v0, v1

    goto :goto_0

    :cond_4
    return-object v2
.end method

.method public static parseStbl(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .locals 38
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    move-object/from16 v0, p1

    const v2, 0x7374737a

    .line 147
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 149
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StszSampleSizeBox;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StszSampleSizeBox;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;)V

    goto :goto_0

    :cond_0
    const v2, 0x73747a32

    .line 151
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    if-eqz v2, :cond_2d

    .line 155
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$Stz2SampleSizeBox;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$Stz2SampleSizeBox;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;)V

    .line 158
    :goto_0
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;->getSampleCount()I

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_1

    .line 160
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    new-array v2, v4, [J

    new-array v3, v4, [I

    new-array v5, v4, [J

    new-array v6, v4, [I

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    :cond_1
    move-object/from16 v1, p0

    const v6, 0x7374636f

    .line 172
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v6

    const/4 v7, 0x1

    if-nez v6, :cond_2

    const v6, 0x636f3634

    .line 175
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v6

    move v8, v7

    goto :goto_1

    :cond_2
    move v8, v4

    .line 177
    :goto_1
    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const v9, 0x73747363

    .line 179
    invoke-virtual {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v9

    iget-object v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const v10, 0x73747473

    .line 181
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v10

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const v11, 0x73747373

    .line 183
    invoke-virtual {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v11

    const/4 v12, 0x0

    if-eqz v11, :cond_3

    .line 184
    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    goto :goto_2

    :cond_3
    move-object v11, v12

    :goto_2
    const v13, 0x63747473

    .line 186
    invoke-virtual {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 187
    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    goto :goto_3

    :cond_4
    move-object v0, v12

    .line 190
    :goto_3
    new-instance v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;

    invoke-direct {v13, v9, v6, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)V

    const/16 v6, 0xc

    .line 193
    invoke-virtual {v10, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 194
    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v8

    sub-int/2addr v8, v7

    .line 195
    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v9

    .line 196
    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v14

    if-eqz v0, :cond_5

    .line 203
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 204
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v15

    goto :goto_4

    :cond_5
    move v15, v4

    :goto_4
    const/16 v16, -0x1

    if-eqz v11, :cond_6

    .line 210
    invoke-virtual {v11, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 211
    invoke-virtual {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v6

    if-lez v6, :cond_7

    .line 213
    invoke-virtual {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v12

    add-int/lit8 v16, v12, -0x1

    goto :goto_5

    :cond_6
    move v6, v4

    :goto_5
    move-object v12, v11

    .line 222
    :cond_7
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;->isFixedSampleSize()Z

    move-result v11

    if-eqz v11, :cond_8

    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    move/from16 v17, v4

    .line 223
    const-string v4, "audio/raw"

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    if-nez v8, :cond_9

    if-nez v15, :cond_9

    if-nez v6, :cond_9

    move v4, v7

    move v11, v4

    goto :goto_6

    :cond_8
    move/from16 v17, v4

    :cond_9
    move v11, v7

    move/from16 v4, v17

    :goto_6
    move/from16 p1, v8

    if-nez v4, :cond_18

    .line 237
    new-array v4, v2, [J

    move/from16 v18, v11

    .line 238
    new-array v11, v2, [I

    const-wide/16 v19, 0x0

    .line 239
    new-array v7, v2, [J

    .line 240
    new-array v8, v2, [I

    move/from16 v21, v9

    move/from16 v9, p1

    move-object/from16 p1, v0

    move/from16 v0, v16

    move/from16 v16, v15

    move v15, v14

    move/from16 v14, v21

    move-object/from16 v21, v3

    move-object/from16 v22, v10

    move-object/from16 v28, v12

    move/from16 v3, v17

    move v10, v3

    move v12, v10

    move/from16 v25, v12

    move/from16 v29, v25

    move-wide/from16 v23, v19

    move-wide/from16 v26, v23

    .line 244
    :goto_7
    const-string v5, "AtomParsers"

    if-ge v3, v2, :cond_12

    move-wide/from16 v30, v26

    move/from16 v26, v25

    move/from16 v25, v18

    :goto_8
    if-nez v26, :cond_a

    .line 247
    invoke-virtual {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->moveNext()Z

    move-result v25

    if-eqz v25, :cond_a

    move/from16 v27, v2

    .line 248
    iget-wide v1, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->offset:J

    move-wide/from16 v30, v1

    .line 249
    iget v1, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->numSamples:I

    move/from16 v26, v1

    move/from16 v2, v27

    move-object/from16 v1, p0

    goto :goto_8

    :cond_a
    move/from16 v27, v2

    if-nez v25, :cond_b

    .line 252
    const-string v0, "Unexpected end of chunk data"

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    .line 255
    invoke-static {v11, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v11

    .line 256
    invoke-static {v7, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v7

    .line 257
    invoke-static {v8, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v8

    move/from16 v0, v26

    goto/16 :goto_b

    :cond_b
    if-eqz p1, :cond_d

    move/from16 v5, v29

    :goto_9
    if-nez v5, :cond_c

    if-lez v16, :cond_c

    .line 264
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v5

    .line 270
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    add-int/lit8 v16, v16, -0x1

    goto :goto_9

    :cond_c
    add-int/lit8 v5, v5, -0x1

    move/from16 v29, v5

    .line 276
    :cond_d
    aput-wide v30, v4, v3

    .line 277
    invoke-interface/range {v21 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;->readNextSampleSize()I

    move-result v1

    aput v1, v11, v3

    if-le v1, v12, :cond_e

    move v12, v1

    :cond_e
    int-to-long v1, v10

    add-long v1, v23, v1

    .line 281
    aput-wide v1, v7, v3

    if-nez v28, :cond_f

    move/from16 v1, v18

    goto :goto_a

    :cond_f
    move/from16 v1, v17

    .line 284
    :goto_a
    aput v1, v8, v3

    if-ne v3, v0, :cond_10

    .line 286
    aput v18, v8, v3

    add-int/lit8 v6, v6, -0x1

    if-lez v6, :cond_10

    .line 289
    invoke-virtual/range {v28 .. v28}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :cond_10
    int-to-long v1, v15

    add-long v23, v23, v1

    add-int/lit8 v14, v14, -0x1

    if-nez v14, :cond_11

    if-lez v9, :cond_11

    .line 297
    invoke-virtual/range {v22 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    .line 304
    invoke-virtual/range {v22 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    add-int/lit8 v9, v9, -0x1

    move v14, v1

    move v15, v2

    .line 308
    :cond_11
    aget v1, v11, v3

    int-to-long v1, v1

    add-long v1, v30, v1

    add-int/lit8 v25, v26, -0x1

    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v36, v1

    move/from16 v2, v27

    move-wide/from16 v26, v36

    move-object/from16 v1, p0

    goto/16 :goto_7

    :cond_12
    move/from16 v27, v2

    move/from16 v0, v25

    move/from16 v3, v27

    :goto_b
    int-to-long v1, v10

    add-long v23, v23, v1

    :goto_c
    if-lez v16, :cond_14

    .line 317
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    if-eqz v1, :cond_13

    move/from16 v1, v17

    goto :goto_d

    .line 321
    :cond_13
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    add-int/lit8 v16, v16, -0x1

    goto :goto_c

    :cond_14
    move/from16 v1, v18

    :goto_d
    if-nez v6, :cond_16

    if-nez v14, :cond_16

    if-nez v0, :cond_16

    if-nez v9, :cond_16

    if-nez v29, :cond_16

    if-nez v1, :cond_15

    goto :goto_e

    :cond_15
    move-object/from16 v10, p0

    goto :goto_10

    .line 330
    :cond_16
    :goto_e
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, "Inconsistent stbl box for track "

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v10, p0

    iget v13, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->id:I

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ": remainingSynchronizationSamples "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", remainingSamplesInChunk "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingTimestampDeltaChanges "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingSamplesAtTimestampOffset "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, v29

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-nez v1, :cond_17

    .line 344
    const-string v0, ", ctts invalid"

    goto :goto_f

    :cond_17
    const-string v0, ""

    :goto_f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 330
    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_10
    move v2, v3

    move-wide/from16 v21, v23

    goto :goto_12

    :cond_18
    move-object v10, v1

    move/from16 v27, v2

    move/from16 v18, v11

    const-wide/16 v19, 0x0

    .line 347
    iget v0, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->length:I

    new-array v0, v0, [J

    .line 348
    iget v1, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->length:I

    new-array v1, v1, [I

    .line 349
    :goto_11
    invoke-virtual {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->moveNext()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 350
    iget v2, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->index:I

    iget-wide v3, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->offset:J

    aput-wide v3, v0, v2

    .line 351
    iget v2, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->index:I

    iget v3, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->numSamples:I

    aput v3, v1, v2

    goto :goto_11

    .line 353
    :cond_19
    iget-object v2, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    iget-object v3, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 354
    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmFrameSize(II)I

    move-result v2

    int-to-long v3, v14

    .line 355
    invoke-static {v2, v0, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker;->rechunk(I[J[IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;

    move-result-object v0

    .line 357
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->offsets:[J

    .line 358
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->sizes:[I

    .line 359
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->maximumSize:I

    .line 360
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->timestamps:[J

    .line 361
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->flags:[I

    .line 362
    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->duration:J

    move-wide/from16 v21, v0

    move/from16 v2, v27

    :goto_12
    move-object v5, v7

    move-object v6, v8

    move-object v3, v11

    const-wide/32 v23, 0xf4240

    .line 364
    iget-wide v0, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v25, v0

    invoke-static/range {v21 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    .line 366
    iget-object v0, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    const-wide/32 v13, 0xf4240

    if-nez v0, :cond_1a

    .line 367
    iget-wide v0, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    invoke-static {v5, v13, v14, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestampsInPlace([JJJ)V

    .line 368
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    move-object v2, v4

    move-object v1, v10

    move v4, v12

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    :cond_1a
    move v0, v2

    move-object v2, v4

    move-object v1, v10

    move v4, v12

    .line 379
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v7, v7

    move/from16 v11, v18

    if-ne v7, v11, :cond_1c

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    if-ne v7, v11, :cond_1c

    array-length v7, v5

    const/4 v8, 0x2

    if-lt v7, v8, :cond_1c

    .line 382
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v24, v7, v17

    .line 383
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v26, v7, v17

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    iget-wide v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    move-wide/from16 v28, v7

    move-wide/from16 v30, v9

    invoke-static/range {v26 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    add-long v26, v24, v7

    move-wide/from16 v22, v21

    move-object/from16 v21, v5

    .line 385
    invoke-static/range {v21 .. v27}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->canApplyEditWithGaplessInfo([JJJJ)Z

    move-result v5

    move v7, v5

    move-object/from16 v5, v21

    move-wide/from16 v21, v22

    if-eqz v7, :cond_1c

    sub-long v28, v21, v26

    .line 387
    aget-wide v7, v5, v17

    sub-long v30, v24, v7

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    int-to-long v7, v7

    iget-wide v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v32, v7

    move-wide/from16 v34, v9

    invoke-static/range {v30 .. v35}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    .line 389
    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    int-to-long v9, v9

    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v30, v9

    move-wide/from16 v32, v11

    invoke-static/range {v28 .. v33}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v9

    cmp-long v11, v7, v19

    if-nez v11, :cond_1b

    cmp-long v11, v9, v19

    if-eqz v11, :cond_1c

    :cond_1b
    const-wide/32 v11, 0x7fffffff

    cmp-long v15, v7, v11

    if-gtz v15, :cond_1c

    cmp-long v11, v9, v11

    if-gtz v11, :cond_1c

    long-to-int v0, v7

    move-object/from16 v7, p2

    .line 393
    iput v0, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->encoderDelay:I

    long-to-int v0, v9

    .line 394
    iput v0, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->encoderPadding:I

    .line 395
    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    invoke-static {v5, v13, v14, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestampsInPlace([JJJ)V

    .line 396
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v7, v0, v17

    const-wide/32 v9, 0xf4240

    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    .line 397
    invoke-static/range {v7 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    .line 399
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    .line 405
    :cond_1c
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v7, v7

    const/4 v11, 0x1

    if-ne v7, v11, :cond_1e

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v8, v7, v17

    cmp-long v7, v8, v19

    if-nez v7, :cond_1e

    .line 409
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v7, v0, v17

    move/from16 v0, v17

    .line 410
    :goto_13
    array-length v9, v5

    if-ge v0, v9, :cond_1d

    .line 411
    aget-wide v9, v5, v0

    sub-long v11, v9, v7

    const-wide/32 v13, 0xf4240

    iget-wide v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide v15, v9

    .line 412
    invoke-static/range {v11 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v9

    aput-wide v9, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_1d
    sub-long v9, v21, v7

    const-wide/32 v11, 0xf4240

    .line 415
    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    .line 416
    invoke-static/range {v9 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    .line 417
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    .line 422
    :cond_1e
    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    const/4 v11, 0x1

    if-ne v7, v11, :cond_1f

    const/4 v7, 0x1

    goto :goto_14

    :cond_1f
    move/from16 v7, v17

    .line 428
    :goto_14
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v8, v8

    new-array v8, v8, [I

    .line 429
    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v9, v9

    new-array v9, v9, [I

    move/from16 v10, v17

    move v12, v10

    move v13, v12

    move v14, v13

    .line 430
    :goto_15
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v15, v15

    if-ge v10, v15, :cond_23

    .line 431
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    move/from16 p1, v12

    aget-wide v11, v15, v10

    const-wide/16 v15, -0x1

    cmp-long v15, v11, v15

    if-eqz v15, :cond_22

    .line 433
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v21, v15, v10

    move-object v15, v8

    move-object/from16 v16, v9

    iget-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v23, v8

    iget-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    move-wide/from16 v25, v8

    .line 434
    invoke-static/range {v21 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v8

    move/from16 p2, v4

    const/4 v4, 0x1

    .line 437
    invoke-static {v5, v11, v12, v4, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchFloor([JJZZ)I

    move-result v18

    aput v18, v15, v10

    add-long/2addr v11, v8

    move/from16 v8, v17

    .line 440
    invoke-static {v5, v11, v12, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchCeil([JJZZ)I

    move-result v9

    aput v9, v16, v10

    .line 445
    :goto_16
    aget v9, v15, v10

    aget v11, v16, v10

    if-ge v9, v11, :cond_20

    aget v12, v6, v9

    and-int/2addr v12, v4

    if-nez v12, :cond_20

    add-int/lit8 v9, v9, 0x1

    .line 451
    aput v9, v15, v10

    goto :goto_16

    :cond_20
    sub-int v12, v11, v9

    add-int/2addr v13, v12

    if-eq v14, v9, :cond_21

    move/from16 v18, v4

    goto :goto_17

    :cond_21
    move/from16 v18, v8

    :goto_17
    or-int v12, p1, v18

    move v14, v11

    goto :goto_18

    :cond_22
    move/from16 p2, v4

    move-object v15, v8

    move-object/from16 v16, v9

    move/from16 v8, v17

    const/4 v4, 0x1

    move/from16 v12, p1

    :goto_18
    add-int/lit8 v10, v10, 0x1

    move/from16 v4, p2

    move/from16 v17, v8

    move-object v8, v15

    move-object/from16 v9, v16

    goto :goto_15

    :cond_23
    move/from16 p2, v4

    move-object v15, v8

    move-object/from16 v16, v9

    move/from16 p1, v12

    move/from16 v8, v17

    const/4 v4, 0x1

    if-eq v13, v0, :cond_24

    move v7, v4

    goto :goto_19

    :cond_24
    move v7, v8

    :goto_19
    or-int v0, p1, v7

    if-eqz v0, :cond_25

    .line 461
    new-array v4, v13, [J

    goto :goto_1a

    :cond_25
    move-object v4, v2

    :goto_1a
    if-eqz v0, :cond_26

    .line 462
    new-array v7, v13, [I

    goto :goto_1b

    :cond_26
    move-object v7, v3

    :goto_1b
    if-eqz v0, :cond_27

    move v12, v8

    goto :goto_1c

    :cond_27
    move/from16 v12, p2

    :goto_1c
    if-eqz v0, :cond_28

    .line 464
    new-array v9, v13, [I

    goto :goto_1d

    :cond_28
    move-object v9, v6

    .line 465
    :goto_1d
    new-array v10, v13, [J

    move v11, v8

    move-wide/from16 v21, v19

    .line 468
    :goto_1e
    iget-object v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v13, v13

    if-ge v8, v13, :cond_2c

    .line 469
    iget-object v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v17, v13, v8

    .line 470
    aget v13, v15, v8

    .line 471
    aget v14, v16, v8

    move/from16 p1, v0

    if-eqz v0, :cond_29

    sub-int v0, v14, v13

    .line 474
    invoke-static {v2, v13, v4, v11, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 475
    invoke-static {v3, v13, v7, v11, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 476
    invoke-static {v6, v13, v9, v11, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_29
    :goto_1f
    if-ge v13, v14, :cond_2b

    const-wide/32 v23, 0xf4240

    move-object/from16 v27, v2

    move-object v0, v3

    .line 479
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    move-wide/from16 v25, v2

    invoke-static/range {v21 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v2

    .line 480
    aget-wide v23, v5, v13

    move-wide/from16 v25, v2

    sub-long v2, v23, v17

    move-object/from16 v28, v4

    move-object/from16 v23, v5

    move-wide/from16 v4, v19

    .line 482
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v29

    const-wide/32 v31, 0xf4240

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v33, v2

    .line 481
    invoke-static/range {v29 .. v34}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v2

    add-long v2, v25, v2

    .line 483
    aput-wide v2, v10, v11

    if-eqz p1, :cond_2a

    .line 484
    aget v2, v7, v11

    if-le v2, v12, :cond_2a

    .line 485
    aget v12, v0, v13

    :cond_2a
    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v13, v13, 0x1

    move-object v3, v0

    move-wide/from16 v19, v4

    move-object/from16 v5, v23

    move-object/from16 v2, v27

    move-object/from16 v4, v28

    goto :goto_1f

    :cond_2b
    move-object/from16 v27, v2

    move-object v0, v3

    move-object/from16 v28, v4

    move-object/from16 v23, v5

    move-wide/from16 v4, v19

    .line 489
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v13, v2, v8

    add-long v21, v21, v13

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v5, v23

    move-object/from16 v2, v27

    move-object/from16 v4, v28

    move/from16 v0, p1

    goto :goto_1e

    :cond_2c
    move-object/from16 v28, v4

    const-wide/32 v23, 0xf4240

    .line 491
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    move-wide/from16 v25, v2

    .line 492
    invoke-static/range {v21 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v2

    .line 493
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    move-wide v4, v2

    move-object v3, v7

    move-wide v7, v4

    move-object v6, v9

    move-object v5, v10

    move v4, v12

    move-object/from16 v2, v28

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    .line 153
    :cond_2d
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Track has no sample table size information"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static parseStsd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    const/16 v0, 0xc

    .line 750
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 751
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 752
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;

    invoke-direct {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;-><init>(I)V

    const/4 v11, 0x0

    move v10, v11

    :goto_0
    if-ge v10, v0, :cond_8

    .line 754
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v3

    .line 755
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    if-lez v4, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    move v1, v11

    .line 756
    :goto_1
    const-string v2, "childAtomSize should be positive"

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 757
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    const v1, 0x61766331

    if-eq v2, v1, :cond_6

    const v1, 0x61766333

    if-eq v2, v1, :cond_6

    const v1, 0x656e6376

    if-eq v2, v1, :cond_6

    const v1, 0x6d703476

    if-eq v2, v1, :cond_6

    const v1, 0x68766331

    if-eq v2, v1, :cond_6

    const v1, 0x68657631

    if-eq v2, v1, :cond_6

    const v1, 0x73323633

    if-eq v2, v1, :cond_6

    const v1, 0x76703038

    if-eq v2, v1, :cond_6

    const v1, 0x76703039

    if-eq v2, v1, :cond_6

    const v1, 0x61763031

    if-eq v2, v1, :cond_6

    const v1, 0x64766176

    if-eq v2, v1, :cond_6

    const v1, 0x64766131

    if-eq v2, v1, :cond_6

    const v1, 0x64766865

    if-eq v2, v1, :cond_6

    const v1, 0x64766831

    if-ne v2, v1, :cond_1

    goto/16 :goto_4

    :cond_1
    const v1, 0x6d703461

    if-eq v2, v1, :cond_5

    const v1, 0x656e6361

    if-eq v2, v1, :cond_5

    const v1, 0x61632d33

    if-eq v2, v1, :cond_5

    const v1, 0x65632d33

    if-eq v2, v1, :cond_5

    const v1, 0x61632d34

    if-eq v2, v1, :cond_5

    const v1, 0x64747363

    if-eq v2, v1, :cond_5

    const v1, 0x64747365

    if-eq v2, v1, :cond_5

    const v1, 0x64747368

    if-eq v2, v1, :cond_5

    const v1, 0x6474736c

    if-eq v2, v1, :cond_5

    const v1, 0x73616d72

    if-eq v2, v1, :cond_5

    const v1, 0x73617762

    if-eq v2, v1, :cond_5

    const v1, 0x6c70636d

    if-eq v2, v1, :cond_5

    const v1, 0x736f7774

    if-eq v2, v1, :cond_5

    const v1, 0x74776f73

    if-eq v2, v1, :cond_5

    const v1, 0x2e6d7033

    if-eq v2, v1, :cond_5

    const v1, 0x616c6163

    if-eq v2, v1, :cond_5

    const v1, 0x616c6177

    if-eq v2, v1, :cond_5

    const v1, 0x756c6177

    if-eq v2, v1, :cond_5

    const v1, 0x4f707573

    if-eq v2, v1, :cond_5

    const v1, 0x664c6143

    if-ne v2, v1, :cond_2

    goto :goto_3

    :cond_2
    const v1, 0x54544d4c

    if-eq v2, v1, :cond_4

    const v1, 0x74783367

    if-eq v2, v1, :cond_4

    const v1, 0x77767474

    if-eq v2, v1, :cond_4

    const v1, 0x73747070

    if-eq v2, v1, :cond_4

    const v1, 0x63363038

    if-ne v2, v1, :cond_3

    goto :goto_2

    :cond_3
    const v1, 0x63616d6d

    if-ne v2, v1, :cond_7

    .line 802
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "application/x-camera-motion"

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-static {v1, v2, v6, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    iput-object v1, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_5

    :cond_4
    :goto_2
    move-object v1, p0

    move v5, p1

    move-object v6, p3

    .line 799
    invoke-static/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseTextSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;)V

    goto :goto_5

    :cond_5
    :goto_3
    move-object v1, p0

    move v5, p1

    move-object v6, p3

    move-object/from16 v8, p4

    move-object v9, v7

    move/from16 v7, p5

    .line 794
    invoke-static/range {v1 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseAudioSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V

    move-object v7, v9

    goto :goto_5

    :cond_6
    :goto_4
    move-object v1, p0

    move v5, p1

    move v6, p2

    move-object v8, v7

    move v9, v10

    move-object/from16 v7, p4

    .line 772
    invoke-static/range {v1 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseVideoSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V

    move-object v7, v8

    move v10, v9

    :cond_7
    :goto_5
    add-int/2addr v3, v4

    .line 805
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    :cond_8
    return-object v7
.end method

.method private static parseTextSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p6

    add-int/lit8 v3, p2, 0x10

    .line 812
    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    const v3, 0x54544d4c

    .line 819
    const-string v4, "application/ttml+xml"

    const/4 v5, 0x0

    const-wide v6, 0x7fffffffffffffffL

    if-ne v1, v3, :cond_0

    :goto_0
    move-object v9, v4

    move-object/from16 v18, v5

    move-wide/from16 v16, v6

    goto :goto_1

    :cond_0
    const v3, 0x74783367

    if-ne v1, v3, :cond_1

    add-int/lit8 v1, p3, -0x10

    .line 824
    new-array v3, v1, [B

    const/4 v4, 0x0

    .line 825
    invoke-virtual {v0, v3, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 826
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 827
    const-string v4, "application/x-quicktime-tx3g"

    goto :goto_0

    :cond_1
    const v0, 0x77767474

    if-ne v1, v0, :cond_2

    .line 828
    const-string v4, "application/x-mp4-vtt"

    goto :goto_0

    :cond_2
    const v0, 0x73747070

    if-ne v1, v0, :cond_3

    const-wide/16 v6, 0x0

    goto :goto_0

    :cond_3
    const v0, 0x63363038

    if-ne v1, v0, :cond_4

    const/4 v0, 0x1

    .line 835
    iput v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->requiredSampleTransformation:I

    const-string v4, "application/x-mp4-cea-608"

    goto :goto_0

    .line 843
    :goto_1
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v14, -0x1

    const/4 v15, 0x0

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/4 v12, 0x0

    move-object/from16 v13, p5

    .line 842
    invoke-static/range {v8 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    iput-object v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-void

    .line 838
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method private static parseTkhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;
    .locals 12

    const/16 v0, 0x8

    .line 635
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 636
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 637
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v1

    const/16 v2, 0x10

    if-nez v1, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move v3, v2

    .line 639
    :goto_0
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 640
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    const/4 v4, 0x4

    .line 642
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 644
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v5

    if-nez v1, :cond_1

    move v0, v4

    :cond_1
    const/4 v6, 0x0

    move v7, v6

    :goto_1
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v7, v0, :cond_5

    .line 647
    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int v11, v5, v7

    aget-byte v10, v10, v11

    const/4 v11, -0x1

    if-eq v10, v11, :cond_4

    if-nez v1, :cond_2

    .line 657
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v0

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v0

    :goto_2
    const-wide/16 v10, 0x0

    cmp-long v5, v0, v10

    if-nez v5, :cond_3

    goto :goto_3

    :cond_3
    move-wide v8, v0

    goto :goto_3

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 654
    :cond_5
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 665
    :goto_3
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 666
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 667
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 668
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 669
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 670
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result p0

    const/high16 v4, -0x10000

    const/high16 v5, 0x10000

    if-nez v0, :cond_6

    if-ne v1, v5, :cond_6

    if-ne v2, v4, :cond_6

    if-nez p0, :cond_6

    const/16 v6, 0x5a

    goto :goto_4

    :cond_6
    if-nez v0, :cond_7

    if-ne v1, v4, :cond_7

    if-ne v2, v5, :cond_7

    if-nez p0, :cond_7

    const/16 v6, 0x10e

    goto :goto_4

    :cond_7
    if-ne v0, v4, :cond_8

    if-nez v1, :cond_8

    if-nez v2, :cond_8

    if-ne p0, v4, :cond_8

    const/16 v6, 0xb4

    .line 685
    :cond_8
    :goto_4
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;

    invoke-direct {p0, v3, v8, v9, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;-><init>(IJI)V

    return-object p0
.end method

.method public static parseTrak(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ZZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    const v1, 0x6d646961

    .line 98
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v1

    const v2, 0x68646c72    # 4.3148E24f

    .line 99
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseHdlr(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->getTrackTypeForHdlr(I)I

    move-result v5

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v5, v2, :cond_0

    return-object v3

    :cond_0
    const v2, 0x746b6864

    .line 104
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseTkhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;

    move-result-object v2

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, p2, v6

    if-nez v4, :cond_1

    .line 106
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)J

    move-result-wide v8

    move-wide v10, v8

    goto :goto_0

    :cond_1
    move-wide/from16 v10, p2

    :goto_0
    move-object/from16 v4, p1

    .line 108
    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseMvhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v14

    cmp-long v4, v10, v6

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    const-wide/32 v12, 0xf4240

    .line 113
    invoke-static/range {v10 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v6

    :goto_1
    move-wide v10, v6

    const v4, 0x6d696e66

    .line 115
    invoke-virtual {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v4

    const v6, 0x7374626c

    .line 116
    invoke-virtual {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v4

    const v6, 0x6d646864

    .line 118
    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseMdhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;

    move-result-object v1

    const v6, 0x73747364

    .line 119
    invoke-virtual {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v4

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)I

    move-result v17

    .line 120
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)I

    move-result v18

    iget-object v6, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v19, v6

    check-cast v19, Ljava/lang/String;

    move-object/from16 v20, p4

    move/from16 v21, p6

    move-object/from16 v16, v4

    .line 119
    invoke-static/range {v16 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseStsd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;

    move-result-object v4

    if-nez p5, :cond_3

    const v6, 0x65647473

    .line 124
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseEdts(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)Landroid/util/Pair;

    move-result-object v0

    .line 125
    iget-object v6, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, [J

    .line 126
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, [J

    move-object/from16 v17, v0

    move-object/from16 v16, v6

    goto :goto_2

    :cond_3
    move-object/from16 v16, v3

    move-object/from16 v17, v16

    .line 128
    :goto_2
    iget-object v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v0, :cond_4

    return-object v3

    .line 129
    :cond_4
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)I

    move-result v0

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-object v12, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v13, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->requiredSampleTransformation:I

    move-wide v8, v14

    iget-object v14, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->trackEncryptionBoxes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget v15, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->nalUnitLengthFieldLength:I

    move v4, v0

    invoke-direct/range {v3 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;-><init>(IIJJJLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;I[J[J)V

    return-object v3
.end method

.method public static parseUdta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return-object v0

    .line 517
    :cond_0
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 p1, 0x8

    .line 518
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 519
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    if-lt v1, p1, :cond_2

    .line 520
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 521
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 522
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    const v4, 0x6d657461

    if-ne v3, v4, :cond_1

    .line 524
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    add-int/2addr v1, v2

    .line 525
    invoke-static {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseUdtaMeta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/2addr v1, v2

    .line 527
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static parseUdtaMeta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 4

    const/16 v0, 0xc

    .line 588
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 589
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    if-ge v0, p1, :cond_1

    .line 590
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 591
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 592
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    const v3, 0x696c7374

    if-ne v2, v3, :cond_0

    .line 594
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    add-int/2addr v0, v1

    .line 595
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseIlst(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/2addr v0, v1

    .line 597
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseVideoSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    add-int/lit8 v5, v1, 0x10

    .line 858
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    const/16 v5, 0x10

    .line 860
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 861
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v11

    .line 862
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v12

    const/16 v5, 0x32

    .line 865
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 867
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v5

    const v6, 0x656e6376

    const/4 v7, 0x0

    move/from16 v8, p1

    if-ne v8, v6, :cond_2

    .line 869
    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseSampleEntryEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 872
    iget-object v8, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v3, :cond_0

    move-object v3, v7

    goto :goto_0

    .line 874
    :cond_0
    iget-object v9, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;->schemeType:Ljava/lang/String;

    invoke-virtual {v3, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->copyWithSchemeType(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v3

    .line 875
    :goto_0
    iget-object v9, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->trackEncryptionBoxes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    aput-object v6, v9, p8

    .line 877
    :cond_1
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    :cond_2
    move-object/from16 v20, v3

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v9, -0x1

    move/from16 v16, v6

    move-object v6, v7

    move-object v14, v6

    move-object/from16 v17, v14

    move/from16 v18, v9

    const/4 v9, 0x0

    :goto_1
    sub-int v10, v5, v1

    if-ge v10, v2, :cond_1b

    .line 891
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 892
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v10

    .line 893
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v13

    if-nez v13, :cond_3

    .line 894
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v15

    sub-int/2addr v15, v1

    if-ne v15, v2, :cond_3

    goto/16 :goto_d

    :cond_3
    if-lez v13, :cond_4

    const/4 v3, 0x1

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    .line 898
    :goto_2
    const-string v15, "childAtomSize should be positive"

    invoke-static {v3, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 899
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    const v15, 0x61766343

    if-ne v3, v15, :cond_7

    if-nez v6, :cond_5

    const/4 v15, 0x1

    goto :goto_3

    :cond_5
    const/4 v15, 0x0

    .line 901
    :goto_3
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    add-int/lit8 v10, v10, 0x8

    .line 903
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 904
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;

    move-result-object v3

    .line 905
    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->initializationData:Ljava/util/List;

    .line 906
    iget v10, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->nalUnitLengthFieldLength:I

    iput v10, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->nalUnitLengthFieldLength:I

    if-nez v9, :cond_6

    .line 908
    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->pixelWidthAspectRatio:F

    move/from16 v16, v3

    .line 910
    :cond_6
    const-string/jumbo v3, "video/avc"

    goto :goto_5

    :cond_7
    const v15, 0x68766343

    if-ne v3, v15, :cond_9

    if-nez v6, :cond_8

    const/4 v15, 0x1

    goto :goto_4

    :cond_8
    const/4 v15, 0x0

    .line 911
    :goto_4
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    add-int/lit8 v10, v10, 0x8

    .line 913
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 914
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;

    move-result-object v3

    .line 915
    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->initializationData:Ljava/util/List;

    .line 916
    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->nalUnitLengthFieldLength:I

    iput v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->nalUnitLengthFieldLength:I

    .line 917
    const-string/jumbo v3, "video/hevc"

    :goto_5
    move-object v14, v6

    :goto_6
    move-object v6, v3

    goto/16 :goto_c

    :cond_9
    const v15, 0x64766343

    if-eq v3, v15, :cond_19

    const v15, 0x64767643

    if-ne v3, v15, :cond_a

    goto/16 :goto_b

    :cond_a
    const v15, 0x76706343

    if-ne v3, v15, :cond_d

    if-nez v6, :cond_b

    const/4 v15, 0x1

    goto :goto_7

    :cond_b
    const/4 v15, 0x0

    .line 924
    :goto_7
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    const v3, 0x76703038

    if-ne v8, v3, :cond_c

    .line 925
    const-string/jumbo v3, "video/x-vnd.on2.vp8"

    goto :goto_6

    :cond_c
    const-string/jumbo v3, "video/x-vnd.on2.vp9"

    goto :goto_6

    :cond_d
    const v15, 0x61763143

    if-ne v3, v15, :cond_f

    if-nez v6, :cond_e

    const/4 v15, 0x1

    goto :goto_8

    :cond_e
    const/4 v15, 0x0

    .line 927
    :goto_8
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 928
    const-string/jumbo v3, "video/av01"

    goto :goto_6

    :cond_f
    const v15, 0x64323633

    if-ne v3, v15, :cond_11

    if-nez v6, :cond_10

    const/4 v15, 0x1

    goto :goto_9

    :cond_10
    const/4 v15, 0x0

    .line 930
    :goto_9
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 931
    const-string/jumbo v3, "video/3gpp"

    goto :goto_6

    :cond_11
    const v15, 0x65736473

    if-ne v3, v15, :cond_13

    if-nez v6, :cond_12

    const/4 v15, 0x1

    goto :goto_a

    :cond_12
    const/4 v15, 0x0

    .line 933
    :goto_a
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 935
    invoke-static {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseEsdsFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Landroid/util/Pair;

    move-result-object v3

    .line 936
    iget-object v6, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    .line 937
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, [B

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    move-object v14, v3

    goto :goto_c

    :cond_13
    const v15, 0x70617370

    if-ne v3, v15, :cond_14

    .line 939
    invoke-static {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parsePaspFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)F

    move-result v3

    move/from16 v16, v3

    const/4 v9, 0x1

    goto :goto_c

    :cond_14
    const v15, 0x73763364

    if-ne v3, v15, :cond_15

    .line 942
    invoke-static {v0, v10, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseProjFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)[B

    move-result-object v3

    move-object/from16 v17, v3

    goto :goto_c

    :cond_15
    const v10, 0x73743364

    if-ne v3, v10, :cond_1a

    .line 944
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    const/4 v10, 0x3

    .line 945
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    if-nez v3, :cond_1a

    .line 947
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    if-eqz v3, :cond_18

    const/4 v15, 0x1

    if-eq v3, v15, :cond_17

    const/4 v15, 0x2

    if-eq v3, v15, :cond_17

    if-eq v3, v10, :cond_16

    goto :goto_c

    :cond_16
    move/from16 v18, v10

    goto :goto_c

    :cond_17
    move/from16 v18, v15

    goto :goto_c

    :cond_18
    const/16 v18, 0x0

    goto :goto_c

    .line 918
    :cond_19
    :goto_b
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;

    move-result-object v3

    if-eqz v3, :cond_1a

    .line 920
    iget-object v7, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;->codecs:Ljava/lang/String;

    .line 921
    const-string/jumbo v6, "video/dolby-vision"

    :cond_1a
    :goto_c
    add-int/2addr v5, v13

    goto/16 :goto_1

    :cond_1b
    :goto_d
    if-nez v6, :cond_1c

    return-void

    .line 976
    :cond_1c
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/high16 v13, -0x40800000    # -1.0f

    const/16 v19, 0x0

    const/4 v9, -0x1

    const/4 v10, -0x1

    move/from16 v15, p5

    move-object v8, v7

    move-object v7, v6

    move-object v6, v0

    .line 975
    invoke-static/range {v6 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    iput-object v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-void
.end method
