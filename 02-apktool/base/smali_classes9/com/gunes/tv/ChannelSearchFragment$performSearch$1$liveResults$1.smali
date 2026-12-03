.class final Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelSearchFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/Channel;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/Channel;",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.ChannelSearchFragment$performSearch$1$liveResults$1"
    f = "ChannelSearchFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $query:Ljava/lang/String;

.field final synthetic $searchPool:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method public static synthetic $r8$lambda$q6mdpXz_M_8N7Xwi-IzyDdIAVe8(Lcom/gunes/tv/Channel;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/Channel;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->$query:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->$searchPool:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/Channel;)Ljava/lang/String;
    .locals 0

    .line 1153
    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;

    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->$query:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->$searchPool:Ljava/util/List;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;-><init>(Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1149
    iget v0, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1150
    sget-object p1, Lcom/gunes/tv/SearchMatcher;->INSTANCE:Lcom/gunes/tv/SearchMatcher;

    .line 1151
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->$query:Ljava/lang/String;

    .line 1152
    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;->$searchPool:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1$$ExternalSyntheticLambda0;-><init>()V

    const/16 v3, 0xc8

    .line 1150
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/gunes/tv/SearchMatcher;->rank(Ljava/lang/String;Ljava/lang/Iterable;Lkotlin/jvm/functions/Function1;I)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 1149
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
