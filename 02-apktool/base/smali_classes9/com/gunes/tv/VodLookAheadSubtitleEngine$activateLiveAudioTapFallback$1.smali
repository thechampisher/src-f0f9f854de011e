.class public final Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;
.super Ljava/lang/Object;
.source "VodLookAheadSubtitleEngine.kt"

# interfaces
.implements Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;->activateLiveAudioTapFallback(Lkotlinx/coroutines/channels/Channel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1",
        "Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;",
        "onRawPcmFrame",
        "",
        "monoSample",
        "",
        "sampleRateHz",
        "",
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
.field final synthetic $activeRate:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $chunkAnchorMs:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic $outChannel:Lkotlinx/coroutines/channels/Channel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rawCount:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $rawFloatBuffer:[F

.field final synthetic $sampleCap:I

.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;[FILkotlinx/coroutines/channels/Channel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Lkotlin/jvm/internal/Ref$LongRef;",
            "[FI",
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$chunkAnchorMs:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawFloatBuffer:[F

    iput p6, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$sampleCap:I

    iput-object p7, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$outChannel:Lkotlinx/coroutines/channels/Channel;

    .line 754
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRawPcmFrame(FI)V
    .locals 9

    .line 756
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 757
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v1, 0x0

    if-eq p2, v0, :cond_1

    if-lez p2, :cond_1

    .line 758
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iput p2, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 759
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iput v1, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 761
    :cond_1
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-nez p2, :cond_2

    .line 762
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$chunkAnchorMs:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v2, p2, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getCachedMainPlayerPosMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p2, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 764
    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawFloatBuffer:[F

    array-length v2, v0

    if-ge p2, v2, :cond_3

    .line 765
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    add-int/lit8 v3, p2, 0x1

    iput v3, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    aput p1, v0, p2

    .line 767
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    mul-int/lit8 p1, p1, 0xa

    .line 768
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ge p2, p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawFloatBuffer:[F

    array-length p2, p2

    if-lt p1, p2, :cond_5

    .line 769
    :cond_4
    sget-object p1, Lcom/gunes/tv/Pcm16kWavUtils;->INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawFloatBuffer:[F

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iget v2, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p1, p2, v0, v2}, Lcom/gunes/tv/Pcm16kWavUtils;->resampleMonoFloatTo16kShort([FII)[S

    move-result-object v8

    .line 770
    array-length p1, v8

    int-to-long p1, p1

    const-wide/16 v2, 0x3e8

    mul-long/2addr p1, v2

    const/16 v0, 0x3e80

    int-to-long v4, v0

    div-long/2addr p1, v4

    invoke-static {p1, p2, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v6

    .line 771
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$chunkAnchorMs:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v4, p1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 772
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$chunkAnchorMs:Lkotlin/jvm/internal/Ref$LongRef;

    add-long v2, v4, v6

    iput-wide v2, p1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 773
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$chunkAnchorMs:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v2, p2, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-static {p1, v2, v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$setExtractedHeadMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V

    .line 774
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iput v1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 775
    array-length p1, v8

    iget p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$sampleCap:I

    div-int/lit8 p2, p2, 0x4

    if-lt p1, p2, :cond_5

    .line 776
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$activateLiveAudioTapFallback$1;->$outChannel:Lkotlinx/coroutines/channels/Channel;

    new-instance v3, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;-><init>(JJ[S)V

    invoke-interface {p1, v3}, Lkotlinx/coroutines/channels/Channel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_0
    return-void
.end method
