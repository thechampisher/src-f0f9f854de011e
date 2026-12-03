.class public final Landroidx/media3/extractor/ts/DtsReader;
.super Ljava/lang/Object;
.source "DtsReader.java"

# interfaces
.implements Landroidx/media3/extractor/ts/ElementaryStreamReader;


# static fields
.field private static final CORE_HEADER_SIZE:I = 0x12

.field static final EXTSS_HEADER_SIZE_MAX:I = 0x1000

.field static final FTOC_MAX_HEADER_SIZE:I = 0x1520

.field private static final STATE_CHECKING_FOR_EXTSS_AFTER_CORE:I = 0x7

.field private static final STATE_FINDING_EXTSS_HEADER_SIZE:I = 0x2

.field private static final STATE_FINDING_SYNC:I = 0x0

.field private static final STATE_FINDING_UHD_HEADER_SIZE:I = 0x4

.field private static final STATE_READING_CORE_HEADER:I = 0x1

.field private static final STATE_READING_EXTSS_HEADER:I = 0x3

.field private static final STATE_READING_SAMPLE:I = 0x6

.field private static final STATE_READING_UHD_HEADER:I = 0x5


# instance fields
.field private bytesRead:I

.field private final containerMimeType:Ljava/lang/String;

.field private coreFormatPendingEmit:Z

.field private coreSampleSize:I

.field private extSyncBytes:I

.field private extensionSubstreamHeaderSize:I

.field private format:Landroidx/media3/common/Format;

.field private formatId:Ljava/lang/String;

.field private frameType:I

.field private hasCore:Z

.field private final headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

.field private final language:Ljava/lang/String;

.field private output:Landroidx/media3/extractor/TrackOutput;

.field private pendingTimeUs:J

.field private final roleFlags:I

.field private sampleDurationUs:J

.field private sampleSize:I

.field private skipExtssUntilCore:Z

.field private state:I

.field private syncBytes:I

.field private timeUs:J

.field private final uhdAudioChunkId:Ljava/util/concurrent/atomic/AtomicInteger;

.field private uhdHeaderSize:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 2

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    new-array p3, p3, [B

    invoke-direct {v0, p3}, Landroidx/media3/common/util/ParsableByteArray;-><init>([B)V

    iput-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    const/4 p3, 0x0

    .line 116
    iput p3, p0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 117
    iput-wide v0, p0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 118
    iput-wide v0, p0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    .line 119
    new-instance p3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object p3, p0, Landroidx/media3/extractor/ts/DtsReader;->uhdAudioChunkId:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p3, -0x1

    .line 120
    iput p3, p0, Landroidx/media3/extractor/ts/DtsReader;->extensionSubstreamHeaderSize:I

    .line 121
    iput p3, p0, Landroidx/media3/extractor/ts/DtsReader;->uhdHeaderSize:I

    .line 122
    iput-object p1, p0, Landroidx/media3/extractor/ts/DtsReader;->language:Ljava/lang/String;

    .line 123
    iput p2, p0, Landroidx/media3/extractor/ts/DtsReader;->roleFlags:I

    .line 124
    iput-object p4, p0, Landroidx/media3/extractor/ts/DtsReader;->containerMimeType:Ljava/lang/String;

    return-void
.end method

.method private continueRead(Landroidx/media3/common/util/ParsableByteArray;[BI)Z
    .locals 2

    .line 349
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    iget v1, p0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    sub-int v1, p3, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 350
    iget v1, p0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    invoke-virtual {p1, p2, v1, v0}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 351
    iget p1, p0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    add-int/2addr p1, v0

    iput p1, p0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    if-ne p1, p3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private parseCoreHeader()V
    .locals 8
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    const/4 v0, 0x1

    .line 388
    iput-boolean v0, p0, Landroidx/media3/extractor/ts/DtsReader;->hasCore:Z

    .line 389
    iget-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    .line 390
    iget-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    if-nez v1, :cond_0

    .line 391
    iget-object v3, p0, Landroidx/media3/extractor/ts/DtsReader;->formatId:Ljava/lang/String;

    iget-object v4, p0, Landroidx/media3/extractor/ts/DtsReader;->language:Ljava/lang/String;

    iget v5, p0, Landroidx/media3/extractor/ts/DtsReader;->roleFlags:I

    iget-object v6, p0, Landroidx/media3/extractor/ts/DtsReader;->containerMimeType:Ljava/lang/String;

    const/4 v7, 0x0

    .line 392
    invoke-static/range {v2 .. v7}, Landroidx/media3/extractor/DtsUtil;->parseDtsFormat([BLjava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/Format;

    move-result-object v1

    iput-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    .line 393
    iput-boolean v0, p0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    .line 395
    :cond_0
    invoke-static {v2}, Landroidx/media3/extractor/DtsUtil;->getDtsFrameSize([B)I

    move-result v0

    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->sampleSize:I

    .line 401
    invoke-static {v2}, Landroidx/media3/extractor/DtsUtil;->parseDtsAudioSampleCount([B)I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    iget v2, v2, Landroidx/media3/common/Format;->sampleRate:I

    .line 400
    invoke-static {v0, v1, v2}, Landroidx/media3/common/util/Util;->sampleCountToDurationUs(JI)J

    move-result-wide v0

    .line 399
    invoke-static {v0, v1}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Landroidx/media3/extractor/ts/DtsReader;->sampleDurationUs:J

    return-void
.end method

.method private parseExtensionSubstreamHeader()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 407
    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v0

    invoke-static {v0}, Landroidx/media3/extractor/DtsUtil;->parseDtsHdHeader([B)Landroidx/media3/extractor/DtsUtil$DtsHeader;

    move-result-object v0

    .line 408
    invoke-direct {p0, v0}, Landroidx/media3/extractor/ts/DtsReader;->updateFormatWithDtsHeaderInfo(Landroidx/media3/extractor/DtsUtil$DtsHeader;)V

    .line 409
    iget v1, v0, Landroidx/media3/extractor/DtsUtil$DtsHeader;->frameSize:I

    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->sampleSize:I

    .line 410
    iget-wide v1, v0, Landroidx/media3/extractor/DtsUtil$DtsHeader;->frameDurationUs:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    .line 411
    iget-wide v0, v0, Landroidx/media3/extractor/DtsUtil$DtsHeader;->frameDurationUs:J

    iput-wide v0, p0, Landroidx/media3/extractor/ts/DtsReader;->sampleDurationUs:J

    :cond_0
    return-void
.end method

.method private parseUhdHeader()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 418
    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    .line 419
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->uhdAudioChunkId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v0, v1}, Landroidx/media3/extractor/DtsUtil;->parseDtsUhdHeader([BLjava/util/concurrent/atomic/AtomicInteger;)Landroidx/media3/extractor/DtsUtil$DtsHeader;

    move-result-object v0

    .line 421
    iget v1, p0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 422
    invoke-direct {p0, v0}, Landroidx/media3/extractor/ts/DtsReader;->updateFormatWithDtsHeaderInfo(Landroidx/media3/extractor/DtsUtil$DtsHeader;)V

    .line 424
    :cond_0
    iget v1, v0, Landroidx/media3/extractor/DtsUtil$DtsHeader;->frameSize:I

    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->sampleSize:I

    .line 425
    iget-wide v1, v0, Landroidx/media3/extractor/DtsUtil$DtsHeader;->frameDurationUs:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_1
    iget-wide v0, v0, Landroidx/media3/extractor/DtsUtil$DtsHeader;->frameDurationUs:J

    :goto_0
    iput-wide v0, p0, Landroidx/media3/extractor/ts/DtsReader;->sampleDurationUs:J

    return-void
.end method

.method private setHeaderScratchBytesFromSyncWord(I)V
    .locals 3

    .line 377
    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v0

    shr-int/lit8 v1, p1, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    .line 378
    aput-byte v1, v0, v2

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    .line 379
    aput-byte v1, v0, v2

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    .line 380
    aput-byte v1, v0, v2

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 v1, 0x3

    .line 381
    aput-byte p1, v0, v1

    const/4 p1, 0x4

    .line 382
    iput p1, p0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    return-void
.end method

.method private skipToNextSyncWord(Landroidx/media3/common/util/ParsableByteArray;)Z
    .locals 3

    .line 363
    :cond_0
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 364
    iget v0, p0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    .line 365
    invoke-virtual {p1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    or-int/2addr v0, v2

    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    .line 366
    invoke-static {v0}, Landroidx/media3/extractor/DtsUtil;->getFrameType(I)I

    move-result v0

    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    if-eqz v0, :cond_0

    .line 368
    iget p1, p0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    invoke-direct {p0, p1}, Landroidx/media3/extractor/ts/DtsReader;->setHeaderScratchBytesFromSyncWord(I)V

    .line 369
    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method private updateFormatWithDtsHeaderInfo(Landroidx/media3/extractor/DtsUtil$DtsHeader;)V
    .locals 3
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 430
    iget v0, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->sampleRate:I

    const v1, -0x7fffffff

    if-eq v0, v1, :cond_5

    iget v0, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->channelCount:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto/16 :goto_2

    .line 434
    :cond_0
    iget-object v0, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->mimeType:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 435
    iget-object v0, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->mimeType:Ljava/lang/String;

    goto :goto_0

    .line 436
    :cond_1
    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    if-eqz v0, :cond_2

    iget-object v0, v0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 437
    :goto_0
    iget-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    if-nez v1, :cond_3

    iget v1, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->channelCount:I

    iget-object v2, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    iget v2, v2, Landroidx/media3/common/Format;->channelCount:I

    if-ne v1, v2, :cond_3

    iget v1, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->sampleRate:I

    iget-object v2, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    iget v2, v2, Landroidx/media3/common/Format;->sampleRate:I

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    iget-object v1, v1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 441
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 442
    :cond_3
    iget-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    if-nez v1, :cond_4

    new-instance v1, Landroidx/media3/common/Format$Builder;

    invoke-direct {v1}, Landroidx/media3/common/Format$Builder;-><init>()V

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 443
    :goto_1
    iget-object v2, p0, Landroidx/media3/extractor/ts/DtsReader;->formatId:Ljava/lang/String;

    .line 445
    invoke-virtual {v1, v2}, Landroidx/media3/common/Format$Builder;->setId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    iget-object v2, p0, Landroidx/media3/extractor/ts/DtsReader;->containerMimeType:Ljava/lang/String;

    .line 446
    invoke-virtual {v1, v2}, Landroidx/media3/common/Format$Builder;->setContainerMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 447
    invoke-virtual {v1, v0}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    iget v1, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->channelCount:I

    .line 448
    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setChannelCount(I)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    iget p1, p1, Landroidx/media3/extractor/DtsUtil$DtsHeader;->sampleRate:I

    .line 449
    invoke-virtual {v0, p1}, Landroidx/media3/common/Format$Builder;->setSampleRate(I)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->language:Ljava/lang/String;

    .line 450
    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setLanguage(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    iget v0, p0, Landroidx/media3/extractor/ts/DtsReader;->roleFlags:I

    .line 451
    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setRoleFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    .line 452
    invoke-virtual {p1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    .line 453
    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    invoke-interface {v0, p1}, Landroidx/media3/extractor/TrackOutput;->format(Landroidx/media3/common/Format;)V

    const/4 p1, 0x0

    .line 454
    iput-boolean p1, p0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    :cond_5
    :goto_2
    return-void
.end method


# virtual methods
.method public consume(Landroidx/media3/common/util/ParsableByteArray;)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 163
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    :cond_0
    :goto_0
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v2

    if-lez v2, :cond_16

    .line 165
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    const/4 v3, 0x7

    const/4 v4, 0x3

    const/4 v5, 0x6

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v8, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x1

    const/4 v11, 0x0

    packed-switch v2, :pswitch_data_0

    .line 314
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 266
    :goto_1
    :pswitch_0
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v2

    if-lez v2, :cond_1

    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    if-ge v2, v9, :cond_1

    .line 267
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    shl-int/lit8 v2, v2, 0x8

    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    .line 268
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    or-int/2addr v2, v3

    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    .line 269
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    add-int/2addr v2, v10

    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    goto :goto_1

    .line 271
    :cond_1
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    if-ne v2, v9, :cond_0

    .line 272
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    invoke-static {v2}, Landroidx/media3/extractor/DtsUtil;->getFrameType(I)I

    move-result v2

    if-ne v2, v8, :cond_2

    .line 273
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    invoke-direct {v0, v2}, Landroidx/media3/extractor/ts/DtsReader;->setHeaderScratchBytesFromSyncWord(I)V

    .line 274
    iput v8, v0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    .line 275
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    .line 276
    iput v8, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto :goto_0

    .line 278
    :cond_2
    iget-boolean v2, v0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    if-eqz v2, :cond_3

    .line 279
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    iget-object v3, v0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Format;

    invoke-interface {v2, v3}, Landroidx/media3/extractor/TrackOutput;->format(Landroidx/media3/common/Format;)V

    .line 280
    iput-boolean v11, v0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    .line 282
    :cond_3
    iget-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    cmp-long v2, v2, v6

    if-eqz v2, :cond_4

    move v2, v10

    goto :goto_2

    :cond_4
    move v2, v11

    :goto_2
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 283
    iget-wide v13, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 284
    iget-object v12, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x1

    move/from16 v16, v2

    invoke-interface/range {v12 .. v18}, Landroidx/media3/extractor/TrackOutput;->sampleMetadata(JIIILandroidx/media3/extractor/TrackOutput$CryptoData;)V

    .line 285
    iget-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    iget-wide v9, v0, Landroidx/media3/extractor/ts/DtsReader;->sampleDurationUs:J

    add-long/2addr v2, v9

    iput-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 286
    iget-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    cmp-long v5, v2, v6

    if-eqz v5, :cond_6

    cmp-long v5, v2, v13

    if-eqz v5, :cond_5

    .line 288
    iput-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 290
    :cond_5
    iput-wide v6, v0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    .line 292
    :cond_6
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    .line 294
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    .line 295
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    .line 296
    invoke-static {v2}, Landroidx/media3/extractor/DtsUtil;->getFrameType(I)I

    move-result v2

    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    if-eq v2, v4, :cond_9

    const/4 v12, 0x4

    if-ne v2, v12, :cond_7

    goto :goto_3

    :cond_7
    const/4 v15, 0x1

    if-ne v2, v15, :cond_8

    .line 303
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    invoke-direct {v0, v2}, Landroidx/media3/extractor/ts/DtsReader;->setHeaderScratchBytesFromSyncWord(I)V

    .line 304
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    .line 305
    iput v15, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 307
    :cond_8
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    .line 308
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 299
    :cond_9
    :goto_3
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    invoke-direct {v0, v2}, Landroidx/media3/extractor/ts/DtsReader;->setHeaderScratchBytesFromSyncWord(I)V

    .line 300
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    const/4 v12, 0x4

    .line 301
    iput v12, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 231
    :pswitch_1
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v2

    iget v4, v0, Landroidx/media3/extractor/ts/DtsReader;->sampleSize:I

    iget v5, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    sub-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 232
    iget-object v4, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    invoke-interface {v4, v1, v2}, Landroidx/media3/extractor/TrackOutput;->sampleData(Landroidx/media3/common/util/ParsableByteArray;I)V

    .line 233
    iget v4, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    add-int/2addr v4, v2

    iput v4, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    .line 234
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->sampleSize:I

    if-ne v4, v2, :cond_0

    .line 235
    iget v4, v0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    const/4 v15, 0x1

    if-ne v4, v15, :cond_a

    .line 236
    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    .line 237
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    .line 238
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    .line 239
    iput v3, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 242
    :cond_a
    iget-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    cmp-long v2, v2, v6

    if-eqz v2, :cond_b

    const/4 v2, 0x1

    goto :goto_4

    :cond_b
    move v2, v11

    :goto_4
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 243
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->sampleSize:I

    .line 245
    iget v3, v0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    if-ne v3, v8, :cond_c

    iget v4, v0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    goto :goto_5

    :cond_c
    move v4, v11

    :goto_5
    add-int v20, v2, v4

    .line 246
    iget-wide v4, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 247
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    const/4 v12, 0x4

    if-ne v3, v12, :cond_d

    move/from16 v19, v11

    goto :goto_6

    :cond_d
    const/16 v19, 0x1

    :goto_6
    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v16, v2

    move-wide/from16 v17, v4

    invoke-interface/range {v16 .. v22}, Landroidx/media3/extractor/TrackOutput;->sampleMetadata(JIIILandroidx/media3/extractor/TrackOutput$CryptoData;)V

    .line 253
    iget-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    iget-wide v4, v0, Landroidx/media3/extractor/ts/DtsReader;->sampleDurationUs:J

    add-long/2addr v2, v4

    iput-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 254
    iget-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    cmp-long v4, v2, v6

    if-eqz v4, :cond_f

    cmp-long v4, v2, v17

    if-eqz v4, :cond_e

    .line 256
    iput-wide v2, v0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 258
    :cond_e
    iput-wide v6, v0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    .line 260
    :cond_f
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    .line 261
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 223
    :pswitch_2
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    iget v3, v0, Landroidx/media3/extractor/ts/DtsReader;->uhdHeaderSize:I

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/extractor/ts/DtsReader;->continueRead(Landroidx/media3/common/util/ParsableByteArray;[BI)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 224
    invoke-direct {v0}, Landroidx/media3/extractor/ts/DtsReader;->parseUhdHeader()V

    .line 225
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2, v11}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 226
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    iget-object v3, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    iget v4, v0, Landroidx/media3/extractor/ts/DtsReader;->uhdHeaderSize:I

    invoke-interface {v2, v3, v4}, Landroidx/media3/extractor/TrackOutput;->sampleData(Landroidx/media3/common/util/ParsableByteArray;I)V

    .line 227
    iput v5, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 211
    :pswitch_3
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    invoke-direct {v0, v1, v2, v5}, Landroidx/media3/extractor/ts/DtsReader;->continueRead(Landroidx/media3/common/util/ParsableByteArray;[BI)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 212
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/extractor/DtsUtil;->parseDtsUhdHeaderSize([B)I

    move-result v2

    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->uhdHeaderSize:I

    .line 214
    iget v3, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    if-le v3, v2, :cond_10

    sub-int v2, v3, v2

    sub-int/2addr v3, v2

    .line 216
    iput v3, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    .line 217
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v1, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    :cond_10
    const/4 v2, 0x5

    .line 219
    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 202
    :pswitch_4
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    iget v3, v0, Landroidx/media3/extractor/ts/DtsReader;->extensionSubstreamHeaderSize:I

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/extractor/ts/DtsReader;->continueRead(Landroidx/media3/common/util/ParsableByteArray;[BI)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 203
    invoke-direct {v0}, Landroidx/media3/extractor/ts/DtsReader;->parseExtensionSubstreamHeader()V

    .line 204
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2, v11}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 205
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    iget-object v3, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    iget v4, v0, Landroidx/media3/extractor/ts/DtsReader;->extensionSubstreamHeaderSize:I

    invoke-interface {v2, v3, v4}, Landroidx/media3/extractor/TrackOutput;->sampleData(Landroidx/media3/common/util/ParsableByteArray;I)V

    .line 206
    iput v5, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 195
    :pswitch_5
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/extractor/ts/DtsReader;->continueRead(Landroidx/media3/common/util/ParsableByteArray;[BI)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 196
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    .line 197
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/extractor/DtsUtil;->parseDtsHdHeaderSize([B)I

    move-result v2

    iput v2, v0, Landroidx/media3/extractor/ts/DtsReader;->extensionSubstreamHeaderSize:I

    .line 198
    iput v4, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 186
    :pswitch_6
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    const/16 v3, 0x12

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/extractor/ts/DtsReader;->continueRead(Landroidx/media3/common/util/ParsableByteArray;[BI)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 187
    invoke-direct {v0}, Landroidx/media3/extractor/ts/DtsReader;->parseCoreHeader()V

    .line 188
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2, v11}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 189
    iget-object v2, v0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    iget-object v4, v0, Landroidx/media3/extractor/ts/DtsReader;->headerScratchBytes:Landroidx/media3/common/util/ParsableByteArray;

    invoke-interface {v2, v4, v3}, Landroidx/media3/extractor/TrackOutput;->sampleData(Landroidx/media3/common/util/ParsableByteArray;I)V

    .line 190
    iput v5, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 167
    :pswitch_7
    invoke-direct/range {p0 .. p1}, Landroidx/media3/extractor/ts/DtsReader;->skipToNextSyncWord(Landroidx/media3/common/util/ParsableByteArray;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 168
    iget-boolean v2, v0, Landroidx/media3/extractor/ts/DtsReader;->skipExtssUntilCore:Z

    if-eqz v2, :cond_11

    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    if-ne v2, v8, :cond_11

    .line 169
    iput v11, v0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    goto/16 :goto_0

    .line 171
    :cond_11
    iget v2, v0, Landroidx/media3/extractor/ts/DtsReader;->frameType:I

    const/4 v15, 0x1

    if-ne v2, v15, :cond_12

    .line 172
    iput-boolean v11, v0, Landroidx/media3/extractor/ts/DtsReader;->skipExtssUntilCore:Z

    :cond_12
    const/4 v12, 0x4

    if-eq v2, v4, :cond_15

    if-ne v2, v12, :cond_13

    goto :goto_7

    :cond_13
    if-ne v2, v15, :cond_14

    .line 178
    iput v15, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 180
    :cond_14
    iput v8, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    .line 176
    :cond_15
    :goto_7
    iput v12, v0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    goto/16 :goto_0

    :cond_16
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public createTracks(Landroidx/media3/extractor/ExtractorOutput;Landroidx/media3/extractor/ts/TsPayloadReader$TrackIdGenerator;)V
    .locals 1

    .line 143
    invoke-virtual {p2}, Landroidx/media3/extractor/ts/TsPayloadReader$TrackIdGenerator;->generateNewId()V

    .line 144
    invoke-virtual {p2}, Landroidx/media3/extractor/ts/TsPayloadReader$TrackIdGenerator;->getFormatId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->formatId:Ljava/lang/String;

    .line 145
    invoke-virtual {p2}, Landroidx/media3/extractor/ts/TsPayloadReader$TrackIdGenerator;->getTrackId()I

    move-result p2

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroidx/media3/extractor/ExtractorOutput;->track(II)Landroidx/media3/extractor/TrackOutput;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    return-void
.end method

.method public endOfInputReached()V
    .locals 10

    .line 321
    iget v0, p0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_2

    .line 322
    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    iget-boolean v0, p0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 324
    iget-object v0, p0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    iget-object v2, p0, Landroidx/media3/extractor/ts/DtsReader;->format:Landroidx/media3/common/Format;

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/Format;

    invoke-interface {v0, v2}, Landroidx/media3/extractor/TrackOutput;->format(Landroidx/media3/common/Format;)V

    .line 325
    iput-boolean v1, p0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    .line 327
    :cond_0
    iget-wide v4, p0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v4, v2

    if-eqz v0, :cond_1

    .line 328
    iget-object v3, p0, Landroidx/media3/extractor/ts/DtsReader;->output:Landroidx/media3/extractor/TrackOutput;

    iget v7, p0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x1

    invoke-interface/range {v3 .. v9}, Landroidx/media3/extractor/TrackOutput;->sampleMetadata(JIIILandroidx/media3/extractor/TrackOutput$CryptoData;)V

    .line 329
    iget-wide v2, p0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    iget-wide v4, p0, Landroidx/media3/extractor/ts/DtsReader;->sampleDurationUs:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 331
    :cond_1
    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    .line 332
    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    .line 333
    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    .line 334
    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    .line 335
    iput v1, p0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    :cond_2
    return-void
.end method

.method public packetStarted(JI)V
    .locals 2

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p3, p1, v0

    if-eqz p3, :cond_1

    .line 151
    iget p3, p0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    if-eqz p3, :cond_0

    .line 152
    iput-wide p1, p0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    return-void

    .line 154
    :cond_0
    iput-wide p1, p0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 155
    iput-wide v0, p0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    :cond_1
    return-void
.end method

.method public seek()V
    .locals 3

    const/4 v0, 0x0

    .line 129
    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->state:I

    .line 130
    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->bytesRead:I

    .line 131
    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->syncBytes:I

    .line 132
    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->extSyncBytes:I

    .line 133
    iput v0, p0, Landroidx/media3/extractor/ts/DtsReader;->coreSampleSize:I

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 134
    iput-wide v1, p0, Landroidx/media3/extractor/ts/DtsReader;->timeUs:J

    .line 135
    iput-wide v1, p0, Landroidx/media3/extractor/ts/DtsReader;->pendingTimeUs:J

    .line 136
    iget-object v1, p0, Landroidx/media3/extractor/ts/DtsReader;->uhdAudioChunkId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 137
    iput-boolean v0, p0, Landroidx/media3/extractor/ts/DtsReader;->coreFormatPendingEmit:Z

    .line 138
    iget-boolean v0, p0, Landroidx/media3/extractor/ts/DtsReader;->hasCore:Z

    iput-boolean v0, p0, Landroidx/media3/extractor/ts/DtsReader;->skipExtssUntilCore:Z

    return-void
.end method
