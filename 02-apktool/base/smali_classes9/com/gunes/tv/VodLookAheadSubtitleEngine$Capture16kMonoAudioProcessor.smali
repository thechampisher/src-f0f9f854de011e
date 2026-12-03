.class final Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;
.super Landroidx/media3/common/audio/BaseAudioProcessor;
.source "VodLookAheadSubtitleEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Capture16kMonoAudioProcessor"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0014\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0002\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u0016\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\u000eJ\u0010\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001bH\u0014J\u0010\u0010\u001d\u001a\u00020\t2\u0006\u0010\u001e\u001a\u00020\u001fH\u0016J\u0010\u0010 \u001a\u00020\t2\u0006\u0010!\u001a\u00020\u0010H\u0002J\u0008\u0010\"\u001a\u00020\tH\u0014J\u0008\u0010#\u001a\u00020\tH\u0014J\u0008\u0010$\u001a\u00020\tH\u0014R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006%"
    }
    d2 = {
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;",
        "Landroidx/media3/common/audio/BaseAudioProcessor;",
        "initialAnchorMs",
        "",
        "firstChunkDurationMs",
        "steadyChunkDurationMs",
        "onChunkCaptured",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
        "",
        "<init>",
        "(JJJLkotlin/jvm/functions/Function1;)V",
        "anchorTimestampMs",
        "isFirstChunk",
        "",
        "inSampleRate",
        "",
        "inChannels",
        "inEncoding",
        "stagingMonoFloat",
        "",
        "stagingCount",
        "currentChunkStartMs",
        "resetAnchor",
        "newAnchorMs",
        "resetFastFirstChunk",
        "onConfigure",
        "Landroidx/media3/common/audio/AudioProcessor$AudioFormat;",
        "inputAudioFormat",
        "queueInput",
        "inputBuffer",
        "Ljava/nio/ByteBuffer;",
        "emitCurrentStagingChunk",
        "sr",
        "onQueueEndOfStream",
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
.field private volatile anchorTimestampMs:J

.field private currentChunkStartMs:J

.field private final firstChunkDurationMs:J

.field private inChannels:I

.field private inEncoding:I

.field private inSampleRate:I

.field private volatile isFirstChunk:Z

.field private final onChunkCaptured:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private stagingCount:I

.field private stagingMonoFloat:[F

.field private final steadyChunkDurationMs:J


# direct methods
.method public constructor <init>(JJJLkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJJ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "onChunkCaptured"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1024
    invoke-direct {p0}, Landroidx/media3/common/audio/BaseAudioProcessor;-><init>()V

    .line 1026
    iput-wide p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->firstChunkDurationMs:J

    .line 1027
    iput-wide p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->steadyChunkDurationMs:J

    .line 1028
    iput-object p7, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->onChunkCaptured:Lkotlin/jvm/functions/Function1;

    .line 1032
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->anchorTimestampMs:J

    const/4 p3, 0x1

    .line 1035
    iput-boolean p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->isFirstChunk:Z

    const p3, 0x1a5e00

    .line 1041
    new-array p3, p3, [F

    iput-object p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingMonoFloat:[F

    .line 1043
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->currentChunkStartMs:J

    return-void
.end method

.method private final emitCurrentStagingChunk(I)V
    .locals 9

    .line 1134
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    if-lez v0, :cond_2

    if-gtz p1, :cond_0

    goto :goto_0

    .line 1135
    :cond_0
    sget-object v0, Lcom/gunes/tv/Pcm16kWavUtils;->INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingMonoFloat:[F

    iget v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/gunes/tv/Pcm16kWavUtils;->resampleMonoFloatTo16kShort([FII)[S

    move-result-object v8

    .line 1136
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    int-to-long v2, p1

    div-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v6

    .line 1137
    iget-wide v4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->currentChunkStartMs:J

    add-long v0, v4, v6

    .line 1138
    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->currentChunkStartMs:J

    .line 1139
    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->anchorTimestampMs:J

    const/4 p1, 0x0

    .line 1140
    iput p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    .line 1141
    iput-boolean p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->isFirstChunk:Z

    .line 1142
    array-length v0, v8

    if-nez v0, :cond_1

    const/4 p1, 0x1

    :cond_1
    if-nez p1, :cond_2

    .line 1143
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->onChunkCaptured:Lkotlin/jvm/functions/Function1;

    new-instance v3, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;-><init>(JJ[S)V

    invoke-interface {p1, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method protected onConfigure(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .locals 2

    const-string v0, "inputAudioFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1057
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 1059
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    const-string v0, "NOT_SET"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 1061
    :cond_0
    monitor-enter p0

    .line 1062
    :try_start_0
    iget v1, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iput v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inSampleRate:I

    .line 1063
    iget v1, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    iput v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inChannels:I

    .line 1064
    iput v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inEncoding:I

    .line 1065
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inSampleRate:I

    mul-int/lit8 v0, v0, 0x24

    const/16 v1, 0x7d00

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 1066
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingMonoFloat:[F

    array-length v1, v1

    if-ge v1, v0, :cond_1

    .line 1067
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingMonoFloat:[F

    :cond_1
    const/4 v0, 0x0

    .line 1069
    iput v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    .line 1070
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->anchorTimestampMs:J

    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->currentChunkStartMs:J

    .line 1071
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1061
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected onFlush()V
    .locals 2

    .line 1156
    monitor-enter p0

    const/4 v0, 0x0

    .line 1157
    :try_start_0
    iput v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    .line 1158
    iget-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->anchorTimestampMs:J

    iput-wide v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->currentChunkStartMs:J

    .line 1159
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1156
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected onQueueEndOfStream()V
    .locals 3

    .line 1148
    monitor-enter p0

    .line 1149
    :try_start_0
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    iget v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inSampleRate:I

    div-int/lit8 v2, v1, 0x2

    if-lt v0, v2, :cond_0

    if-lez v1, :cond_0

    .line 1150
    invoke-direct {p0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->emitCurrentStagingChunk(I)V

    .line 1152
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1148
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected onReset()V
    .locals 1

    .line 1163
    monitor-enter p0

    const/4 v0, 0x0

    .line 1164
    :try_start_0
    iput v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    .line 1165
    iput v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inSampleRate:I

    .line 1166
    iput v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inChannels:I

    .line 1167
    iput v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inEncoding:I

    .line 1168
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1163
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .locals 14

    const-string v0, "inputBuffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1076
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1079
    :cond_0
    invoke-virtual {p0, v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-string/jumbo v1, "replaceOutputBuffer(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1080
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 1081
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 1082
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 1084
    monitor-enter p0

    .line 1085
    :try_start_0
    iget p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inSampleRate:I

    .line 1086
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inChannels:I

    if-lez p1, :cond_e

    if-gtz v0, :cond_1

    goto/16 :goto_9

    .line 1088
    :cond_1
    iget v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->inEncoding:I

    const/4 v3, 0x4

    const/4 v4, 0x0

    if-ne v2, v3, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v4

    :goto_0
    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x2

    :goto_1
    mul-int/2addr v3, v0

    .line 1090
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    div-int/2addr v5, v3

    .line 1092
    iget-boolean v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->isFirstChunk:Z

    if-eqz v3, :cond_4

    iget-wide v6, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->firstChunkDurationMs:J

    goto :goto_2

    :cond_4
    iget-wide v6, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->steadyChunkDurationMs:J

    :goto_2
    int-to-long v8, p1

    mul-long/2addr v8, v6

    const-wide/16 v6, 0x3e8

    .line 1093
    div-long/2addr v8, v6

    long-to-int v3, v8

    invoke-static {v3, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    move v6, v4

    :goto_3
    if-ge v6, v5, :cond_d

    const v7, 0x3e6147ae    # 0.22f

    const v8, 0x3f266666    # 0.65f

    const/4 v9, 0x3

    const/4 v10, 0x6

    const/4 v11, 0x0

    if-eqz v2, :cond_7

    if-lt v0, v10, :cond_6

    .line 1100
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v10

    .line 1101
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v11

    .line 1102
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v12

    :goto_4
    if-ge v9, v0, :cond_5

    .line 1103
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_5
    mul-float/2addr v12, v8

    add-float/2addr v10, v11

    mul-float/2addr v10, v7

    add-float/2addr v12, v10

    goto :goto_8

    :cond_6
    move v7, v4

    :goto_5
    if-ge v7, v0, :cond_a

    .line 1106
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v8

    add-float/2addr v11, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_7
    const/high16 v12, 0x47000000    # 32768.0f

    if-lt v0, v10, :cond_9

    .line 1111
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v10

    int-to-float v10, v10

    div-float/2addr v10, v12

    .line 1112
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v12

    .line 1113
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    int-to-float v13, v13

    div-float/2addr v13, v12

    :goto_6
    if-ge v9, v0, :cond_8

    .line 1114
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :cond_8
    mul-float/2addr v13, v8

    add-float/2addr v10, v11

    mul-float/2addr v10, v7

    add-float v12, v13, v10

    goto :goto_8

    :cond_9
    move v7, v4

    :goto_7
    if-ge v7, v0, :cond_a

    .line 1117
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v12

    add-float/2addr v11, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_a
    int-to-float v7, v0

    div-float v12, v11, v7

    .line 1122
    :goto_8
    iget v7, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    iget-object v8, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingMonoFloat:[F

    array-length v9, v8

    if-ge v7, v9, :cond_b

    add-int/lit8 v9, v7, 0x1

    .line 1123
    iput v9, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    aput v12, v8, v7

    .line 1126
    :cond_b
    iget v7, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    if-lt v7, v3, :cond_c

    .line 1127
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->emitCurrentStagingChunk(I)V

    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 1130
    :cond_d
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1084
    monitor-exit p0

    return-void

    :cond_e
    :goto_9
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final resetAnchor(JZ)V
    .locals 0

    .line 1046
    monitor-enter p0

    .line 1047
    :try_start_0
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->anchorTimestampMs:J

    .line 1048
    iput-wide p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->currentChunkStartMs:J

    const/4 p1, 0x0

    .line 1049
    iput p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->stagingCount:I

    if-eqz p3, :cond_0

    const/4 p1, 0x1

    .line 1051
    iput-boolean p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;->isFirstChunk:Z

    .line 1053
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1046
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
