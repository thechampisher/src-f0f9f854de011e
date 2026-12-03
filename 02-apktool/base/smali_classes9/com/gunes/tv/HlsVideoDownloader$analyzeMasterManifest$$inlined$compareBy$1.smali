.class public final Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$$inlined$compareBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader;->analyzeMasterManifest(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader\n*L\n1#1,328:1\n990#2,5:329\n*E\n"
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
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    .line 329
    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 330
    const-string/jumbo v1, "tr"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    .line 331
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    .line 330
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "en"

    if-eqz v2, :cond_0

    move-object p1, v6

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_1

    .line 331
    :cond_0
    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object p1, v5

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_1

    .line 332
    :cond_1
    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->isDefault()Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v3

    goto :goto_0

    :cond_2
    move p1, v4

    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Comparable;

    .line 102
    :goto_1
    check-cast p2, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    .line 329
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 330
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    check-cast v6, Ljava/lang/Comparable;

    goto :goto_3

    .line 331
    :cond_3
    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    move-object v6, v5

    check-cast v6, Ljava/lang/Comparable;

    goto :goto_3

    .line 332
    :cond_4
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->isDefault()Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    move v3, v4

    :goto_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    move-object v6, p2

    check-cast v6, Ljava/lang/Comparable;

    .line 102
    :goto_3
    invoke-static {p1, v6}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
