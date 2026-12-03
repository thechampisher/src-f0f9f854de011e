.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;
.super Ljava/lang/Object;
.source "Id3Decoder.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;
    }
.end annotation


# static fields
.field private static final FRAME_FLAG_V3_HAS_GROUP_IDENTIFIER:I = 0x20

.field private static final FRAME_FLAG_V3_IS_COMPRESSED:I = 0x80

.field private static final FRAME_FLAG_V3_IS_ENCRYPTED:I = 0x40

.field private static final FRAME_FLAG_V4_HAS_DATA_LENGTH:I = 0x1

.field private static final FRAME_FLAG_V4_HAS_GROUP_IDENTIFIER:I = 0x40

.field private static final FRAME_FLAG_V4_IS_COMPRESSED:I = 0x8

.field private static final FRAME_FLAG_V4_IS_ENCRYPTED:I = 0x4

.field private static final FRAME_FLAG_V4_IS_UNSYNCHRONIZED:I = 0x2

.field public static final ID3_HEADER_LENGTH:I = 0xa

.field public static final ID3_TAG:I = 0x494433

.field private static final ID3_TEXT_ENCODING_ISO_8859_1:I = 0x0

.field private static final ID3_TEXT_ENCODING_UTF_16:I = 0x1

.field private static final ID3_TEXT_ENCODING_UTF_16BE:I = 0x2

.field private static final ID3_TEXT_ENCODING_UTF_8:I = 0x3

.field public static final NO_FRAMES_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

.field private static final TAG:Ljava/lang/String; = "Id3Decoder"


# instance fields
.field private final framePredicate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->NO_FRAMES_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 89
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->framePredicate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    return-void
.end method

.method private static copyOfRangeIfValid([BII)[B
    .locals 0

    if-gt p2, p1, :cond_0

    .line 804
    sget-object p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    .line 806
    :cond_0
    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0
.end method

.method private static decodeApicFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 530
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 531
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 p1, p1, -0x1

    .line 533
    new-array v2, p1, [B

    const/4 v3, 0x0

    .line 534
    invoke-virtual {p0, v2, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 538
    const-string p0, "image/"

    const-string v4, "ISO-8859-1"

    const/4 v5, 0x2

    if-ne p2, v5, :cond_1

    .line 540
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/lang/String;

    const/4 v6, 0x3

    invoke-direct {p0, v2, v3, v6, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 541
    const-string p2, "image/jpg"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 542
    const-string p0, "image/jpeg"

    :cond_0
    move p2, v5

    goto :goto_0

    .line 545
    :cond_1
    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result p2

    .line 546
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v2, v3, p2, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x2f

    .line 547
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v6, -0x1

    if-ne v4, v6, :cond_2

    .line 548
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    move-object p0, v3

    :goto_0
    add-int/lit8 v3, p2, 0x1

    .line 552
    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    add-int/2addr p2, v5

    .line 555
    invoke-static {v2, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v4

    .line 556
    new-instance v5, Ljava/lang/String;

    sub-int v6, v4, p2

    invoke-direct {v5, v2, p2, v6, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 559
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result p2

    add-int/2addr v4, p2

    .line 560
    invoke-static {v2, v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->copyOfRangeIfValid([BII)[B

    move-result-object p1

    .line 562
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;

    invoke-direct {p2, p0, v5, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;-><init>(Ljava/lang/String;Ljava/lang/String;I[B)V

    return-object p2
.end method

.method private static decodeBinaryFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;
    .locals 2

    .line 707
    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 708
    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 710
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;

    invoke-direct {p0, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;-><init>(Ljava/lang/String;[B)V

    return-object p0
.end method

.method private static decodeChapterFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 601
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 602
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v1

    .line 603
    new-instance v3, Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    sub-int v4, v1, v0

    const-string v5, "ISO-8859-1"

    invoke-direct {v3, v2, v0, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    .line 605
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 607
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 608
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 609
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v1

    const-wide v6, 0xffffffffL

    cmp-long v8, v1, v6

    const-wide/16 v9, -0x1

    if-nez v8, :cond_0

    move-wide v1, v9

    .line 613
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v11

    cmp-long v6, v11, v6

    if-nez v6, :cond_1

    move-wide v8, v9

    goto :goto_0

    :cond_1
    move-wide v8, v11

    .line 618
    :goto_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    add-int/2addr v0, p1

    .line 620
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v7

    if-ge v7, v0, :cond_3

    move/from16 v7, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move-object/from16 v12, p5

    .line 621
    invoke-static {v7, p0, v10, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v13

    if-eqz v13, :cond_2

    .line 624
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 628
    :cond_3
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array v10, p0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    .line 629
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-wide v6, v1

    .line 630
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;

    invoke-direct/range {v2 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;-><init>(Ljava/lang/String;IIJJ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;)V

    return-object v2
.end method

.method private static decodeChapterTOCFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 641
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 642
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v1

    .line 643
    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    sub-int v4, v1, v0

    const-string v5, "ISO-8859-1"

    invoke-direct {v2, v3, v0, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    const/4 v3, 0x1

    add-int/2addr v1, v3

    .line 645
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 647
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    and-int/lit8 v4, v1, 0x2

    const/4 v6, 0x0

    if-eqz v4, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    and-int/2addr v1, v3

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v6

    .line 651
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    .line 652
    new-array v8, v7, [Ljava/lang/String;

    :goto_2
    if-ge v6, v7, :cond_2

    .line 654
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v9

    .line 655
    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v10

    .line 656
    new-instance v11, Ljava/lang/String;

    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    sub-int v13, v10, v9

    invoke-direct {v11, v12, v9, v13, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v11, v8, v6

    add-int/2addr v10, v3

    .line 657
    invoke-virtual {p0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 660
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    add-int/2addr v0, p1

    .line 662
    :cond_3
    :goto_3
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v5

    if-ge v5, v0, :cond_4

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move-object/from16 v9, p5

    .line 663
    invoke-static {v5, p0, v6, v7, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 666
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 670
    :cond_4
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    .line 671
    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 672
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;

    move-object/from16 p5, p0

    move-object p0, v0

    move/from16 p3, v1

    move-object p1, v2

    move/from16 p2, v4

    move-object/from16 p4, v8

    invoke-direct/range {p0 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;-><init>(Ljava/lang/String;ZZ[Ljava/lang/String;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;)V

    return-object p0
.end method

.method private static decodeCommentFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 573
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 574
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    .line 576
    new-array v4, v3, [B

    const/4 v5, 0x0

    .line 577
    invoke-virtual {p0, v4, v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 578
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4, v5, v3}, Ljava/lang/String;-><init>([BII)V

    sub-int/2addr p1, v0

    .line 580
    new-array v0, p1, [B

    .line 581
    invoke-virtual {p0, v0, v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 583
    invoke-static {v0, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result p0

    .line 584
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v5, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 586
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v3

    add-int/2addr p0, v3

    .line 587
    invoke-static {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v1

    .line 588
    invoke-static {v0, p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 590
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;

    invoke-direct {v0, v6, p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    .locals 19

    move/from16 v3, p0

    move-object/from16 v6, p1

    const-string v7, "Failed to decode frame: id="

    .line 280
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    .line 281
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 282
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    const/4 v8, 0x0

    const/4 v9, 0x3

    if-lt v3, v9, :cond_0

    .line 283
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, v8

    :goto_0
    const/4 v10, 0x4

    if-ne v3, v10, :cond_2

    .line 287
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    if-nez p2, :cond_1

    and-int/lit16 v11, v1, 0xff

    shr-int/lit8 v12, v1, 0x8

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x7

    or-int/2addr v11, v12

    shr-int/lit8 v12, v1, 0x10

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0xe

    or-int/2addr v11, v12

    shr-int/lit8 v1, v1, 0x18

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x15

    or-int/2addr v1, v11

    :cond_1
    :goto_1
    move v11, v1

    goto :goto_2

    :cond_2
    if-ne v3, v9, :cond_3

    .line 293
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    goto :goto_1

    .line 295
    :cond_3
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v1

    goto :goto_1

    :goto_2
    if-lt v3, v9, :cond_4

    .line 298
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v1

    move v12, v1

    goto :goto_3

    :cond_4
    move v12, v8

    :goto_3
    const/4 v13, 0x0

    if-nez v2, :cond_5

    if-nez v0, :cond_5

    if-nez v4, :cond_5

    if-nez v5, :cond_5

    if-nez v11, :cond_5

    if-nez v12, :cond_5

    .line 302
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    invoke-virtual {v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return-object v13

    .line 306
    :cond_5
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    add-int v14, v1, v11

    .line 307
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    const-string v15, "Id3Decoder"

    if-le v14, v1, :cond_6

    .line 308
    const-string v0, "Frame size exceeds remaining tag data"

    invoke-static {v15, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    invoke-virtual {v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return-object v13

    :cond_6
    if-eqz p4, :cond_7

    move v1, v3

    move v3, v0

    move-object/from16 v0, p4

    .line 314
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;->evaluate(IIIII)Z

    move-result v16

    move v0, v3

    move v3, v1

    move v1, v0

    move v0, v2

    move v2, v4

    move v4, v5

    if-nez v16, :cond_8

    .line 316
    invoke-virtual {v6, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return-object v13

    :cond_7
    move v1, v0

    move v0, v2

    move v2, v4

    move v4, v5

    :cond_8
    const/4 v5, 0x1

    if-ne v3, v9, :cond_c

    and-int/lit16 v9, v12, 0x80

    if-eqz v9, :cond_9

    move v9, v5

    goto :goto_4

    :cond_9
    move v9, v8

    :goto_4
    and-int/lit8 v16, v12, 0x40

    if-eqz v16, :cond_a

    move/from16 v16, v5

    goto :goto_5

    :cond_a
    move/from16 v16, v8

    :goto_5
    and-int/lit8 v12, v12, 0x20

    if-eqz v12, :cond_b

    move v12, v5

    goto :goto_6

    :cond_b
    move v12, v8

    :goto_6
    move/from16 v18, v8

    move v8, v9

    goto :goto_b

    :cond_c
    if-ne v3, v10, :cond_12

    and-int/lit8 v9, v12, 0x40

    if-eqz v9, :cond_d

    move v9, v5

    goto :goto_7

    :cond_d
    move v9, v8

    :goto_7
    and-int/lit8 v16, v12, 0x8

    if-eqz v16, :cond_e

    move/from16 v16, v5

    goto :goto_8

    :cond_e
    move/from16 v16, v8

    :goto_8
    and-int/lit8 v17, v12, 0x4

    if-eqz v17, :cond_f

    move/from16 v17, v5

    goto :goto_9

    :cond_f
    move/from16 v17, v8

    :goto_9
    and-int/lit8 v18, v12, 0x2

    if-eqz v18, :cond_10

    move/from16 v18, v5

    goto :goto_a

    :cond_10
    move/from16 v18, v8

    :goto_a
    and-int/2addr v12, v5

    if-eqz v12, :cond_11

    move v8, v5

    :cond_11
    move v12, v9

    move v9, v8

    move/from16 v8, v16

    move/from16 v16, v17

    goto :goto_b

    :cond_12
    move v9, v8

    move v12, v9

    move/from16 v16, v12

    move/from16 v18, v16

    :goto_b
    if-nez v8, :cond_28

    if-eqz v16, :cond_13

    goto/16 :goto_12

    :cond_13
    if-eqz v12, :cond_14

    add-int/lit8 v11, v11, -0x1

    .line 348
    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    :cond_14
    if-eqz v9, :cond_15

    add-int/lit8 v11, v11, -0x4

    .line 352
    invoke-virtual {v6, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    :cond_15
    if-eqz v18, :cond_16

    .line 355
    invoke-static {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->removeUnsynchronization(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v11

    :cond_16
    const/16 v8, 0x54

    const/4 v5, 0x2

    const/16 v9, 0x58

    if-ne v0, v8, :cond_18

    if-ne v1, v9, :cond_18

    if-ne v2, v9, :cond_18

    if-eq v3, v5, :cond_17

    if-ne v4, v9, :cond_18

    .line 362
    :cond_17
    :try_start_0
    invoke-static {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeTxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v5

    goto :goto_c

    :cond_18
    if-ne v0, v8, :cond_19

    .line 364
    invoke-static {v3, v0, v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v5

    .line 365
    invoke-static {v6, v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeTextInformationFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v5

    :goto_c
    move v10, v11

    move v11, v2

    move v2, v10

    move v10, v1

    move v12, v4

    move-object v1, v6

    move-object/from16 v16, v13

    goto/16 :goto_f

    :catchall_0
    move-exception v0

    move-object v1, v6

    goto/16 :goto_11

    :catch_0
    move-object v1, v6

    move-object/from16 v16, v13

    goto/16 :goto_10

    :cond_19
    const/16 v10, 0x57

    if-ne v0, v10, :cond_1b

    if-ne v1, v9, :cond_1b

    if-ne v2, v9, :cond_1b

    if-eq v3, v5, :cond_1a

    if-ne v4, v9, :cond_1b

    .line 368
    :cond_1a
    invoke-static {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeWxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    move-result-object v5

    goto :goto_c

    :cond_1b
    if-ne v0, v10, :cond_1c

    .line 370
    invoke-static {v3, v0, v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v5

    .line 371
    invoke-static {v6, v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeUrlLinkFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    move-result-object v5

    goto :goto_c

    :cond_1c
    const/16 v9, 0x49

    const/16 v10, 0x50

    if-ne v0, v10, :cond_1d

    const/16 v12, 0x52

    if-ne v1, v12, :cond_1d

    if-ne v2, v9, :cond_1d

    const/16 v12, 0x56

    if-ne v4, v12, :cond_1d

    .line 373
    invoke-static {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodePrivFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;

    move-result-object v5
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_c

    :cond_1d
    const/16 v12, 0x47

    move-object/from16 v16, v13

    const/16 v13, 0x4f

    if-ne v0, v12, :cond_1f

    const/16 v12, 0x45

    if-ne v1, v12, :cond_1f

    if-ne v2, v13, :cond_1f

    const/16 v12, 0x42

    if-eq v4, v12, :cond_1e

    if-ne v3, v5, :cond_1f

    .line 376
    :cond_1e
    :try_start_1
    invoke-static {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeGeobFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;

    move-result-object v5

    :goto_d
    move v10, v11

    move v11, v2

    move v2, v10

    move v10, v1

    move v12, v4

    move-object v1, v6

    goto/16 :goto_f

    :catch_1
    move-object v1, v6

    goto/16 :goto_10

    :cond_1f
    const/16 v12, 0x41

    const/16 v8, 0x43

    if-ne v3, v5, :cond_20

    if-ne v0, v10, :cond_21

    if-ne v1, v9, :cond_21

    if-ne v2, v8, :cond_21

    goto :goto_e

    :cond_20
    if-ne v0, v12, :cond_21

    if-ne v1, v10, :cond_21

    if-ne v2, v9, :cond_21

    if-ne v4, v8, :cond_21

    .line 379
    :goto_e
    invoke-static {v6, v11, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeApicFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;

    move-result-object v5

    goto :goto_d

    :cond_21
    const/16 v9, 0x4d

    if-ne v0, v8, :cond_23

    if-ne v1, v13, :cond_23

    if-ne v2, v9, :cond_23

    if-eq v4, v9, :cond_22

    if-ne v3, v5, :cond_23

    .line 382
    :cond_22
    invoke-static {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeCommentFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;

    move-result-object v5
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_d

    :cond_23
    if-ne v0, v8, :cond_24

    const/16 v5, 0x48

    if-ne v1, v5, :cond_24

    if-ne v2, v12, :cond_24

    if-ne v4, v10, :cond_24

    move v5, v11

    move v11, v2

    move v2, v5

    move/from16 v5, p3

    move v10, v1

    move v12, v4

    move-object v1, v6

    move/from16 v4, p2

    move-object/from16 v6, p4

    .line 384
    :try_start_2
    invoke-static/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeChapterFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;

    move-result-object v5
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move/from16 v3, p0

    move-object/from16 v1, p1

    goto :goto_f

    :catchall_1
    move-exception v0

    move-object/from16 v1, p1

    goto/16 :goto_11

    :catch_2
    move-object/from16 v1, p1

    goto :goto_10

    :cond_24
    move v10, v11

    move v11, v2

    move v2, v10

    move v10, v1

    move v12, v4

    if-ne v0, v8, :cond_25

    const/16 v1, 0x54

    if-ne v10, v1, :cond_25

    if-ne v11, v13, :cond_25

    if-ne v12, v8, :cond_25

    move/from16 v3, p0

    move-object/from16 v1, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    .line 387
    :try_start_3
    invoke-static/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeChapterTOCFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;

    move-result-object v5

    goto :goto_f

    :cond_25
    move/from16 v3, p0

    move-object/from16 v1, p1

    if-ne v0, v9, :cond_26

    const/16 v4, 0x4c

    if-ne v10, v4, :cond_26

    if-ne v11, v4, :cond_26

    const/16 v4, 0x54

    if-ne v12, v4, :cond_26

    .line 390
    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeMlltFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;

    move-result-object v5

    goto :goto_f

    .line 392
    :cond_26
    invoke-static {v3, v0, v10, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v4

    .line 393
    invoke-static {v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeBinaryFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;

    move-result-object v5

    :goto_f
    if-nez v5, :cond_27

    .line 396
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 397
    invoke-static {v3, v0, v10, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", frameSize="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 396
    invoke-static {v15, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 405
    :cond_27
    invoke-virtual {v1, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return-object v5

    .line 402
    :catch_3
    :goto_10
    :try_start_4
    const-string v0, "Unsupported character encoding"

    invoke-static {v15, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 405
    invoke-virtual {v1, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return-object v16

    :catchall_2
    move-exception v0

    :goto_11
    invoke-virtual {v1, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 406
    throw v0

    :cond_28
    :goto_12
    move-object v1, v6

    move-object/from16 v16, v13

    .line 341
    const-string v0, "Skipping unsupported compressed or encrypted frame"

    invoke-static {v15, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    invoke-virtual {v1, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return-object v16
.end method

.method private static decodeGeobFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 504
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 505
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 p1, p1, -0x1

    .line 507
    new-array v2, p1, [B

    const/4 v3, 0x0

    .line 508
    invoke-virtual {p0, v2, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 510
    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result p0

    .line 511
    new-instance v4, Ljava/lang/String;

    const-string v5, "ISO-8859-1"

    invoke-direct {v4, v2, v3, p0, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 p0, p0, 0x1

    .line 514
    invoke-static {v2, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v3

    .line 515
    invoke-static {v2, p0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 517
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v5

    add-int/2addr v3, v5

    .line 518
    invoke-static {v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v5

    .line 520
    invoke-static {v2, v3, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 522
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v0

    add-int/2addr v5, v0

    .line 523
    invoke-static {v2, v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->copyOfRangeIfValid([BII)[B

    move-result-object p1

    .line 525
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;

    invoke-direct {v0, v4, p0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    return-object v0
.end method

.method private static decodeHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;
    .locals 8

    .line 160
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x0

    const-string v3, "Id3Decoder"

    if-ge v0, v1, :cond_0

    .line 161
    const-string p0, "Data too short to be an ID3 tag"

    invoke-static {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 165
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v0

    const v1, 0x494433

    if-eq v0, v1, :cond_1

    .line 167
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected first three bytes of ID3 tag header: 0x"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%06X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 171
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/4 v1, 0x1

    .line 172
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 173
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 174
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readSynchSafeInt()I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x4

    if-ne v0, v6, :cond_2

    and-int/lit8 p0, v4, 0x40

    if-eqz p0, :cond_5

    .line 179
    const-string p0, "Skipped ID3 tag with majorVersion=2 and undefined compression scheme"

    invoke-static {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_2
    const/4 v6, 0x3

    if-ne v0, v6, :cond_3

    and-int/lit8 v2, v4, 0x40

    if-eqz v2, :cond_5

    .line 185
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 186
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    add-int/2addr v2, v7

    sub-int/2addr v5, v2

    goto :goto_0

    :cond_3
    if-ne v0, v7, :cond_7

    and-int/lit8 v2, v4, 0x40

    if-eqz v2, :cond_4

    .line 192
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readSynchSafeInt()I

    move-result v2

    add-int/lit8 v3, v2, -0x4

    .line 193
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    sub-int/2addr v5, v2

    :cond_4
    and-int/lit8 p0, v4, 0x10

    if-eqz p0, :cond_5

    add-int/lit8 v5, v5, -0xa

    :cond_5
    :goto_0
    if-ge v0, v7, :cond_6

    and-int/lit16 p0, v4, 0x80

    if-eqz p0, :cond_6

    goto :goto_1

    :cond_6
    const/4 v1, 0x0

    .line 207
    :goto_1
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;

    invoke-direct {p0, v0, v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;-><init>(IZI)V

    return-object p0

    .line 201
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Skipped ID3 tag with unsupported majorVersion="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method private static decodeMlltFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;
    .locals 10

    .line 677
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v1

    .line 678
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v2

    .line 679
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v3

    .line 680
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 681
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 683
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>()V

    .line 684
    invoke-virtual {v5, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->reset(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    add-int/lit8 p1, p1, -0xa

    mul-int/lit8 p1, p1, 0x8

    add-int p0, v0, v4

    .line 687
    div-int/2addr p1, p0

    move p0, v4

    .line 688
    new-array v4, p1, [I

    move-object v6, v5

    .line 689
    new-array v5, p1, [I

    const/4 v7, 0x0

    :goto_0
    if-ge v7, p1, :cond_0

    .line 691
    invoke-virtual {v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 692
    invoke-virtual {v6, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v9

    .line 693
    aput v8, v4, v7

    .line 694
    aput v9, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 697
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;-><init>(III[I[I)V

    return-object v0
.end method

.method private static decodePrivFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 490
    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 491
    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 493
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result p0

    .line 494
    new-instance v2, Ljava/lang/String;

    const-string v3, "ISO-8859-1"

    invoke-direct {v2, v0, v1, p0, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 p0, p0, 0x1

    .line 497
    invoke-static {v0, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->copyOfRangeIfValid([BII)[B

    move-result-object p0

    .line 499
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;

    invoke-direct {p1, v2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;-><init>(Ljava/lang/String;[B)V

    return-object p1
.end method

.method private static decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    if-le p2, p1, :cond_1

    .line 822
    array-length v0, p0

    if-le p2, v0, :cond_0

    goto :goto_0

    .line 825
    :cond_0
    new-instance v0, Ljava/lang/String;

    sub-int/2addr p2, p1

    invoke-direct {v0, p0, p1, p2, p3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0

    .line 823
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static decodeTextInformationFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ge p1, v1, :cond_0

    return-object v0

    .line 441
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    .line 442
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v3

    sub-int/2addr p1, v1

    .line 444
    new-array v1, p1, [B

    const/4 v4, 0x0

    .line 445
    invoke-virtual {p0, v1, v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 447
    invoke-static {v1, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result p0

    .line 448
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v1, v4, p0, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 450
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    invoke-direct {p0, p2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private static decodeTxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 417
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 418
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v2

    sub-int/2addr p1, v0

    .line 420
    new-array v0, p1, [B

    const/4 v3, 0x0

    .line 421
    invoke-virtual {p0, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 423
    invoke-static {v0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result p0

    .line 424
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v3, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 426
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v3

    add-int/2addr p0, v3

    .line 427
    invoke-static {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v1

    .line 428
    invoke-static {v0, p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 430
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    const-string v1, "TXXX"

    invoke-direct {v0, v1, p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static decodeUrlLinkFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 479
    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 480
    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 482
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result p0

    .line 483
    new-instance p1, Ljava/lang/String;

    const-string v2, "ISO-8859-1"

    invoke-direct {p1, v0, v1, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 485
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private static decodeWxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 461
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 462
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v2

    sub-int/2addr p1, v0

    .line 464
    new-array v0, p1, [B

    const/4 v3, 0x0

    .line 465
    invoke-virtual {p0, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 467
    invoke-static {v0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result p0

    .line 468
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v3, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 470
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v1

    add-int/2addr p0, v1

    .line 471
    invoke-static {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v1

    .line 472
    const-string v2, "ISO-8859-1"

    invoke-static {v0, p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 474
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    const-string v1, "WXXX"

    invoke-direct {v0, v1, p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static delimiterLength(I)I
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static getCharsetName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 750
    const-string p0, "ISO-8859-1"

    return-object p0

    .line 747
    :cond_0
    const-string p0, "UTF-8"

    return-object p0

    .line 745
    :cond_1
    const-string p0, "UTF-16BE"

    return-object p0

    .line 743
    :cond_2
    const-string p0, "UTF-16"

    return-object p0
.end method

.method private static getFrameId(IIIII)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 756
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%c%c%c"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 757
    :cond_0
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    filled-new-array {p1, p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%c%c%c%c"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static indexOfEos([BII)I
    .locals 1

    .line 761
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result p1

    if-eqz p2, :cond_3

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    goto :goto_1

    .line 769
    :cond_0
    :goto_0
    array-length p2, p0

    add-int/lit8 p2, p2, -0x1

    if-ge p1, p2, :cond_2

    .line 770
    rem-int/lit8 p2, p1, 0x2

    if-nez p2, :cond_1

    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    if-nez p2, :cond_1

    return p1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    .line 773
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result p1

    goto :goto_0

    .line 776
    :cond_2
    array-length p0, p0

    return p0

    :cond_3
    :goto_1
    return p1
.end method

.method private static indexOfZeroByte([BI)I
    .locals 1

    .line 780
    :goto_0
    array-length v0, p0

    if-ge p1, v0, :cond_1

    .line 781
    aget-byte v0, p0, p1

    if-nez v0, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 785
    :cond_1
    array-length p0, p0

    return p0
.end method

.method static synthetic lambda$static$0(IIIII)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private static removeUnsynchronization(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I
    .locals 5

    .line 722
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 723
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result p0

    move v1, p0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    add-int v3, p0, p1

    if-ge v2, v3, :cond_1

    .line 725
    aget-byte v3, v0, v1

    const/16 v4, 0xff

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_0

    aget-byte v3, v0, v2

    if-nez v3, :cond_0

    sub-int v3, v1, p0

    add-int/lit8 v1, v1, 0x2

    sub-int v3, p1, v3

    add-int/lit8 v3, v3, -0x2

    .line 727
    invoke-static {v0, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 p1, p1, -0x1

    :cond_0
    move v1, v2

    goto :goto_0

    :cond_1
    return p1
.end method

.method private static validateFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZ)Z
    .locals 18

    move-object/from16 v1, p0

    move/from16 v0, p1

    .line 212
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    .line 214
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    const/4 v4, 0x1

    move/from16 v5, p2

    if-lt v3, v5, :cond_c

    const/4 v3, 0x3

    const/4 v6, 0x0

    if-lt v0, v3, :cond_0

    .line 220
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v7

    .line 221
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v8

    .line 222
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v10

    goto :goto_1

    .line 224
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v7

    .line 225
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v8, v8

    move v10, v6

    :goto_1
    const-wide/16 v11, 0x0

    if-nez v7, :cond_1

    cmp-long v7, v8, v11

    if-nez v7, :cond_1

    if-nez v10, :cond_1

    .line 269
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return v4

    :cond_1
    const/4 v7, 0x4

    if-ne v0, v7, :cond_3

    if-nez p3, :cond_3

    const-wide/32 v13, 0x808080

    and-long/2addr v13, v8

    cmp-long v11, v13, v11

    if-eqz v11, :cond_2

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return v6

    :cond_2
    const-wide/16 v11, 0xff

    and-long v13, v8, v11

    const/16 v15, 0x8

    shr-long v15, v8, v15

    and-long/2addr v15, v11

    const/16 v17, 0x7

    shl-long v15, v15, v17

    or-long/2addr v13, v15

    const/16 v15, 0x10

    shr-long v15, v8, v15

    and-long/2addr v15, v11

    const/16 v17, 0xe

    shl-long v15, v15, v17

    or-long/2addr v13, v15

    const/16 v15, 0x18

    shr-long/2addr v8, v15

    and-long/2addr v8, v11

    const/16 v11, 0x15

    shl-long/2addr v8, v11

    or-long/2addr v8, v13

    :cond_3
    if-ne v0, v7, :cond_6

    and-int/lit8 v3, v10, 0x40

    if-eqz v3, :cond_4

    move v3, v4

    goto :goto_2

    :cond_4
    move v3, v6

    :goto_2
    and-int/lit8 v7, v10, 0x1

    if-eqz v7, :cond_5

    goto :goto_4

    :cond_5
    move v4, v6

    goto :goto_4

    :cond_6
    if-ne v0, v3, :cond_8

    and-int/lit8 v3, v10, 0x20

    if-eqz v3, :cond_7

    move v3, v4

    goto :goto_3

    :cond_7
    move v3, v6

    :goto_3
    and-int/lit16 v7, v10, 0x80

    if-eqz v7, :cond_5

    goto :goto_4

    :cond_8
    move v3, v6

    move v4, v3

    :goto_4
    if-eqz v4, :cond_9

    add-int/lit8 v3, v3, 0x4

    :cond_9
    int-to-long v3, v3

    cmp-long v3, v8, v3

    if-gez v3, :cond_a

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return v6

    .line 261
    :cond_a
    :try_start_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v3, v3

    cmp-long v3, v3, v8

    if-gez v3, :cond_b

    .line 269
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return v6

    :cond_b
    long-to-int v3, v8

    .line 264
    :try_start_2
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 269
    :cond_c
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    return v4

    :catchall_0
    move-exception v0

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 270
    throw v0
.end method


# virtual methods
.method public decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 1

    .line 103
    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 104
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decode([BI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object p1

    return-object p1
.end method

.method public decode([BI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 6

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([BI)V

    .line 120
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return-object p2

    .line 125
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    .line 126
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    const/4 v3, 0x6

    goto :goto_0

    :cond_1
    const/16 v3, 0xa

    .line 127
    :goto_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v4

    .line 128
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 129
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v4

    invoke-static {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->removeUnsynchronization(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v4

    :cond_2
    add-int/2addr v2, v4

    .line 131
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 134
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->validateFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZ)Z

    move-result v2

    if-nez v2, :cond_4

    .line 135
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v2

    const/4 v4, 0x4

    if-ne v2, v4, :cond_3

    const/4 v2, 0x1

    invoke-static {v1, v4, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->validateFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZ)Z

    move-result v4

    if-eqz v4, :cond_3

    move v4, v2

    goto :goto_1

    .line 138
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to validate ID3 tag with majorVersion="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Id3Decoder"

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    .line 143
    :cond_4
    :goto_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result p2

    if-lt p2, v3, :cond_5

    .line 144
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result p2

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->framePredicate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    invoke-static {p2, v1, v4, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 147
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 151
    :cond_5
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    return-object p1
.end method
