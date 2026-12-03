.class public final Lcom/gunes/tv/VodDao$DefaultImpls;
.super Ljava/lang/Object;
.source "Database.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodDao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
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


# direct methods
.method public static deleteSourceAndItsContent(Lcom/gunes/tv/VodDao;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 556
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodDao;->access$deleteSourceAndItsContent$jd(Lcom/gunes/tv/VodDao;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsByCategoryPreviewAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 670
    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsByCategoryPreviewDateAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 721
    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewDateAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsByCategoryPreviewDateDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 704
    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewDateDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsByCategoryPreviewDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 687
    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/VodDao;->getItemsByCategoryPreviewDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsWithNoCategoryPreviewAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 735
    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsWithNoCategoryPreviewDateAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 777
    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewDateAsc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsWithNoCategoryPreviewDateDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 763
    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewDateDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getItemsWithNoCategoryPreviewDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 749
    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/VodDao;->getItemsWithNoCategoryPreviewDesc$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getRecentValidPlaybackStates$default(Lcom/gunes/tv/VodDao;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 574
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodDao;->getRecentValidPlaybackStates$default(Lcom/gunes/tv/VodDao;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getRecentWatchlistItems$default(Lcom/gunes/tv/VodDao;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 902
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodDao;->getRecentWatchlistItems$default(Lcom/gunes/tv/VodDao;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic searchVodByTokensFast$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 820
    invoke-static/range {p0 .. p16}, Lcom/gunes/tv/VodDao;->searchVodByTokensFast$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic searchVodFuzzyCandidates$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 855
    invoke-static/range {p0 .. p13}, Lcom/gunes/tv/VodDao;->searchVodFuzzyCandidates$default(Lcom/gunes/tv/VodDao;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
