.class final Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;
.super Ljava/lang/Object;
.source "MainActivityDrawer.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityDrawer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityDrawer.kt\ncom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,679:1\n1788#2,4:680\n774#2:684\n865#2,2:685\n*S KotlinDebug\n*F\n+ 1 MainActivityDrawer.kt\ncom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1\n*L\n67#1:680,4\n73#1:684\n73#1:685,2\n*E\n"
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
.field final synthetic $baseDownloadsLabel:Ljava/lang/String;

.field final synthetic $btnDownloads:Landroid/widget/Button;

.field final synthetic $seenCompletedTitles:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_setupDrawer:Lcom/gunes/tv/MainActivity;

.field final synthetic $tvEmpty:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Landroid/widget/Button;Ljava/lang/String;Landroid/widget/TextView;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Landroid/widget/Button;",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$btnDownloads:Landroid/widget/Button;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$baseDownloadsLabel:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$tvEmpty:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$seenCompletedTitles:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 64
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->emit(Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final emit(Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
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

    .line 65
    iget-object p2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p2}, Lcom/gunes/tv/MainActivity;->getDrawerDownloadAdapter$app_release()Lcom/gunes/tv/DrawerDownloadAdapter;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Lcom/gunes/tv/DrawerDownloadAdapter;->updateActiveDownloads(Ljava/util/Map;)V

    .line 67
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 680
    instance-of v0, p2, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object v0, p2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    .line 682
    :cond_1
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v0, v1

    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 68
    instance-of v3, v2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    if-nez v3, :cond_3

    .line 69
    instance-of v2, v2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    if-eqz v2, :cond_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    if-gez v0, :cond_2

    .line 682
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 71
    :cond_4
    :goto_1
    iget-object p2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$btnDownloads:Landroid/widget/Button;

    if-eqz p2, :cond_6

    if-lez v0, :cond_5

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$baseDownloadsLabel:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$baseDownloadsLabel:Ljava/lang/String;

    :goto_2
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 73
    :cond_6
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    iget-object p2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$seenCompletedTitles:Ljava/util/Set;

    .line 684
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 685
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/util/Map$Entry;

    .line 74
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 685
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 686
    :cond_8
    check-cast v0, Ljava/util/List;

    .line 76
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getDrawerCurrentTab$app_release()Lcom/gunes/tv/MainActivity$DrawerTab;

    move-result-object p1

    sget-object p2, Lcom/gunes/tv/MainActivity$DrawerTab;->DOWNLOADS:Lcom/gunes/tv/MainActivity$DrawerTab;

    if-ne p1, p2, :cond_9

    .line 77
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    iget-object p2, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$tvEmpty:Landroid/widget/TextView;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p2, v1, v0, v1}, Lcom/gunes/tv/MainActivityDrawerKt;->loadDrawerDownloads$default(Lcom/gunes/tv/MainActivity;Landroid/widget/TextView;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    goto :goto_5

    .line 78
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getDrawerCurrentTab$app_release()Lcom/gunes/tv/MainActivity$DrawerTab;

    move-result-object p1

    sget-object p2, Lcom/gunes/tv/MainActivity$DrawerTab;->DOWNLOADS:Lcom/gunes/tv/MainActivity$DrawerTab;

    if-ne p1, p2, :cond_c

    .line 79
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$this_setupDrawer:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getDrawerDownloadAdapter$app_release()Lcom/gunes/tv/DrawerDownloadAdapter;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/gunes/tv/DrawerDownloadAdapter;->hasAnyItems()Z

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_a

    goto :goto_4

    :cond_a
    move p2, v1

    .line 80
    :goto_4
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$setupDrawer$11$1;->$tvEmpty:Landroid/widget/TextView;

    if-eqz p2, :cond_b

    const/16 v1, 0x8

    :cond_b
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    :cond_c
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
