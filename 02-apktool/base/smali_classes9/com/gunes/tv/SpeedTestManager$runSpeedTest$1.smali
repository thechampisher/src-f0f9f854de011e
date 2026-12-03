.class final Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SpeedTestManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SpeedTestManager;->runSpeedTest(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.SpeedTestManager"
    f = "SpeedTestManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x83,
        0xdb
    }
    m = "runSpeedTest"
    n = {
        "pingSamples",
        "url",
        "index",
        "ping",
        "pingProgress",
        "currentAvgPing",
        "currentJitter",
        "pingSamples",
        "totalBytesReceived",
        "downloadActive",
        "downloadJobs",
        "finalPing",
        "finalJitter",
        "startTime",
        "lastSampleTime",
        "lastSampleBytes",
        "smoothedSpeedMbps",
        "peakSpeedMbps",
        "now",
        "totalElapsed",
        "sampleElapsed"
    }
    s = {
        "L$0",
        "L$2",
        "I$1",
        "J$0",
        "I$2",
        "J$1",
        "J$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "J$1",
        "J$2",
        "J$3",
        "J$4",
        "D$0",
        "D$1",
        "J$5",
        "J$6",
        "J$7"
    }
    v = 0x1
.end annotation


# instance fields
.field D$0:D

.field D$1:D

.field I$0:I

.field I$1:I

.field I$2:I

.field J$0:J

.field J$1:J

.field J$2:J

.field J$3:J

.field J$4:J

.field J$5:J

.field J$6:J

.field J$7:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/gunes/tv/SpeedTestManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SpeedTestManager;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SpeedTestManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->this$0:Lcom/gunes/tv/SpeedTestManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    iget-object p1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->this$0:Lcom/gunes/tv/SpeedTestManager;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0}, Lcom/gunes/tv/SpeedTestManager;->access$runSpeedTest(Lcom/gunes/tv/SpeedTestManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
