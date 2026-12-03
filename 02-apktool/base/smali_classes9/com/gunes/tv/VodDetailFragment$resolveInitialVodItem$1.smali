.class final Lcom/gunes/tv/VodDetailFragment$resolveInitialVodItem$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "VodDetailFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->resolveInitialVodItem(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.VodDetailFragment"
    f = "VodDetailFragment.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5,
        0x5,
        0x6,
        0x6,
        0x6,
        0x6,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x9,
        0x9,
        0x9,
        0x9,
        0x9
    }
    l = {
        0x304,
        0x306,
        0x307,
        0x30b,
        0x314,
        0x316,
        0x317,
        0x31b,
        0x321,
        0x323
    }
    m = "resolveInitialVodItem"
    n = {
        "dao",
        "requestedStreamId",
        "source",
        "dao",
        "requestedStreamId",
        "source",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "item",
        "$i$a$-let-VodDetailFragment$resolveInitialVodItem$2",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "item",
        "$i$a$-let-VodDetailFragment$resolveInitialVodItem$3",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "it",
        "$i$a$-let-VodDetailFragment$resolveInitialVodItem$fallbackItem$1",
        "dao",
        "requestedStreamId",
        "source",
        "exactWatchlistItem",
        "fallbackItem"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$resolveInitialVodItem$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$resolveInitialVodItem$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$resolveInitialVodItem$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/VodDetailFragment$resolveInitialVodItem$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/VodDetailFragment$resolveInitialVodItem$1;->label:I

    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$resolveInitialVodItem$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0}, Lcom/gunes/tv/VodDetailFragment;->access$resolveInitialVodItem(Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
