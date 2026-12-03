.class final Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;
.super Ljava/lang/Object;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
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


# instance fields
.field final synthetic $title:Ljava/lang/String;

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1458
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->emit(Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final emit(Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1459
    iget-object p2, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p2}, Lcom/gunes/tv/VodDetailFragment;->access$get_binding$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/VodDetailFragment;->isAdded()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_2

    .line 1460
    :cond_0
    iget-object p2, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p2}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    const-string/jumbo v0, "series"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1461
    iget-object p2, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p2, p1}, Lcom/gunes/tv/VodDetailFragment;->access$syncSeasonAdapterDownloadStates(Lcom/gunes/tv/VodDetailFragment;Ljava/util/Map;)V

    goto :goto_1

    .line 1463
    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->$title:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    if-nez p1, :cond_3

    sget-object p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;

    check-cast p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 1464
    :cond_3
    iget-object p2, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeDownloadState$1$1;->$title:Ljava/lang/String;

    invoke-static {p2, p1, v0}, Lcom/gunes/tv/VodDetailFragment;->access$updateDownloadButtonUi(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;Ljava/lang/String;)V

    .line 1466
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1459
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
