.class public final Lcom/gunes/tv/HlsVideoDownloader$downloadAndSaveAllSubtitles$$inlined$compareBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader;->downloadAndSaveAllSubtitles(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader\n*L\n1#1,328:1\n1334#2,6:329\n*E\n"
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
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;

    .line 330
    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "tr"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    .line 332
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    .line 333
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    .line 330
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "en"

    const-string v6, "Forced"

    const/4 v7, 0x1

    .line 331
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLabel()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v0, v9, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_0

    move-object p1, v4

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_0

    .line 331
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object p1, v8

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_0

    .line 332
    :cond_1
    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move-object p1, v2

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_0

    .line 333
    :cond_2
    move-object p1, v3

    check-cast p1, Ljava/lang/Comparable;

    .line 102
    :goto_0
    check-cast p2, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;

    .line 330
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLabel()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_3

    check-cast v4, Ljava/lang/Comparable;

    goto :goto_1

    .line 331
    :cond_3
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    move-object v4, v8

    check-cast v4, Ljava/lang/Comparable;

    goto :goto_1

    .line 332
    :cond_4
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    move-object v4, v2

    check-cast v4, Ljava/lang/Comparable;

    goto :goto_1

    .line 333
    :cond_5
    move-object v4, v3

    check-cast v4, Ljava/lang/Comparable;

    .line 102
    :goto_1
    invoke-static {p1, v4}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
