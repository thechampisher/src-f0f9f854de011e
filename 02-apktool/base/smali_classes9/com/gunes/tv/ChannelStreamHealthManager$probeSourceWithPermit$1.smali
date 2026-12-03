.class final Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ChannelStreamHealthManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        0x7a2,
        0x43a
    }
    m = "probeSourceWithPermit"
    n = {
        "source",
        "channel",
        "providerHeaders",
        "providerId",
        "cleanUrl",
        "previousStatus",
        "$this$withPermit$iv",
        "forceRefresh",
        "measureSegmentSpeed",
        "allowDeepResolve",
        "$i$f$withPermit",
        "source",
        "channel",
        "providerHeaders",
        "providerId",
        "cleanUrl",
        "previousStatus",
        "$this$withPermit$iv",
        "forceRefresh",
        "measureSegmentSpeed",
        "allowDeepResolve",
        "$i$f$withPermit",
        "$i$a$-withPermit-ChannelStreamHealthManager$probeSourceWithPermit$3"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "Z$0",
        "Z$1",
        "Z$2",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "Z$0",
        "Z$1",
        "Z$2",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field Z$0:Z

.field Z$1:Z

.field Z$2:Z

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
            "Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->this$0:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->this$0:Lcom/gunes/tv/ChannelStreamHealthManager;

    const/4 v7, 0x0

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
