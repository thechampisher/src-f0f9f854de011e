.class public final Lcom/gunes/tv/MHubEngine$fetchChannels$2$invokeSuspend$$inlined$compareBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MHubEngine$fetchChannels$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 MHubEngine.kt\ncom/gunes/tv/MHubEngine$fetchChannels$2\n*L\n1#1,328:1\n449#2,3:329\n*E\n"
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
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lcom/gunes/tv/Channel;

    .line 329
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v0

    const-string v1, "T\u00fcrkiye"

    const/4 v2, 0x1

    .line 331
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 329
    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v4, 0x0

    .line 331
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-nez v0, :cond_1

    .line 330
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 331
    :cond_0
    move-object p1, v3

    check-cast p1, Ljava/lang/Comparable;

    goto :goto_1

    :cond_1
    :goto_0
    move-object p1, v4

    check-cast p1, Ljava/lang/Comparable;

    .line 102
    :goto_1
    check-cast p2, Lcom/gunes/tv/Channel;

    .line 329
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 330
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_2

    .line 331
    :cond_2
    check-cast v3, Ljava/lang/Comparable;

    goto :goto_3

    :cond_3
    :goto_2
    move-object v3, v4

    check-cast v3, Ljava/lang/Comparable;

    .line 102
    :goto_3
    invoke-static {p1, v3}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
