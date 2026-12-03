.class public final Lcom/gunes/tv/CloseLoadResolver$extractRankedCandidatesFromEmbedHtml$$inlined$sortedByDescending$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$app_release(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;)Lkotlin/Pair;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 CloseLoadResolver.kt\ncom/gunes/tv/CloseLoadResolver\n*L\n1#1,328:1\n737#2:329\n*E\n"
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
.field final synthetic $embedUrl$inlined:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/CloseLoadResolver$extractRankedCandidatesFromEmbedHtml$$inlined$sortedByDescending$1;->$embedUrl$inlined:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    check-cast p2, Ljava/lang/String;

    .line 329
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    iget-object v1, p0, Lcom/gunes/tv/CloseLoadResolver$extractRankedCandidatesFromEmbedHtml$$inlined$sortedByDescending$1;->$embedUrl$inlined:Ljava/lang/String;

    invoke-virtual {v0, p2, v1}, Lcom/gunes/tv/CloseLoadResolver;->scoreStreamCandidate$app_release(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 121
    check-cast p2, Ljava/lang/Comparable;

    check-cast p1, Ljava/lang/String;

    .line 329
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    iget-object v1, p0, Lcom/gunes/tv/CloseLoadResolver$extractRankedCandidatesFromEmbedHtml$$inlined$sortedByDescending$1;->$embedUrl$inlined:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/gunes/tv/CloseLoadResolver;->scoreStreamCandidate$app_release(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p2, p1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
