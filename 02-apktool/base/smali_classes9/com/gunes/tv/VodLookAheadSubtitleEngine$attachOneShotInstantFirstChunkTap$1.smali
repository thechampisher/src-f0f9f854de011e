.class public final Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;
.super Ljava/lang/Object;
.source "VodLookAheadSubtitleEngine.kt"

# interfaces
.implements Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;->attachOneShotInstantFirstChunkTap(JLkotlinx/coroutines/channels/Channel;)V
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
        "com/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1",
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

.field final synthetic $anchorPosMs:J

.field final synthetic $completed:Lkotlin/jvm/internal/Ref$BooleanRef;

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

.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;[FLkotlinx/coroutines/channels/Channel;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "[F",
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;J)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$completed:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p4, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawFloatBuffer:[F

    iput-object p6, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$outChannel:Lkotlinx/coroutines/channels/Channel;

    iput-wide p7, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$anchorPosMs:J

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRawPcmFrame(FI)V
    .locals 10

    .line 342
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$completed:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v0, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getUsingLiveTapFallback$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 343
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v1, 0x0

    if-eq p2, v0, :cond_1

    if-lez p2, :cond_1

    .line 344
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iput p2, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 345
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iput v1, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 347
    :cond_1
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawFloatBuffer:[F

    array-length v2, v0

    if-ge p2, v2, :cond_2

    .line 348
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    add-int/lit8 v3, p2, 0x1

    iput v3, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    aput p1, v0, p2

    .line 350
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    mul-int/lit8 p1, p1, 0x5

    .line 351
    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ge p2, p1, :cond_3

    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawFloatBuffer:[F

    array-length p2, p2

    if-lt p1, p2, :cond_6

    .line 352
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$completed:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 353
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getUsingLiveTapFallback$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 354
    sget-object p1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/GunesAudioProEngine;->setLivePcmTapListener(Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;)V

    .line 356
    :cond_4
    sget-object p1, Lcom/gunes/tv/Pcm16kWavUtils;->INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawFloatBuffer:[F

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$rawCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget v2, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$activeRate:Lkotlin/jvm/internal/Ref$IntRef;

    iget v3, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p1, v0, v2, v3}, Lcom/gunes/tv/Pcm16kWavUtils;->resampleMonoFloatTo16kShort([FII)[S

    move-result-object v9

    .line 357
    array-length p1, v9

    int-to-long v2, p1

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    const/16 p1, 0x3e80

    int-to-long v6, p1

    div-long/2addr v2, v6

    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v7

    .line 358
    array-length p1, v9

    if-nez p1, :cond_5

    move v1, p2

    :cond_5
    if-nez v1, :cond_6

    .line 359
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$outChannel:Lkotlinx/coroutines/channels/Channel;

    new-instance v4, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-wide v5, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$attachOneShotInstantFirstChunkTap$1;->$anchorPosMs:J

    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;-><init>(JJ[S)V

    invoke-interface {p1, v4}, Lkotlinx/coroutines/channels/Channel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    :goto_0
    return-void
.end method
