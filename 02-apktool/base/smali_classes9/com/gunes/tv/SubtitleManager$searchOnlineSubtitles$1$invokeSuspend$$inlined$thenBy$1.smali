.class public final Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$thenBy$1\n+ 2 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1\n*L\n1#1,328:1\n3008#2,5:329\n*E\n"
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
.field final synthetic $this_thenBy:Ljava/util/Comparator;

.field final synthetic $videoFps$inlined:Ljava/lang/Float;


# direct methods
.method public constructor <init>(Ljava/util/Comparator;Ljava/lang/Float;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;->$this_thenBy:Ljava/util/Comparator;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;->$videoFps$inlined:Ljava/lang/Float;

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

    .line 144
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;->$this_thenBy:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 145
    :cond_0
    check-cast p1, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    .line 329
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v0

    const v1, 0x4479c000    # 999.0f

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;->$videoFps$inlined:Ljava/lang/Float;

    if-eqz v0, :cond_1

    .line 330
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;->$videoFps$inlined:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_0

    .line 332
    :cond_1
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    check-cast p1, Ljava/lang/Comparable;

    .line 145
    :goto_0
    check-cast p2, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    .line 329
    invoke-virtual {p2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;->$videoFps$inlined:Ljava/lang/Float;

    if-eqz v0, :cond_2

    .line 330
    invoke-virtual {p2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1;->$videoFps$inlined:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    check-cast p2, Ljava/lang/Comparable;

    goto :goto_1

    .line 332
    :cond_2
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    check-cast p2, Ljava/lang/Comparable;

    .line 145
    :goto_1
    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
