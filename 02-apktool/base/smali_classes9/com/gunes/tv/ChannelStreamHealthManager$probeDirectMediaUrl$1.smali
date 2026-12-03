.class final Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ChannelStreamHealthManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->probeDirectMediaUrl(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.ChannelStreamHealthManager"
    f = "ChannelStreamHealthManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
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
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x595,
        0x687,
        0x68b
    }
    m = "probeDirectMediaUrl"
    n = {
        "reportUrl",
        "targetUrl",
        "headers",
        "rangeHeader",
        "call",
        "manifestTextForSpeedProbe",
        "finalManifestUrl",
        "detectedHlsManifestAtRuntime",
        "stage1Code",
        "stage1Latency",
        "measureSegmentSpeed",
        "startMs",
        "isHlsLike",
        "reportUrl",
        "targetUrl",
        "headers",
        "rangeHeader",
        "call",
        "manifestTextForSpeedProbe",
        "finalManifestUrl",
        "detectedHlsManifestAtRuntime",
        "stage1Code",
        "stage1Latency",
        "stage1Outcome",
        "stage1Result",
        "manifestText",
        "measureSegmentSpeed",
        "startMs",
        "isHlsLike",
        "reportUrl",
        "targetUrl",
        "headers",
        "rangeHeader",
        "call",
        "manifestTextForSpeedProbe",
        "finalManifestUrl",
        "detectedHlsManifestAtRuntime",
        "stage1Code",
        "stage1Latency",
        "stage1Outcome",
        "stage1Result",
        "manifestText",
        "segmentUrl",
        "measureSegmentSpeed",
        "startMs",
        "isHlsLike"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "Z$0",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "Z$0",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "L$13",
        "Z$0",
        "J$0",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$12:Ljava/lang/Object;

.field L$13:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field Z$0:Z

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/gunes/tv/ChannelStreamHealthManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamHealthManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->this$0:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->this$0:Lcom/gunes/tv/ChannelStreamHealthManager;

    const-wide/16 v5, 0x0

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeDirectMediaUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
