.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaUtil;
.super Ljava/lang/Object;
.source "CeaUtil.java"


# static fields
.field private static final COUNTRY_CODE:I = 0xb5

.field private static final PAYLOAD_TYPE_CC:I = 0x4

.field private static final PROVIDER_CODE_ATSC:I = 0x31

.field private static final PROVIDER_CODE_DIRECTV:I = 0x2f

.field private static final TAG:Ljava/lang/String; = "CeaUtil"

.field public static final USER_DATA_IDENTIFIER_GA94:I = 0x47413934

.field public static final USER_DATA_TYPE_CODE_MPEG_CC:I = 0x3


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static consume(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V
    .locals 10

    .line 46
    :goto_0
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_9

    .line 47
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaUtil;->readNon255TerminatedValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v0

    .line 48
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaUtil;->readNon255TerminatedValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v2

    .line 49
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v3

    add-int/2addr v3, v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_7

    .line 51
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    if-le v2, v4, :cond_0

    goto :goto_4

    :cond_0
    const/4 v4, 0x4

    if-ne v0, v4, :cond_8

    const/16 v0, 0x8

    if-lt v2, v0, :cond_8

    .line 56
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 57
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v2

    const/16 v4, 0x31

    const/4 v5, 0x0

    if-ne v2, v4, :cond_1

    .line 60
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    goto :goto_1

    :cond_1
    move v6, v5

    .line 62
    :goto_1
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    const/16 v8, 0x2f

    if-ne v2, v8, :cond_2

    .line 64
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    :cond_2
    const/16 v9, 0xb5

    if-ne v0, v9, :cond_4

    if-eq v2, v4, :cond_3

    if-ne v2, v8, :cond_4

    :cond_3
    const/4 v0, 0x3

    if-ne v7, v0, :cond_4

    move v0, v1

    goto :goto_2

    :cond_4
    move v0, v5

    :goto_2
    if-ne v2, v4, :cond_6

    const v2, 0x47413934

    if-ne v6, v2, :cond_5

    goto :goto_3

    :cond_5
    move v1, v5

    :goto_3
    and-int/2addr v0, v1

    :cond_6
    if-eqz v0, :cond_8

    .line 74
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaUtil;->consumeCcData(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    goto :goto_5

    .line 53
    :cond_7
    :goto_4
    const-string v0, "CeaUtil"

    const-string v1, "Skipping remainder of malformed SEI NAL unit."

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v3

    .line 77
    :cond_8
    :goto_5
    invoke-virtual {p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    goto :goto_0

    :cond_9
    return-void
.end method

.method public static consumeCcData(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V
    .locals 10

    .line 91
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_0

    and-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x1

    .line 98
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    mul-int/lit8 v6, v0, 0x3

    .line 102
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 103
    array-length v1, p3

    const/4 v2, 0x0

    move v9, v2

    :goto_0
    if-ge v9, v1, :cond_0

    aget-object v2, p3, v9

    .line 104
    invoke-virtual {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 105
    invoke-interface {v2, p2, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x1

    move-wide v3, p0

    .line 106
    invoke-interface/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static readNon255TerminatedValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I
    .locals 3

    const/4 v0, 0x0

    .line 127
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    if-nez v1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 130
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    add-int/2addr v0, v1

    const/16 v2, 0xff

    if-eq v1, v2, :cond_0

    return v0
.end method
