.class public final Lcom/gunes/tv/MediaMuxerHelper;
.super Ljava/lang/Object;
.source "MediaMuxerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaMuxerHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaMuxerHelper.kt\ncom/gunes/tv/MediaMuxerHelper\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,180:1\n51#1,15:181\n66#1,8:197\n164#1,3:205\n75#1,88:208\n51#1,15:296\n66#1,8:312\n164#1,3:320\n75#1,88:323\n1#2:196\n1#2:311\n1#2:411\n*S KotlinDebug\n*F\n+ 1 MediaMuxerHelper.kt\ncom/gunes/tv/MediaMuxerHelper\n*L\n30#1:181,15\n30#1:197,8\n30#1:205,3\n30#1:208,88\n40#1:296,15\n40#1:312,8\n40#1:320,3\n40#1:323,88\n30#1:196\n40#1:311\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u000cJ\u001e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\tJ\'\u0010\u000e\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010H\u0082\u0008J\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/gunes/tv/MediaMuxerHelper;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "muxVideoAndAudio",
        "",
        "videoFile",
        "Ljava/io/File;",
        "audioFile",
        "outputFd",
        "Ljava/io/FileDescriptor;",
        "outputFile",
        "muxInternal",
        "muxerFactory",
        "Lkotlin/Function0;",
        "Landroid/media/MediaMuxer;",
        "findTrackIndex",
        "",
        "extractor",
        "Landroid/media/MediaExtractor;",
        "isVideo",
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

.field public static final INSTANCE:Lcom/gunes/tv/MediaMuxerHelper;

.field private static final TAG:Ljava/lang/String; = "MediaMuxerHelper"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/MediaMuxerHelper;

    invoke-direct {v0}, Lcom/gunes/tv/MediaMuxerHelper;-><init>()V

    sput-object v0, Lcom/gunes/tv/MediaMuxerHelper;->INSTANCE:Lcom/gunes/tv/MediaMuxerHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final findTrackIndex(Landroid/media/MediaExtractor;Z)I
    .locals 7

    .line 171
    invoke-virtual {p1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 172
    invoke-virtual {p1, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v3

    const-string v4, "getTrackFormat(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    const-string v4, "mime"

    invoke-virtual {v3, v4}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_2

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x2

    if-eqz p2, :cond_1

    .line 174
    const-string/jumbo v6, "video/"

    invoke-static {v3, v6, v1, v5, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    if-nez p2, :cond_2

    .line 175
    const-string v6, "audio/"

    invoke-static {v3, v6, v1, v5, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :goto_1
    return v2

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, -0x1

    return p1
.end method

.method private final muxInternal(Ljava/io/File;Ljava/io/File;Lkotlin/jvm/functions/Function0;)Z
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroid/media/MediaMuxer;",
            ">;)Z"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "getTrackFormat(...)"

    const-string v2, "Muxing ba\u015flat\u0131l\u0131yor: Video Format = "

    .line 51
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v3

    const-string v4, "MediaMuxerHelper"

    const/4 v5, 0x0

    if-eqz v3, :cond_13

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-nez v3, :cond_0

    goto/16 :goto_e

    .line 55
    :cond_0
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v3, v6, v8

    if-nez v3, :cond_1

    goto/16 :goto_d

    :cond_1
    const/4 v3, 0x0

    .line 65
    :try_start_0
    new-instance v6, Landroid/media/MediaExtractor;

    invoke-direct {v6}, Landroid/media/MediaExtractor;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_c
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 66
    :try_start_1
    new-instance v7, Landroid/media/MediaExtractor;

    invoke-direct {v7}, Landroid/media/MediaExtractor;-><init>()V

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_b
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v10, 0x1

    .line 68
    :try_start_2
    invoke-direct {v1, v6, v10}, Lcom/gunes/tv/MediaMuxerHelper;->findTrackIndex(Landroid/media/MediaExtractor;Z)I

    move-result v11

    .line 69
    invoke-direct {v1, v7, v5}, Lcom/gunes/tv/MediaMuxerHelper;->findTrackIndex(Landroid/media/MediaExtractor;Z)I

    move-result v12

    if-gez v11, :cond_2

    .line 72
    const-string v0, "Video track bulunamad\u0131!"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_a
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 165
    :try_start_3
    invoke-virtual {v6}, Landroid/media/MediaExtractor;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 166
    :catch_0
    :try_start_4
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    return v5

    :cond_2
    if-gez v12, :cond_3

    .line 76
    :try_start_5
    const-string v0, "Ses track bulunamad\u0131!"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_a
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 165
    :try_start_6
    invoke-virtual {v6}, Landroid/media/MediaExtractor;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .line 166
    :catch_2
    :try_start_7
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    :catch_3
    return v5

    .line 80
    :cond_3
    :try_start_8
    invoke-virtual {v6, v11}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 81
    invoke-virtual {v6, v11}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v11

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {v7, v12}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 84
    invoke-virtual {v7, v12}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v12

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " | Audio Format = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-interface/range {p3 .. p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/media/MediaMuxer;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_a
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 89
    :try_start_9
    invoke-virtual {v2, v11}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    .line 90
    invoke-virtual {v2, v12}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v3

    .line 92
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->start()V

    const/high16 v11, 0x100000

    .line 95
    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 96
    new-instance v12, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v12}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 102
    invoke-virtual {v6}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v13

    invoke-static {v13, v14, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v13

    move/from16 p1, v10

    move-object/from16 p2, v11

    .line 103
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v10

    invoke-static {v10, v11, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v10

    .line 104
    invoke-static {v13, v14, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move/from16 v19, p1

    move/from16 v20, v19

    move-wide v13, v8

    move-wide v15, v13

    move-wide/from16 v17, v15

    :goto_0
    if-nez v19, :cond_6

    if-eqz v20, :cond_4

    goto :goto_1

    .line 153
    :cond_4
    :try_start_a
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->stop()V

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\ud83c\udf89 Muxing ba\u015far\u0131yla tamamland\u0131! Video kareleri: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", Ses kareleri: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_7
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-eqz v2, :cond_5

    .line 164
    :try_start_b
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_4

    .line 165
    :catch_4
    :cond_5
    :try_start_c
    invoke-virtual {v6}, Landroid/media/MediaExtractor;->release()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_5

    .line 166
    :catch_5
    :try_start_d
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->release()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_6

    :catch_6
    return p1

    :catchall_0
    move-exception v0

    move-object v3, v2

    goto/16 :goto_9

    :catch_7
    move-exception v0

    move-object v3, v2

    goto/16 :goto_a

    :cond_6
    :goto_1
    const-wide/16 v21, 0x1

    if-nez v19, :cond_7

    move-wide/from16 v23, v8

    move v8, v5

    :goto_2
    move-object/from16 v1, p2

    move-object/from16 v25, v6

    move-wide/from16 v5, v17

    goto :goto_4

    :cond_7
    if-nez v20, :cond_8

    goto :goto_3

    .line 116
    :cond_8
    :try_start_e
    invoke-virtual {v6}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v23

    invoke-virtual {v7}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v25

    cmp-long v23, v23, v25

    if-gtz v23, :cond_a

    .line 121
    :goto_3
    iput v5, v12, Landroid/media/MediaCodec$BufferInfo;->offset:I

    move-object/from16 v1, p2

    move-wide/from16 v23, v8

    .line 122
    invoke-virtual {v6, v1, v5}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v8

    iput v8, v12, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 123
    iget v8, v12, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v8, :cond_9

    .line 124
    invoke-virtual {v6}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v8
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_9
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    sub-long/2addr v8, v10

    move-object/from16 v25, v6

    move-wide/from16 v5, v17

    .line 125
    :try_start_f
    invoke-static {v8, v9, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    .line 127
    iput-wide v5, v12, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 128
    invoke-virtual/range {v25 .. v25}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v8

    iput v8, v12, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 129
    invoke-virtual {v2, v0, v1, v12}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    add-long v8, v23, v21

    .line 131
    invoke-virtual/range {v25 .. v25}, Landroid/media/MediaExtractor;->advance()Z

    move-object/from16 p2, v1

    move-wide/from16 v17, v5

    goto :goto_5

    :cond_9
    move-object/from16 v25, v6

    move-wide/from16 v5, v17

    move-object/from16 p2, v1

    move-wide/from16 v8, v23

    move-object/from16 v6, v25

    const/4 v5, 0x0

    const/16 v19, 0x0

    goto :goto_6

    :cond_a
    move-wide/from16 v23, v8

    const/4 v8, 0x0

    goto :goto_2

    .line 136
    :goto_4
    iput v8, v12, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 137
    invoke-virtual {v7, v1, v8}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v9

    iput v9, v12, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 138
    iget v8, v12, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v8, :cond_b

    .line 139
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v8

    sub-long/2addr v8, v10

    move-wide/from16 v17, v5

    move-wide v5, v15

    .line 140
    invoke-static {v8, v9, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    .line 142
    iput-wide v5, v12, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 143
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v8

    iput v8, v12, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 144
    invoke-virtual {v2, v3, v1, v12}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    add-long v13, v13, v21

    .line 146
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->advance()Z
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_8
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    move-object/from16 p2, v1

    move-wide v15, v5

    move-wide/from16 v8, v23

    :goto_5
    move-object/from16 v6, v25

    const/4 v5, 0x0

    goto :goto_6

    :cond_b
    move-wide/from16 v17, v5

    move-wide v5, v15

    move-object/from16 p2, v1

    move-wide/from16 v8, v23

    move-object/from16 v6, v25

    const/4 v5, 0x0

    const/16 v20, 0x0

    :goto_6
    move-object/from16 v1, p0

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    goto :goto_7

    :catch_8
    move-exception v0

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object/from16 v25, v6

    :goto_7
    move-object v3, v2

    goto :goto_c

    :catch_9
    move-exception v0

    move-object/from16 v25, v6

    :goto_8
    move-object v3, v2

    goto :goto_b

    :catchall_3
    move-exception v0

    :goto_9
    move-object/from16 v25, v6

    goto :goto_c

    :catch_a
    move-exception v0

    :goto_a
    move-object/from16 v25, v6

    goto :goto_b

    :catchall_4
    move-exception v0

    move-object/from16 v25, v6

    move-object v7, v3

    goto :goto_c

    :catch_b
    move-exception v0

    move-object/from16 v25, v6

    move-object v7, v3

    goto :goto_b

    :catchall_5
    move-exception v0

    move-object v7, v3

    move-object/from16 v25, v7

    goto :goto_c

    :catch_c
    move-exception v0

    move-object v7, v3

    move-object/from16 v25, v7

    .line 161
    :goto_b
    :try_start_10
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MediaMuxer i\u015flemi s\u0131ras\u0131nda hata: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    if-eqz v3, :cond_c

    .line 164
    :try_start_11
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_d

    :catch_d
    :cond_c
    if-eqz v25, :cond_d

    .line 165
    :try_start_12
    invoke-virtual/range {v25 .. v25}, Landroid/media/MediaExtractor;->release()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_e

    :catch_e
    :cond_d
    if-eqz v7, :cond_e

    .line 166
    :try_start_13
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->release()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_f

    :catch_f
    :cond_e
    const/16 v26, 0x0

    return v26

    :catchall_6
    move-exception v0

    :goto_c
    if-eqz v3, :cond_f

    .line 164
    :try_start_14
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_10

    :catch_10
    :cond_f
    if-eqz v25, :cond_10

    .line 165
    :try_start_15
    invoke-virtual/range {v25 .. v25}, Landroid/media/MediaExtractor;->release()V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_11

    :catch_11
    :cond_10
    if-eqz v7, :cond_11

    .line 166
    :try_start_16
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->release()V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_12

    :catch_12
    :cond_11
    throw v0

    .line 56
    :cond_12
    :goto_d
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ses dosyas\u0131 ge\u00e7ersiz veya bo\u015f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v26, 0x0

    return v26

    :cond_13
    :goto_e
    move/from16 v26, v5

    .line 52
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Video dosyas\u0131 ge\u00e7ersiz veya bo\u015f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v26
.end method


# virtual methods
.method public final muxVideoAndAudio(Ljava/io/File;Ljava/io/File;Ljava/io/File;)Z
    .locals 27

    move-object/from16 v1, p0

    const-string v0, "getTrackFormat(...)"

    const-string v2, "Muxing ba\u015flat\u0131l\u0131yor: Video Format = "

    const-string/jumbo v3, "videoFile"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "audioFile"

    move-object/from16 v5, p2

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "outputFile"

    move-object/from16 v6, p3

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 296
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    const-string v7, "MediaMuxerHelper"

    const/4 v8, 0x0

    if-eqz v3, :cond_13

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v3, v9, v11

    if-nez v3, :cond_0

    goto/16 :goto_10

    .line 300
    :cond_0
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v3, v9, v11

    if-nez v3, :cond_1

    goto/16 :goto_f

    :cond_1
    const/4 v3, 0x0

    .line 310
    :try_start_0
    new-instance v9, Landroid/media/MediaExtractor;

    invoke-direct {v9}, Landroid/media/MediaExtractor;-><init>()V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 312
    :try_start_1
    new-instance v4, Landroid/media/MediaExtractor;

    invoke-direct {v4}, Landroid/media/MediaExtractor;-><init>()V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_8
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v5, 0x1

    .line 314
    :try_start_2
    invoke-direct {v1, v9, v5}, Lcom/gunes/tv/MediaMuxerHelper;->findTrackIndex(Landroid/media/MediaExtractor;Z)I

    move-result v10

    .line 315
    invoke-direct {v1, v4, v8}, Lcom/gunes/tv/MediaMuxerHelper;->findTrackIndex(Landroid/media/MediaExtractor;Z)I

    move-result v13

    if-gez v10, :cond_2

    .line 318
    const-string v0, "Video track bulunamad\u0131!"

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 321
    :goto_0
    :try_start_3
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 322
    :catch_0
    :try_start_4
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_d

    goto/16 :goto_d

    :cond_2
    if-gez v13, :cond_3

    .line 324
    :try_start_5
    const-string v0, "Ses track bulunamad\u0131!"

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 328
    :cond_3
    invoke-virtual {v9, v10}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 329
    invoke-virtual {v9, v10}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v10

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 331
    invoke-virtual {v4, v13}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 332
    invoke-virtual {v4, v13}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v13

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " | Audio Format = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 42
    :cond_4
    new-instance v2, Landroid/media/MediaMuxer;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v8}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_7
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 337
    :try_start_6
    invoke-virtual {v2, v10}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    .line 338
    invoke-virtual {v2, v13}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v3

    .line 340
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->start()V

    const/high16 v6, 0x100000

    .line 343
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 344
    new-instance v10, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v10}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 350
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v13

    invoke-static {v13, v14, v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v13

    move-object/from16 p2, v6

    .line 351
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v5

    invoke-static {v5, v6, v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    .line 352
    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-wide v13, v11

    move-wide v15, v13

    move-wide/from16 v17, v15

    const/16 v19, 0x1

    const/16 v20, 0x1

    :goto_1
    if-nez v19, :cond_6

    if-eqz v20, :cond_5

    goto :goto_2

    .line 401
    :cond_5
    :try_start_7
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->stop()V

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\ud83c\udf89 Muxing ba\u015far\u0131yla tamamland\u0131! Video kareleri: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", Ses kareleri: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 402
    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 320
    :try_start_8
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 321
    :catch_1
    :try_start_9
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    .line 322
    :catch_2
    :try_start_a
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    :catch_3
    const/4 v8, 0x1

    goto/16 :goto_d

    :catchall_0
    move-exception v0

    move-object v3, v2

    goto/16 :goto_a

    :catch_4
    move-exception v0

    move-object v3, v2

    goto/16 :goto_b

    :cond_6
    :goto_2
    const-wide/16 v21, 0x1

    if-nez v19, :cond_7

    move-object/from16 v1, p2

    move-wide/from16 p2, v5

    move v5, v8

    :goto_3
    move-object/from16 v23, v9

    move-wide/from16 v8, v17

    goto :goto_5

    :cond_7
    if-nez v20, :cond_8

    goto :goto_4

    .line 364
    :cond_8
    :try_start_b
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v23

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v25

    cmp-long v23, v23, v25

    if-gtz v23, :cond_a

    .line 369
    :goto_4
    iput v8, v10, Landroid/media/MediaCodec$BufferInfo;->offset:I

    move-object/from16 v1, p2

    move-wide/from16 p2, v5

    .line 370
    invoke-virtual {v9, v1, v8}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v5

    iput v5, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 371
    iget v5, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v5, :cond_9

    .line 372
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v5
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    sub-long v5, v5, p2

    move-object/from16 v23, v9

    move-wide/from16 v8, v17

    .line 373
    :try_start_c
    invoke-static {v5, v6, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    .line 375
    iput-wide v5, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 376
    invoke-virtual/range {v23 .. v23}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v8

    iput v8, v10, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 377
    invoke-virtual {v2, v0, v1, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    add-long v11, v11, v21

    .line 379
    invoke-virtual/range {v23 .. v23}, Landroid/media/MediaExtractor;->advance()Z

    move-wide/from16 v17, v5

    goto :goto_6

    :cond_9
    move-object/from16 v23, v9

    move-wide/from16 v8, v17

    move-wide/from16 v5, p2

    move-object/from16 p2, v1

    move-object/from16 v9, v23

    const/4 v8, 0x0

    const/16 v19, 0x0

    goto :goto_7

    :cond_a
    move-object/from16 v1, p2

    move-wide/from16 p2, v5

    const/4 v5, 0x0

    goto :goto_3

    .line 384
    :goto_5
    iput v5, v10, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 385
    invoke-virtual {v4, v1, v5}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v6

    iput v6, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 386
    iget v5, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v5, :cond_b

    .line 387
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v5

    sub-long v5, v5, p2

    move-wide/from16 v17, v8

    move-wide v8, v15

    .line 388
    invoke-static {v5, v6, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    .line 390
    iput-wide v5, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 391
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v8

    iput v8, v10, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 392
    invoke-virtual {v2, v3, v1, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    add-long v13, v13, v21

    .line 394
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->advance()Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_5
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    move-wide v15, v5

    :goto_6
    move-object/from16 v9, v23

    const/4 v8, 0x0

    move-wide/from16 v5, p2

    move-object/from16 p2, v1

    goto :goto_7

    :cond_b
    move-wide/from16 v17, v8

    move-wide v8, v15

    move-wide/from16 v5, p2

    move-object/from16 p2, v1

    move-object/from16 v9, v23

    const/4 v8, 0x0

    const/16 v20, 0x0

    :goto_7
    move-object/from16 v1, p0

    goto/16 :goto_1

    :catchall_1
    move-exception v0

    goto :goto_8

    :catch_5
    move-exception v0

    goto :goto_9

    :catchall_2
    move-exception v0

    move-object/from16 v23, v9

    :goto_8
    move-object v3, v2

    goto :goto_e

    :catch_6
    move-exception v0

    move-object/from16 v23, v9

    :goto_9
    move-object v3, v2

    goto :goto_c

    :catchall_3
    move-exception v0

    :goto_a
    move-object/from16 v23, v9

    goto :goto_e

    :catch_7
    move-exception v0

    :goto_b
    move-object/from16 v23, v9

    goto :goto_c

    :catchall_4
    move-exception v0

    move-object/from16 v23, v9

    move-object v4, v3

    goto :goto_e

    :catch_8
    move-exception v0

    move-object/from16 v23, v9

    move-object v4, v3

    goto :goto_c

    :catchall_5
    move-exception v0

    move-object v4, v3

    move-object/from16 v23, v4

    goto :goto_e

    :catch_9
    move-exception v0

    move-object v4, v3

    move-object/from16 v23, v4

    .line 409
    :goto_c
    :try_start_d
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MediaMuxer i\u015flemi s\u0131ras\u0131nda hata: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    if-eqz v3, :cond_c

    .line 320
    :try_start_e
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_a

    :catch_a
    :cond_c
    if-eqz v23, :cond_d

    .line 321
    :try_start_f
    invoke-virtual/range {v23 .. v23}, Landroid/media/MediaExtractor;->release()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_b

    :catch_b
    :cond_d
    if-eqz v4, :cond_e

    .line 322
    :try_start_10
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_c

    :catch_c
    :cond_e
    const/4 v8, 0x0

    :catch_d
    :goto_d
    return v8

    :catchall_6
    move-exception v0

    :goto_e
    if-eqz v3, :cond_f

    .line 320
    :try_start_11
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_e

    :catch_e
    :cond_f
    if-eqz v23, :cond_10

    .line 321
    :try_start_12
    invoke-virtual/range {v23 .. v23}, Landroid/media/MediaExtractor;->release()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_f

    :catch_f
    :cond_10
    if-eqz v4, :cond_11

    .line 322
    :try_start_13
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_10

    :catch_10
    :cond_11
    throw v0

    .line 301
    :cond_12
    :goto_f
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ses dosyas\u0131 ge\u00e7ersiz veya bo\u015f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v24, 0x0

    return v24

    :cond_13
    :goto_10
    move/from16 v24, v8

    .line 297
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Video dosyas\u0131 ge\u00e7ersiz veya bo\u015f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v24
.end method

.method public final muxVideoAndAudio(Ljava/io/File;Ljava/io/File;Ljava/io/FileDescriptor;)Z
    .locals 29

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    const-string v2, "getTrackFormat(...)"

    const-string v3, "Muxing ba\u015flat\u0131l\u0131yor: Video Format = "

    const-string/jumbo v4, "videoFile"

    move-object/from16 v5, p1

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "audioFile"

    move-object/from16 v6, p2

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "outputFd"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 181
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    const-string v7, "MediaMuxerHelper"

    const/4 v8, 0x0

    if-eqz v4, :cond_12

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v4, v9, v11

    if-nez v4, :cond_0

    goto/16 :goto_b

    .line 185
    :cond_0
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v4, v9, v11

    if-nez v4, :cond_1

    goto/16 :goto_a

    :cond_1
    const/4 v4, 0x0

    .line 195
    :try_start_0
    new-instance v9, Landroid/media/MediaExtractor;

    invoke-direct {v9}, Landroid/media/MediaExtractor;-><init>()V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 197
    :try_start_1
    new-instance v5, Landroid/media/MediaExtractor;

    invoke-direct {v5}, Landroid/media/MediaExtractor;-><init>()V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v6, 0x1

    .line 199
    :try_start_2
    invoke-direct {v1, v9, v6}, Lcom/gunes/tv/MediaMuxerHelper;->findTrackIndex(Landroid/media/MediaExtractor;Z)I

    move-result v10

    .line 200
    invoke-direct {v1, v5, v8}, Lcom/gunes/tv/MediaMuxerHelper;->findTrackIndex(Landroid/media/MediaExtractor;Z)I

    move-result v13

    if-gez v10, :cond_2

    .line 203
    const-string v0, "Video track bulunamad\u0131!"

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 206
    :goto_0
    :try_start_3
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 207
    :catch_0
    :try_start_4
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_b

    goto/16 :goto_8

    :cond_2
    if-gez v13, :cond_3

    .line 209
    :try_start_5
    const-string v0, "Ses track bulunamad\u0131!"

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 213
    :cond_3
    invoke-virtual {v9, v10}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 214
    invoke-virtual {v9, v10}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v10

    invoke-static {v10, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    invoke-virtual {v5, v13}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 217
    invoke-virtual {v5, v13}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v13

    invoke-static {v13, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " | Audio Format = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m$1()V

    invoke-static {v0, v8}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Ljava/io/FileDescriptor;I)Landroid/media/MediaMuxer;

    move-result-object v4

    .line 222
    invoke-virtual {v4, v10}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    .line 223
    invoke-virtual {v4, v13}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v2

    .line 225
    invoke-virtual {v4}, Landroid/media/MediaMuxer;->start()V

    const/high16 v3, 0x100000

    .line 228
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 229
    new-instance v10, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v10}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 235
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v13

    invoke-static {v13, v14, v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v13
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v15, v9

    .line 236
    :try_start_6
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v8

    invoke-static {v8, v9, v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v8

    .line 237
    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    move/from16 v21, v6

    move/from16 v22, v21

    move-wide v13, v11

    move-wide/from16 v17, v13

    move-wide/from16 v19, v17

    :goto_1
    if-nez v21, :cond_5

    if-eqz v22, :cond_4

    goto :goto_2

    .line 286
    :cond_4
    invoke-virtual {v4}, Landroid/media/MediaMuxer;->stop()V

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\ud83c\udf89 Muxing ba\u015far\u0131yla tamamland\u0131! Video kareleri: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", Ses kareleri: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 205
    :try_start_7
    invoke-virtual {v4}, Landroid/media/MediaMuxer;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 206
    :catch_1
    :try_start_8
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 207
    :catch_2
    :try_start_9
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    :catch_3
    move v8, v6

    goto/16 :goto_8

    :cond_5
    :goto_2
    const-wide/16 v23, 0x1

    if-nez v21, :cond_7

    :cond_6
    move-wide/from16 p2, v8

    move-wide/from16 v25, v11

    move-wide/from16 v11, v19

    const/4 v6, 0x0

    goto :goto_5

    :cond_7
    if-nez v22, :cond_8

    :goto_3
    const/4 v6, 0x0

    goto :goto_4

    .line 249
    :cond_8
    :try_start_a
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v25

    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v27

    cmp-long v25, v25, v27

    if-gtz v25, :cond_6

    goto :goto_3

    .line 254
    :goto_4
    iput v6, v10, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 255
    invoke-virtual {v15, v3, v6}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v1

    iput v1, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 256
    iget v1, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v1, :cond_9

    .line 257
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v25

    move-wide/from16 p2, v8

    sub-long v8, v25, p2

    move-wide/from16 v25, v11

    move-wide/from16 v11, v19

    .line 258
    invoke-static {v8, v9, v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v8

    .line 260
    iput-wide v8, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 261
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v1

    iput v1, v10, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 262
    invoke-virtual {v4, v0, v3, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    add-long v11, v25, v23

    .line 264
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->advance()Z

    move-object/from16 v1, p0

    move-wide/from16 v19, v8

    const/4 v6, 0x1

    move-wide/from16 v8, p2

    goto/16 :goto_1

    :cond_9
    move-wide/from16 v25, v11

    move-wide/from16 v11, v19

    move-object/from16 v1, p0

    move-wide/from16 v11, v25

    const/4 v6, 0x1

    const/16 v21, 0x0

    goto/16 :goto_1

    .line 269
    :goto_5
    iput v6, v10, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 270
    invoke-virtual {v5, v3, v6}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v1

    iput v1, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 271
    iget v1, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v1, :cond_a

    .line 272
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v8

    sub-long v8, v8, p2

    move v6, v0

    move-wide/from16 v0, v17

    .line 273
    invoke-static {v8, v9, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    .line 275
    iput-wide v0, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 276
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v8

    iput v8, v10, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 277
    invoke-virtual {v4, v2, v3, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    add-long v13, v13, v23

    .line 279
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->advance()Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move-wide/from16 v8, p2

    move-wide/from16 v17, v0

    move v0, v6

    move-wide/from16 v19, v11

    move-wide/from16 v11, v25

    const/4 v6, 0x1

    goto :goto_6

    :cond_a
    move v6, v0

    move-wide/from16 v0, v17

    move-wide/from16 v8, p2

    move v0, v6

    move-wide/from16 v19, v11

    move-wide/from16 v11, v25

    const/4 v6, 0x1

    const/16 v22, 0x0

    :goto_6
    move-object/from16 v1, p0

    goto/16 :goto_1

    :catch_4
    move-exception v0

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v15, v9

    goto :goto_9

    :catch_5
    move-exception v0

    move-object v15, v9

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v15, v9

    move-object v5, v4

    goto :goto_9

    :catch_6
    move-exception v0

    move-object v15, v9

    move-object v5, v4

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v5, v4

    move-object v15, v5

    goto :goto_9

    :catch_7
    move-exception v0

    move-object v5, v4

    move-object v15, v5

    .line 294
    :goto_7
    :try_start_b
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MediaMuxer i\u015flemi s\u0131ras\u0131nda hata: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    if-eqz v4, :cond_b

    .line 205
    :try_start_c
    invoke-virtual {v4}, Landroid/media/MediaMuxer;->release()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_8

    :catch_8
    :cond_b
    if-eqz v15, :cond_c

    .line 206
    :try_start_d
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_9

    :catch_9
    :cond_c
    if-eqz v5, :cond_d

    .line 207
    :try_start_e
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_a

    :catch_a
    :cond_d
    const/4 v8, 0x0

    :catch_b
    :goto_8
    return v8

    :catchall_3
    move-exception v0

    :goto_9
    if-eqz v4, :cond_e

    .line 205
    :try_start_f
    invoke-virtual {v4}, Landroid/media/MediaMuxer;->release()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_c

    :catch_c
    :cond_e
    if-eqz v15, :cond_f

    .line 206
    :try_start_10
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_d

    :catch_d
    :cond_f
    if-eqz v5, :cond_10

    .line 207
    :try_start_11
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_e

    :catch_e
    :cond_10
    throw v0

    .line 186
    :cond_11
    :goto_a
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ses dosyas\u0131 ge\u00e7ersiz veya bo\u015f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v16, 0x0

    return v16

    :cond_12
    :goto_b
    move/from16 v16, v8

    .line 182
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Video dosyas\u0131 ge\u00e7ersiz veya bo\u015f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v16
.end method
