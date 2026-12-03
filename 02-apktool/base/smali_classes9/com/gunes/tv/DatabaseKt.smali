.class public final Lcom/gunes/tv/DatabaseKt;
.super Ljava/lang/Object;
.source "Database.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "toListSummary",
        "Lcom/gunes/tv/VodListSummary;",
        "Lcom/gunes/tv/VodItem;",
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
.method public static final toListSummary(Lcom/gunes/tv/VodItem;)Lcom/gunes/tv/VodListSummary;
    .locals 13

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    new-instance v1, Lcom/gunes/tv/VodListSummary;

    .line 97
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getId()I

    move-result v2

    .line 98
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getSourceId()I

    move-result v3

    .line 99
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v4

    .line 100
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v5

    .line 101
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v6

    .line 102
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v7

    .line 103
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getCategory()Ljava/lang/String;

    move-result-object v8

    .line 104
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getContainerExtension()Ljava/lang/String;

    move-result-object v9

    .line 105
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getYear()Ljava/lang/String;

    move-result-object v10

    .line 106
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getImdb()Ljava/lang/String;

    move-result-object v11

    .line 107
    invoke-virtual {p0}, Lcom/gunes/tv/VodItem;->getImdbId()Ljava/lang/String;

    move-result-object v12

    .line 96
    invoke-direct/range {v1 .. v12}, Lcom/gunes/tv/VodListSummary;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method
