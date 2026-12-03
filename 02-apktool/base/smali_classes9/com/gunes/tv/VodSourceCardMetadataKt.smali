.class public final Lcom/gunes/tv/VodSourceCardMetadataKt;
.super Ljava/lang/Object;
.source "VodSourceCardMetadata.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodSourceCardMetadata.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodSourceCardMetadata.kt\ncom/gunes/tv/VodSourceCardMetadataKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,74:1\n1563#2:75\n1634#2,3:76\n*S KotlinDebug\n*F\n+ 1 VodSourceCardMetadata.kt\ncom/gunes/tv/VodSourceCardMetadataKt\n*L\n66#1:75\n66#1:76,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a \u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0001H\u0000\u00a8\u0006\u0006"
    }
    d2 = {
        "buildVodSourceCardUiModels",
        "",
        "Lcom/gunes/tv/VodSourceCardUiModel;",
        "Landroid/content/Context;",
        "summaries",
        "Lcom/gunes/tv/VodSourceCardSummary;",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final buildVodSourceCardUiModels(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSourceCardSummary;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSourceCardUiModel;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "summaries"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    check-cast p1, Ljava/lang/Iterable;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 76
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 77
    check-cast v1, Lcom/gunes/tv/VodSourceCardSummary;

    .line 67
    new-instance v2, Lcom/gunes/tv/VodSourceCardUiModel;

    .line 68
    invoke-virtual {v1}, Lcom/gunes/tv/VodSourceCardSummary;->getSource()Lcom/gunes/tv/VodSource;

    move-result-object v3

    .line 69
    invoke-virtual {v1}, Lcom/gunes/tv/VodSourceCardSummary;->getMovieCount()I

    move-result v4

    .line 70
    invoke-virtual {v1}, Lcom/gunes/tv/VodSourceCardSummary;->getSeriesCount()I

    move-result v5

    .line 71
    sget-object v6, Lcom/gunes/tv/VodSourceCardMetadataStore;->INSTANCE:Lcom/gunes/tv/VodSourceCardMetadataStore;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSourceCardSummary;->getSource()Lcom/gunes/tv/VodSource;

    move-result-object v1

    invoke-virtual {v6, p0, v1}, Lcom/gunes/tv/VodSourceCardMetadataStore;->getBadgeText(Landroid/content/Context;Lcom/gunes/tv/VodSource;)Ljava/lang/String;

    move-result-object v1

    .line 67
    invoke-direct {v2, v3, v4, v5, v1}, Lcom/gunes/tv/VodSourceCardUiModel;-><init>(Lcom/gunes/tv/VodSource;IILjava/lang/String;)V

    .line 77
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 78
    :cond_0
    check-cast v0, Ljava/util/List;

    return-object v0
.end method
