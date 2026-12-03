.class public final Lcom/gunes/tv/MainActivityXtreamParserKt$parseXtreamAllStreams$$inlined$compareBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityXtreamParserKt;->parseXtreamAllStreams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/XtreamProvider;Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 MainActivityXtreamParser.kt\ncom/gunes/tv/MainActivityXtreamParserKt\n*L\n1#1,328:1\n126#2,6:329\n*E\n"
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
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lcom/gunes/tv/Channel;

    .line 329
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    .line 331
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    .line 332
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    .line 330
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 329
    const-string v4, "Xtream VOD"

    const-string v5, "Xtream Series"

    const-string v6, "Xtream Live"

    const/4 v7, 0x3

    .line 333
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const v8, -0xb0d863a

    const v9, -0x3ea91c64

    const v10, -0x56a764af

    if-eq v0, v10, :cond_4

    if-eq v0, v9, :cond_2

    if-eq v0, v8, :cond_0

    goto :goto_0

    .line 329
    :cond_0
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 331
    :cond_1
    move-object p1, v1

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_1

    .line 329
    :cond_2
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 332
    :cond_3
    move-object p1, v2

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_1

    .line 329
    :cond_4
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 333
    :goto_0
    move-object p1, v7

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_1

    .line 330
    :cond_5
    move-object p1, v3

    check-cast p1, Ljava/lang/Comparable;

    .line 102
    :goto_1
    check-cast p2, Lcom/gunes/tv/Channel;

    .line 329
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    if-eq v0, v10, :cond_a

    if-eq v0, v9, :cond_8

    if-eq v0, v8, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_2

    .line 331
    :cond_7
    check-cast v1, Ljava/lang/Comparable;

    goto :goto_3

    .line 329
    :cond_8
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    goto :goto_2

    .line 332
    :cond_9
    move-object v1, v2

    check-cast v1, Ljava/lang/Comparable;

    goto :goto_3

    .line 329
    :cond_a
    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    .line 333
    :goto_2
    move-object v1, v7

    check-cast v1, Ljava/lang/Comparable;

    goto :goto_3

    .line 330
    :cond_b
    move-object v1, v3

    check-cast v1, Ljava/lang/Comparable;

    .line 102
    :goto_3
    invoke-static {p1, v1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
