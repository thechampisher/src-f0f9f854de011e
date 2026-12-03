.class final Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ChannelStreamHealthManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->resolveAndProbeHtmlIframe(Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        0x541,
        0x553
    }
    m = "resolveAndProbeHtmlIframe"
    n = {
        "cleanUrl",
        "baseHeaders",
        "measureSegmentSpeed",
        "startMs",
        "fallbackHttpCode",
        "fallbackLatencyMs",
        "cleanUrl",
        "baseHeaders",
        "candidate",
        "resolvedHeaders",
        "measureSegmentSpeed",
        "startMs",
        "fallbackHttpCode",
        "fallbackLatencyMs"
    }
    s = {
        "L$0",
        "L$1",
        "Z$0",
        "J$0",
        "I$0",
        "J$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "Z$0",
        "J$0",
        "I$0",
        "J$1"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field J$0:J

.field J$1:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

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
            "Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->this$0:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->this$0:Lcom/gunes/tv/ChannelStreamHealthManager;

    const-wide/16 v7, 0x0

    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v9}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$resolveAndProbeHtmlIframe(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
