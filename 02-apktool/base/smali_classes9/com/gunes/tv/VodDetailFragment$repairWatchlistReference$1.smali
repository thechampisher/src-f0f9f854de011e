.class final Lcom/gunes/tv/VodDetailFragment$repairWatchlistReference$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "VodDetailFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->repairWatchlistReference(Lcom/gunes/tv/WatchlistItem;Lcom/gunes/tv/VodItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        0x33d,
        0x33e,
        0x340,
        0x348
    }
    m = "repairWatchlistReference"
    n = {
        "watchlistItem",
        "resolvedItem",
        "dao",
        "targetStreamId",
        "watchlistItem",
        "resolvedItem",
        "dao",
        "targetStreamId",
        "alreadyExists",
        "watchlistItem",
        "resolvedItem",
        "dao",
        "targetStreamId",
        "alreadyExists",
        "watchlistItem",
        "resolvedItem",
        "dao",
        "targetStreamId",
        "alreadyExists"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "Z$0"
    }
    v = 0x1
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field Z$0:Z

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
            "Lcom/gunes/tv/VodDetailFragment$repairWatchlistReference$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$repairWatchlistReference$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$repairWatchlistReference$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/VodDetailFragment$repairWatchlistReference$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/VodDetailFragment$repairWatchlistReference$1;->label:I

    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$repairWatchlistReference$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v0, v1}, Lcom/gunes/tv/VodDetailFragment;->access$repairWatchlistReference(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/WatchlistItem;Lcom/gunes/tv/VodItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
