.class final Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LiveChannelCacheStore.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/LiveChannelCacheDao;->replaceCache$suspendImpl(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.LiveChannelCacheDao"
    f = "LiveChannelCacheStore.kt"
    i = {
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
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x6f,
        0x71,
        0x74,
        0x7b
    }
    m = "replaceCache$suspendImpl"
    n = {
        "$this",
        "providerId",
        "headersJson",
        "items",
        "updatedAt",
        "$this",
        "providerId",
        "headersJson",
        "items",
        "updatedAt",
        "$this",
        "providerId",
        "headersJson",
        "items",
        "updatedAt",
        "$this",
        "providerId",
        "headersJson",
        "items",
        "updatedAt"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0"
    }
    v = 0x1
.end annotation


# instance fields
.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/gunes/tv/LiveChannelCacheDao;


# direct methods
.method constructor <init>(Lcom/gunes/tv/LiveChannelCacheDao;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/LiveChannelCacheDao;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->this$0:Lcom/gunes/tv/LiveChannelCacheDao;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iput-object p1, p0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    iget-object v0, p0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->this$0:Lcom/gunes/tv/LiveChannelCacheDao;

    const/4 v5, 0x0

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/LiveChannelCacheDao;->replaceCache$suspendImpl(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
