.class public final Lcom/gunes/tv/DrawerDownloadAdapter$updateActiveDownloads$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/DrawerDownloadAdapter;->updateActiveDownloads(Ljava/util/Map;)V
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 DrawerDownloadAdapter.kt\ncom/gunes/tv/DrawerDownloadAdapter\n*L\n1#1,328:1\n56#2,5:329\n*E\n"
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
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Ljava/util/Map$Entry;

    .line 329
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 330
    instance-of v0, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    move p1, v3

    goto :goto_0

    .line 331
    :cond_0
    instance-of p1, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    if-eqz p1, :cond_1

    move p1, v1

    goto :goto_0

    :cond_1
    move p1, v2

    .line 332
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Ljava/util/Map$Entry;

    .line 329
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 330
    instance-of v0, p2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    if-eqz v0, :cond_2

    move v1, v3

    goto :goto_1

    .line 331
    :cond_2
    instance-of p2, p2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    .line 332
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
