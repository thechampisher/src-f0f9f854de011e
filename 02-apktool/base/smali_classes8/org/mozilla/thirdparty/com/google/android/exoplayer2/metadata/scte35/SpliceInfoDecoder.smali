.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;
.super Ljava/lang/Object;
.source "SpliceInfoDecoder.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;


# static fields
.field private static final TYPE_PRIVATE_COMMAND:I = 0xff

.field private static final TYPE_SPLICE_INSERT:I = 0x5

.field private static final TYPE_SPLICE_NULL:I = 0x0

.field private static final TYPE_SPLICE_SCHEDULE:I = 0x4

.field private static final TYPE_TIME_SIGNAL:I = 0x6


# instance fields
.field private final sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

.field private timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 47
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    return-void
.end method


# virtual methods
.method public decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 6

    .line 53
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 56
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    if-eqz v1, :cond_0

    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->subsampleOffsetUs:J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 57
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getTimestampOffsetUs()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 58
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->timeUs:J

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;-><init>(J)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 59
    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->timeUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->subsampleOffsetUs:J

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustSampleTimestamp(J)J

    .line 62
    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    .line 63
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    .line 64
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 65
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->reset([BI)V

    .line 68
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v0, 0x27

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 69
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result p1

    int-to-long v1, p1

    const/16 p1, 0x20

    shl-long/2addr v1, p1

    .line 70
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result p1

    int-to-long v3, p1

    or-long/2addr v1, v3

    .line 72
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v3, 0x14

    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 73
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v3, 0xc

    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result p1

    .line 74
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 77
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v5, 0xe

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    if-eqz v3, :cond_6

    const/16 v4, 0xff

    if-eq v3, v4, :cond_5

    const/4 p1, 0x4

    if-eq v3, p1, :cond_4

    const/4 p1, 0x5

    if-eq v3, p1, :cond_3

    const/4 p1, 0x6

    if-eq v3, p1, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    .line 90
    :cond_2
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-static {p1, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;

    move-result-object p1

    goto :goto_0

    .line 86
    :cond_3
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-static {p1, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand;

    move-result-object p1

    goto :goto_0

    .line 83
    :cond_4
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand;

    move-result-object p1

    goto :goto_0

    .line 93
    :cond_5
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v3, p1, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;

    move-result-object p1

    goto :goto_0

    .line 80
    :cond_6
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceNullCommand;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceNullCommand;-><init>()V

    :goto_0
    const/4 v1, 0x0

    if-nez p1, :cond_7

    .line 99
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    new-array v0, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)V

    return-object p1

    :cond_7
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object p1, v0, v1

    invoke-direct {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)V

    return-object v2
.end method
