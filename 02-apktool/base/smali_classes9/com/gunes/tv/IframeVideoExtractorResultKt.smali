.class public final Lcom/gunes/tv/IframeVideoExtractorResultKt;
.super Ljava/lang/Object;
.source "IframeVideoExtractorResult.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIframeVideoExtractorResult.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IframeVideoExtractorResult.kt\ncom/gunes/tv/IframeVideoExtractorResultKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 6 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,857:1\n1761#2,3:858\n295#2,2:861\n295#2,2:863\n295#2,2:884\n295#2,2:886\n1761#2,3:892\n1761#2,3:895\n2746#2,3:898\n295#2,2:901\n1669#2,8:903\n1761#2,3:911\n1761#2,3:916\n1761#2,3:919\n2746#2,3:922\n488#3,7:865\n488#3,7:872\n216#4,2:879\n216#4,2:882\n216#4,2:890\n1#5:881\n1255#6,2:888\n1321#6,2:914\n*S KotlinDebug\n*F\n+ 1 IframeVideoExtractorResult.kt\ncom/gunes/tv/IframeVideoExtractorResultKt\n*L\n141#1:858,3\n161#1:861,2\n170#1:863,2\n456#1:884,2\n459#1:886,2\n536#1:892,3\n575#1:895,3\n844#1:898,3\n118#1:901,2\n133#1:903,8\n646#1:911,3\n714#1:916,3\n718#1:919,3\n668#1:922,3\n182#1:865,7\n204#1:872,7\n228#1:879,2\n340#1:882,2\n510#1:890,2\n475#1:888,2\n700#1:914,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u000c\u001a\u000c\u0010\u0002\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u001c\u0010\u0005\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0007\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u0008\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\t\u001a\u00020\u0001H\u0002\u001a2\u0010\n\u001a\u0004\u0018\u00010\u000b*\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u0001H\u0002\u001a\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0001H\u0002\u001a\u0016\u0010\u0014\u001a\u0004\u0018\u00010\u000b*\u00020\u00042\u0006\u0010\u000c\u001a\u00020\rH\u0001\u001a\u0014\u0010\u0015\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u0001H\u0002\u001a0\u0010\u0018\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0017\u001a\u00020\u00012\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u000fH\u0003\u001a\u0014\u0010\u001a\u001a\u00020\u0016*\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u001c\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u001d\u001a\u00020\u0001H\u0000\u001a,\u0010\u001e\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\u00012\u0006\u0010!\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "TAG",
        "",
        "deliverBestResult",
        "",
        "Lcom/gunes/tv/IframeVideoExtractor;",
        "rejectVideoCandidate",
        "url",
        "reason",
        "getWebCookiesForCandidate",
        "candidateUrl",
        "tryValidateCandidateWithAuth",
        "Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;",
        "candidate",
        "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;",
        "initialHeaders",
        "",
        "webCookies",
        "candidateSourceSortRank",
        "",
        "source",
        "validateVideoCandidate",
        "hasHlsReferencedAudio",
        "",
        "manifest",
        "validateHlsReferencedAudio",
        "headers",
        "isApiStyleVideoEndpoint",
        "lowerUrl",
        "resolvePhpVideoUrl",
        "phpUrl",
        "parseSubtitlesFromHlsManifest",
        "baseUrl",
        "referer",
        "cookies",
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


# static fields
.field private static final TAG:Ljava/lang/String; = "IframeExtractor"


# direct methods
.method public static synthetic $r8$lambda$0aTWa1k_xIlvx6YV3Q1__rPJ0eQ(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$1(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4jvaYayjVcjyL7LNbMoM4euQQ8c(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate$lambda$1(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$FD_9Udq_7CC-dHgWMC91jetFKi4(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$4$0(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FY4UpxSG0fpooJg7tdW1-sn09dk(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$8$6(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Fb2Ge7Uy2daYWdm7-D8B9duRx6I(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$8$5(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GU1eRQ3QokiZL3ggImlb0CoFYMw(Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$7(Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$H5Nc1JxToyS3NpjFLU0kX40xdDo(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$9(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OxB5u-fGktqv3IsHCfrV_tN5ybM(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->validateHlsReferencedAudio$lambda$1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Qoh-uwO4fwWkoZnauQu-CYLcUog(ZZLcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$2(ZZLcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$STTjANh2DuCGdUv2b6NiKqYhvKk(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->deliverBestResult$lambda$3$1(Lcom/gunes/tv/IframeVideoExtractor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UImNCM3ZI0w0zsw9097TqR-sB98(Ljava/util/List;Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->deliverBestResult$lambda$3(Ljava/util/List;Lcom/gunes/tv/IframeVideoExtractor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e99jQdbsmSRl1brfT4hzjvVMahE(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->validateHlsReferencedAudio$lambda$0(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$gfSRyq6Hwb8Iueyn1kYDOQmvHzQ(Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/Pair;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->deliverBestResult$lambda$3$2(Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/Pair;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hsDz2mw79Nbwo7MH1W96cLGq4xU(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->validateHlsReferencedAudio$lambda$2(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$imsnG8WCroHjVA64idogJeIEhCc(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3$1$3(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wPSaxc7a9jKCE-hlkKUm_zFAxN0(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->validateHlsReferencedAudio$lambda$3(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$yecC_7UTBk0y1Z0xipKUXdWM4fM(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl$lambda$3(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$candidateSourceSortRank(Ljava/lang/String;)I
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->candidateSourceSortRank(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static final candidateSourceSortRank(Ljava/lang/String;)I
    .locals 4

    .line 296
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 298
    check-cast p0, Ljava/lang/CharSequence;

    const-string/jumbo v0, "proxy_manifest"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 299
    :cond_0
    const-string v0, "jwplayer"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "dplayer"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "player_hook"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string/jumbo v0, "unpacked"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    .line 300
    :cond_1
    const-string v0, "network"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string/jumbo v0, "xhr"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "hook"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "console"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 301
    :cond_2
    const-string v0, "json"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "config"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 302
    :cond_3
    const-string v0, "master_derived"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x4

    return p0

    .line 303
    :cond_4
    const-string v0, "embed_scan"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "html"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 304
    :cond_5
    const-string/jumbo v0, "script"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    const/4 p0, 0x6

    return p0

    :cond_6
    const/4 p0, 0x7

    return p0

    :cond_7
    :goto_0
    const/4 p0, 0x5

    return p0

    :cond_8
    :goto_1
    const/4 p0, 0x3

    return p0

    :cond_9
    :goto_2
    return v2

    :cond_a
    :goto_3
    const/4 p0, 0x1

    return p0
.end method

.method public static final deliverBestResult(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 18
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCandidateValidationInProgress$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 20
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 22
    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$$inlined$compareBy$1;

    invoke-direct {v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$$inlined$compareBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    .line 23
    new-instance v2, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$$inlined$thenBy$1;

    invoke-direct {v2, v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    .line 24
    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$$inlined$thenBy$2;

    invoke-direct {v1, v2, p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$$inlined$thenBy$2;-><init>(Ljava/util/Comparator;Lcom/gunes/tv/IframeVideoExtractor;)V

    check-cast v1, Ljava/util/Comparator;

    .line 21
    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 26
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    :goto_0
    return-void

    :cond_2
    const/4 v1, 0x1

    .line 28
    invoke-virtual {p0, v1}, Lcom/gunes/tv/IframeVideoExtractor;->setCandidateValidationInProgress$app_release(Z)V

    .line 30
    new-instance v1, Ljava/lang/Thread;

    .line 137
    new-instance v2, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0, p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda15;-><init>(Ljava/util/List;Lcom/gunes/tv/IframeVideoExtractor;)V

    .line 30
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 137
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final deliverBestResult$lambda$3(Ljava/util/List;Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 3

    .line 31
    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;

    .line 32
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p1, v0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->validateVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;)Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 34
    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    move-object v1, v0

    :cond_1
    if-eqz v1, :cond_0

    :cond_2
    if-eqz v1, :cond_3

    .line 42
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedSubtitles$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 43
    new-instance p0, Ljava/lang/Thread;

    .line 50
    new-instance v0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/IframeVideoExtractor;)V

    .line 43
    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 50
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 53
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object p0

    new-instance v0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda9;

    invoke-direct {v0, p1, v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/Pair;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final deliverBestResult$lambda$3$1(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 2

    .line 45
    :try_start_0
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v0

    :cond_0
    check-cast v0, Ljava/lang/String;

    .line 46
    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->fetchExternalSubtitlesFromMediaMetadata(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 48
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Arka plan altyaz\u0131 tarama hatas\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "IframeExtractor"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static final deliverBestResult$lambda$3$2(Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/Pair;)V
    .locals 13

    const/4 v0, 0x0

    .line 54
    invoke-virtual {p0, v0}, Lcom/gunes/tv/IframeVideoExtractor;->setCandidateValidationInProgress$app_release(Z)V

    .line 55
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 57
    const-string v3, "IframeExtractor"

    if-nez p1, :cond_3

    .line 58
    const-string/jumbo p1, "\u26a0\ufe0f T\u00fcm video adaylari reddedildi, tarama devam ediyor"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-virtual {p0, v1}, Lcom/gunes/tv/IframeVideoExtractor;->setPendingDeliveryRunnable$app_release(Ljava/lang/Runnable;)V

    .line 60
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 61
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Kalan video adaylari var, sonraki adaylar icin aninda retry planlaniyor ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " aday)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x96

    .line 64
    const-string/jumbo p1, "transient_validation_retry"

    .line 62
    invoke-static {p0, v0, v1, p1, v2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->scheduleResultDelivery(Lcom/gunes/tv/IframeVideoExtractor;JLjava/lang/String;Z)V

    return-void

    .line 69
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getQueuedFollowUpPages$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getFollowUpDepth$app_release()I

    move-result p1

    const/16 v0, 0x8

    if-ge p1, v0, :cond_2

    .line 70
    const-string p1, "Do\u011frulanamayan adaylar yerine bekleyen takip sayfas\u0131na ge\u00e7iliyor"

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-static {p0, v2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->scheduleFollowUpNavigation(Lcom/gunes/tv/IframeVideoExtractor;Z)V

    return-void

    .line 74
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->startTimeoutWatcher$app_release()V

    return-void

    .line 78
    :cond_3
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;

    .line 80
    const-string/jumbo v4, "\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    const-string/jumbo v5, "\u2705 EN \u0130Y\u0130 VIDEO URL SE\u00c7\u0130LD\u0130"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;->getUrl()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xfa

    invoke-static {v5, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "   URL: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "   Kaynak: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;->getDetectedFormat()Lcom/gunes/tv/MediaSourceType;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "   Format: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getPriority()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "   \u00d6ncelik: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedSubtitles$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "   Altyaz\u0131 say\u0131s\u0131: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;->getExtraHeaders()Ljava/util/Map;

    move-result-object v4

    const-string v5, "Referer"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_4

    .line 90
    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_4

    .line 91
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getLastProxiedFrameUrl$app_release()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4

    .line 92
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getDetectedPlayerIframeUrl$app_release()Ljava/lang/String;

    move-result-object v4

    .line 93
    :cond_4
    const-string v6, "https://"

    const-string v7, "http://"

    if-eqz v4, :cond_7

    .line 94
    invoke-static {v4, v7, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-static {v4, v6, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_0

    :cond_5
    move-object v4, v1

    :cond_6
    :goto_0
    if-nez v4, :cond_a

    .line 95
    :cond_7
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v4

    .line 96
    invoke-static {v4, v7, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_9

    invoke-static {v4, v6, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_1

    :cond_8
    move-object v4, v1

    :cond_9
    :goto_1
    if-nez v4, :cond_a

    .line 97
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v4

    .line 98
    :cond_a
    invoke-static {p0, v4}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 99
    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;->getExtraHeaders()Ljava/util/Map;

    move-result-object v7

    invoke-static {v0, v7}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, v4, v0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->buildNavigationHeaders(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v9

    .line 103
    :try_start_0
    new-instance v0, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1;

    invoke-direct {v0, p1, v9, p0, v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1;-><init>(Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;Ljava/util/Map;Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v1, v0, v2, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 111
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "Master/Quality resolution hatas\u0131: "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_b

    .line 115
    invoke-virtual {v0}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_c

    :cond_b
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;->getUrl()Ljava/lang/String;

    move-result-object v3

    :cond_c
    move-object v8, v3

    if-eqz v0, :cond_d

    .line 116
    invoke-virtual {v0}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic()Z

    move-result v0

    if-ne v0, v2, :cond_d

    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    goto :goto_3

    :cond_d
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;->getDetectedFormat()Lcom/gunes/tv/MediaSourceType;

    move-result-object p1

    :goto_3
    move-object v11, p1

    .line 118
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 901
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/Map$Entry;

    .line 118
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, v5, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_e

    move-object v1, v0

    :cond_f
    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_10

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_11

    :cond_10
    move-object p1, v6

    .line 120
    :cond_11
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_13

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_4

    .line 121
    :cond_12
    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 122
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    move-object v10, p1

    goto :goto_5

    :cond_13
    :goto_4
    move-object v10, v6

    .line 133
    :goto_5
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedSubtitles$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 903
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 904
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 905
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 906
    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 133
    invoke-virtual {v3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->canonicalSubtitleUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 907
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 908
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 910
    :cond_15
    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    .line 133
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v12, p1

    check-cast v12, Ljava/util/List;

    .line 128
    new-instance v7, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    invoke-direct/range {v7 .. v12}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;)V

    check-cast v7, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    .line 127
    invoke-virtual {p0, v7}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    return-void
.end method

.method private static final getWebCookiesForCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 149
    const-string p0, ""

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 150
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    .line 151
    invoke-virtual {v1, p1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-nez p1, :cond_1

    move-object p1, p0

    .line 149
    :cond_1
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 152
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move-object v0, p1

    :goto_2
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    move-object p0, v0

    :goto_3
    return-object p0
.end method

.method private static final hasHlsReferencedAudio(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z
    .locals 2

    .line 475
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object p0

    .line 888
    invoke-interface {p0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 476
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "#EXT-X-MEDIA"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 477
    const-string v0, "TYPE=AUDIO"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 478
    const-string v0, "URI="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static final isApiStyleVideoEndpoint(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lowerUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 535
    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->isAdUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 536
    :cond_0
    invoke-static {}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->getAD_VIDEO_DOMAINS()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 892
    instance-of v2, v0, Ljava/util/Collection;

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 893
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 536
    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v5, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    .line 537
    :cond_3
    :goto_0
    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->isTelemetryOrAnalyticsUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v1

    .line 539
    :cond_4
    :try_start_0
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_1
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    move-object p0, v4

    :cond_5
    check-cast p0, Landroid/net/Uri;

    if-eqz p0, :cond_6

    .line 540
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    move-object p1, v4

    :goto_2
    const-string v0, ""

    if-nez p1, :cond_7

    move-object p1, v0

    :cond_7
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_8

    .line 541
    invoke-virtual {p0}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_8
    move-object p0, v4

    :goto_3
    if-nez p0, :cond_9

    goto :goto_4

    :cond_9
    move-object v0, p0

    :goto_4
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 543
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "/list/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 544
    const-string v2, "/m3u/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 545
    const-string v2, "/playlist/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 546
    const-string v2, "/source/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 547
    const-string v2, "/stream/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 548
    const-string v2, "/play/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 549
    const-string v2, "/video/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 550
    const-string v2, "m.php"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 551
    const-string v2, ".php"

    invoke-static {p1, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    check-cast p0, Ljava/lang/CharSequence;

    const-string/jumbo v2, "v="

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "id="

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "file="

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    .line 552
    :cond_a
    const-string p0, "player"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {v0, p0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const-string p0, ".js"

    invoke-static {p1, p0, v1, v3, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    const-string p0, ".css"

    invoke-static {p1, p0, v1, v3, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    :cond_b
    const/4 v1, 0x1

    :cond_c
    return v1
.end method

.method public static final parseSubtitlesFromHlsManifest(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const-string v0, "IframeExtractor"

    const-string v1, "<this>"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "manifest"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "baseUrl"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v1, "referer"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "cookies"

    invoke-static {p4, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 809
    :try_start_0
    new-instance p3, Lkotlin/text/Regex;

    const-string p4, "#EXT-X-MEDIA:TYPE=SUBTITLES[^\\n]*"

    invoke-direct {p3, p4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 810
    check-cast p1, Ljava/lang/CharSequence;

    const/4 p4, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p3, p1, v1, p4, v2}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object p1

    .line 812
    invoke-interface {p1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/text/MatchResult;

    .line 813
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object v3

    .line 814
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\ud83d\udcdd HLS altyaz\u0131 sat\u0131r\u0131: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "URI=\"([^\"]+)\""

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v1, p4, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 818
    :cond_1
    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 819
    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 824
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "toLowerCase(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/CharSequence;

    const-string v7, ".m3u8"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v6, v7, v1, p4, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 825
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u2139\ufe0f HLS altyaz\u0131 ak\u0131\u015f\u0131 (.m3u8) tespit edildi, ExoPlayer yerle\u015fik i\u015fleyecek: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 831
    :cond_2
    const-string v6, "http"

    invoke-static {v4, v6, v1, p4, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 832
    invoke-static {p0, v4, p2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->normalizeCandidateUrlAgainst(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 836
    :cond_3
    new-instance v6, Lkotlin/text/Regex;

    const-string v7, "NAME=\"([^\"]+)\""

    invoke-direct {v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v6, v7, v1, p4, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    .line 837
    new-instance v7, Lkotlin/text/Regex;

    const-string v8, "LANGUAGE=\"([^\"]+)\""

    invoke-direct {v7, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v7, v3, v1, p4, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v3

    if-eqz v6, :cond_4

    .line 838
    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_4
    move-object v6, v2

    :goto_1
    const-string v7, ""

    if-nez v6, :cond_5

    move-object v6, v7

    :cond_5
    if-eqz v3, :cond_6

    .line 839
    :try_start_1
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_6

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_6
    move-object v3, v2

    :goto_2
    if-nez v3, :cond_7

    goto :goto_3

    :cond_7
    move-object v7, v3

    .line 841
    :goto_3
    invoke-static {v4, v6, v7}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->guessSubtitleLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v3

    invoke-virtual {v3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 842
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-static {v6}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_8

    goto :goto_4

    :cond_8
    move-object v6, v3

    .line 844
    :goto_4
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedSubtitles$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 898
    instance-of v7, v3, Ljava/util/Collection;

    if-eqz v7, :cond_9

    move-object v7, v3

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_5

    .line 899
    :cond_9
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 844
    invoke-virtual {v7}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto/16 :goto_0

    .line 845
    :cond_b
    :goto_5
    const-string v3, "HLS manifest altyaz\u0131 eklendi"

    invoke-static {p0, v4, v6, v5, v3}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->addSubtitleIfNew(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 846
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "\ud83d\udcdd HLS manifest altyaz\u0131 eklendi: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 850
    :cond_c
    invoke-static {p1}, Lkotlin/sequences/SequencesKt;->none(Lkotlin/sequences/Sequence;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 851
    const-string/jumbo p0, "\u2139\ufe0f HLS manifest\'te #EXT-X-MEDIA:TYPE=SUBTITLES bulunamad\u0131"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_d
    return-void

    :catch_0
    move-exception p0

    .line 854
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u274c HLS manifest altyaz\u0131 parse hatas\u0131: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static final rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "reason"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getRejectedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 858
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 859
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    .line 141
    invoke-static {v1, p1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 143
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getRejectedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    new-instance v0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    const/16 p0, 0xb4

    .line 145
    invoke-static {p1, p0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\ud83d\udeab Video adayi reddedildi ["

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "]: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "IframeExtractor"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static final rejectVideoCandidate$lambda$1(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;)Z
    .locals 1

    .line 144
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static final resolvePhpVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)V
    .locals 14

    const-string v0, ""

    const-string v1, "<this>"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "phpUrl"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 560
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 562
    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->normalizeCandidateUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 563
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :goto_0
    return-void

    .line 565
    :cond_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 566
    invoke-static {p0, v3}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->isTelemetryOrAnalyticsUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x96

    const-string v4, "IframeExtractor"

    if-eqz v1, :cond_2

    .line 567
    invoke-static {v3, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "PHP resolve atlandi [analytics]: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 570
    :cond_2
    move-object v1, v8

    check-cast v1, Ljava/lang/CharSequence;

    const-string v5, "/iframe.php"

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v9, 0x0

    invoke-static {v1, v5, v6, v7, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 571
    invoke-static {v3, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "PHP resolve atlandi [iframe_page]: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 575
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getResolvedPhpUrls$app_release()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v1

    const-string v5, "<get-resolvedPhpUrls>(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 895
    instance-of v5, v1, Ljava/util/Collection;

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_1

    .line 896
    :cond_4
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 575
    invoke-static {v5, v3, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_5

    return-void

    .line 577
    :cond_6
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getPhpResolveRetryAfterMs$app_release()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    goto :goto_2

    :cond_7
    const-wide/16 v10, 0x0

    .line 578
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    cmp-long v1, v10, v12

    if-lez v1, :cond_8

    .line 579
    invoke-static {v3, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "PHP resolve cooldown aktif: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 583
    :cond_8
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getResolvingPhpUrls$app_release()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 584
    invoke-static {v3, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "PHP resolve zaten suruyor: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 590
    :cond_9
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_a

    goto :goto_3

    :cond_a
    move-object v0, v1

    .line 593
    :catch_0
    :goto_3
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getResolvedIframeUserAgent$app_release()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b

    move-object v9, v1

    :cond_b
    if-nez v9, :cond_c

    const-string v9, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"

    :cond_c
    move-object v5, v9

    .line 595
    invoke-static {p0, v3}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    .line 597
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getLastProxiedFrameUrl$app_release()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/2addr v1, v6

    if-ne v1, v6, :cond_d

    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getLastProxiedFrameUrl$app_release()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_4
    move-object v4, v1

    goto :goto_5

    .line 598
    :cond_d
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 599
    :cond_e
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 601
    :goto_5
    move-object v1, v4

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-static {p0, v4}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_6
    move-object v9, v1

    goto :goto_7

    :cond_f
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v1

    :cond_10
    check-cast v1, Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    .line 603
    :goto_7
    new-instance v1, Ljava/lang/Thread;

    .line 799
    new-instance v2, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda14;

    move-object v7, p0

    move-object v10, p1

    move-object v6, v0

    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda14;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 799
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 29

    move-object/from16 v5, p0

    move-object/from16 v4, p1

    move-object/from16 v9, p3

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v6, p7

    .line 604
    const-string v0, "Referer"

    const-string v1, "ifBlank(...)"

    const-string/jumbo v2, "toLowerCase(...)"

    const-string v10, "IframeExtractor"

    .line 0
    const-string/jumbo v11, "\ud83d\udcc4 PHP HLS manifest (ilk 2048): "

    const-string/jumbo v12, "\u274c PHP resolve HTTP hatas\u0131: "

    const-string/jumbo v13, "\ud83d\udd17 PHP resolve: "

    .line 605
    :try_start_0
    new-instance v14, Lokhttp3/Request$Builder;

    invoke-direct {v14}, Lokhttp3/Request$Builder;-><init>()V

    .line 606
    invoke-virtual {v14, v5}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v14

    .line 607
    invoke-virtual {v14}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v14

    .line 608
    invoke-virtual {v14, v0, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v14

    .line 609
    const-string v15, "User-Agent"

    move-object/from16 v16, v0

    move-object/from16 v0, p2

    invoke-virtual {v14, v15, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 610
    const-string v14, "Accept"

    const-string v15, "*/*"

    invoke-virtual {v0, v14, v15}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 612
    move-object v14, v8

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    const-string v15, "Origin"

    if-nez v14, :cond_0

    :try_start_1
    invoke-virtual {v0, v15, v8}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 615
    :cond_0
    move-object v14, v9

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_1

    .line 616
    const-string v14, "Cookie"

    invoke-virtual {v0, v14, v9}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 619
    :cond_1
    sget-object v14, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v14}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v14

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v14, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    :try_start_2
    move-object v0, v14

    check-cast v0, Lokhttp3/Response;

    .line 620
    invoke-virtual {v0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    move-object/from16 p2, v14

    .line 621
    :try_start_3
    const-string v14, "Content-Type"

    move-object/from16 v17, v15

    const/4 v15, 0x2

    move-object/from16 v18, v1

    const/4 v1, 0x0

    invoke-static {v0, v14, v1, v15, v1}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    if-nez v14, :cond_2

    :try_start_4
    const-string v14, ""
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_0
    move-object/from16 v1, p2

    move-object v2, v0

    move-object v4, v7

    goto/16 :goto_24

    :cond_2
    :goto_1
    :try_start_5
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v3, 0x800

    .line 622
    invoke-virtual {v0, v3, v4}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x64

    .line 624
    invoke-static {v6, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    const/16 v14, 0x96

    invoke-static {v8, v14}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v14

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u2192 "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ["

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] CT="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-nez v4, :cond_4

    .line 627
    :try_start_6
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v1, 0x1ad

    if-ne v0, v1, :cond_3

    const-wide/16 v0, 0x1f40

    goto :goto_2

    :cond_3
    const-wide/16 v0, 0x7d0

    .line 629
    :goto_2
    invoke-virtual/range {p4 .. p4}, Lcom/gunes/tv/IframeVideoExtractor;->getPhpResolveRetryAfterMs$app_release()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    add-long/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-object v4, v7

    :goto_3
    const/4 v15, 0x0

    goto/16 :goto_22

    .line 633
    :cond_4
    :try_start_7
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 634
    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    const-string v12, "#EXTM3U"

    check-cast v12, Ljava/lang/CharSequence;

    const/4 v13, 0x0

    const/4 v14, 0x2

    const/4 v15, 0x0

    invoke-static {v6, v12, v13, v14, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    if-nez v6, :cond_6

    :try_start_8
    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    const-string v19, "#EXT-X-"

    move-object/from16 v12, v19

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v6, v12, v13, v14, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v6, :cond_5

    goto :goto_4

    :cond_5
    move v6, v13

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v6, 0x1

    .line 635
    :goto_5
    :try_start_9
    move-object v12, v3

    check-cast v12, Ljava/lang/CharSequence;

    const-string v14, "<MPD"

    check-cast v14, Ljava/lang/CharSequence;

    move-object/from16 v21, v4

    const/4 v4, 0x0

    const/4 v15, 0x2

    invoke-static {v12, v14, v13, v15, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    if-nez v12, :cond_8

    :try_start_a
    move-object v12, v3

    check-cast v12, Ljava/lang/CharSequence;

    const-string/jumbo v14, "urn:mpeg:dash"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v12, v14, v13, v15, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-eqz v12, :cond_7

    goto :goto_6

    :cond_7
    move v4, v13

    goto :goto_7

    :cond_8
    :goto_6
    const/4 v4, 0x1

    :goto_7
    if-eqz v6, :cond_9

    const/16 v12, 0x800

    .line 639
    :try_start_b
    invoke-static {v3, v12}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    const-wide/32 v11, 0x8000

    .line 641
    :try_start_c
    invoke-virtual {v0, v11, v12}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v11

    invoke-virtual {v11}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v11
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto :goto_8

    :catch_0
    move-object v11, v3

    :goto_8
    move-object/from16 v12, p4

    move v14, v4

    move-object/from16 v4, p1

    .line 642
    :try_start_d
    invoke-static {v12, v11, v5, v4, v9}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->parseSubtitlesFromHlsManifest(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object/from16 v12, p4

    goto/16 :goto_0

    :cond_9
    move-object/from16 v12, p4

    move v14, v4

    move-object/from16 v4, p1

    .line 644
    :goto_9
    :try_start_e
    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    const-string v15, "mpegurl"

    check-cast v15, Ljava/lang/CharSequence;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    move/from16 v22, v6

    const/4 v6, 0x2

    const/4 v7, 0x0

    :try_start_f
    invoke-static {v11, v15, v13, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    .line 645
    move-object v15, v1

    check-cast v15, Ljava/lang/CharSequence;

    const-string v19, "dash"

    move-object/from16 v9, v19

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v15, v9, v13, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    .line 646
    invoke-static {}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->getVIDEO_PATTERNS()Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .line 911
    instance-of v7, v6, Ljava/util/Collection;

    if-eqz v7, :cond_b

    move-object v7, v6

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_b

    :cond_a
    move/from16 v25, v9

    goto/16 :goto_c

    .line 912
    :cond_b
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 647
    move-object v15, v7

    check-cast v15, Ljava/lang/CharSequence;

    const-string v23, ".vtt"

    move-object/from16 v24, v6

    move-object/from16 v6, v23

    check-cast v6, Ljava/lang/CharSequence;

    move-object/from16 v23, v7

    move/from16 v25, v9

    const/4 v7, 0x2

    const/4 v9, 0x0

    invoke-static {v15, v6, v13, v7, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    move-object/from16 v6, v23

    check-cast v6, Ljava/lang/CharSequence;

    const-string v15, ".srt"

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v6, v15, v13, v7, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    move-object/from16 v6, v21

    check-cast v6, Ljava/lang/CharSequence;

    move-object/from16 v15, v23

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v6, v15, v13, v7, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    const/16 v6, 0xc8

    .line 653
    invoke-static {v8, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\ud83c\udfaf PHP \u2192 Video URL: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 654
    invoke-virtual {v12}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda16;

    invoke-direct {v1, v12, v8, v4}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    :goto_b
    move-object/from16 v4, p5

    goto/16 :goto_3

    :cond_c
    move-object/from16 v6, v24

    move/from16 v9, v25

    goto :goto_a

    :goto_c
    if-nez v22, :cond_31

    if-nez v14, :cond_31

    if-nez v11, :cond_31

    if-eqz v25, :cond_d

    move-object/from16 v6, p7

    const/16 v0, 0xc8

    const/4 v15, 0x0

    goto/16 :goto_21

    :cond_d
    const/4 v6, 0x1

    .line 690
    invoke-static {v8, v5, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    const-string v6, ".php"

    if-nez v5, :cond_e

    :try_start_10
    move-object/from16 v5, v21

    check-cast v5, Ljava/lang/CharSequence;

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v5, v7, v13, v14, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    const/16 v5, 0xc8

    .line 691
    invoke-static {v8, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\ud83d\udd17 PHP redirect \u2192 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    invoke-virtual {v12}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda2;

    invoke-direct {v1, v12, v8, v4}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_b

    .line 697
    :cond_e
    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v7, "{"

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v5, v7, v13, v14, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    const/16 v7, 0x12c

    if-nez v5, :cond_22

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v9, "["

    const/4 v14, 0x2

    const/4 v15, 0x0

    invoke-static {v5, v9, v13, v14, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    goto/16 :goto_18

    .line 745
    :cond_f
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const-string/jumbo v5, "text/html"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v2, v5, v13, v14, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    const-string v5, "<html"

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    invoke-static {v2, v5, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_11

    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    const-string v5, "<!doctype"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v2, v5, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_d

    .line 790
    :cond_10
    invoke-static {v3, v7}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u274c PHP resolve: video i\u00e7eri\u011fi bulunamad\u0131. CT="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " preview="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    goto/16 :goto_b

    :cond_11
    :goto_d
    const-wide/32 v1, 0x10000

    .line 746
    :try_start_11
    invoke-virtual {v0, v1, v2}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 748
    :catch_1
    :try_start_12
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?:window\\.__PLAYER__|var playerConfig|window\\.playerConfig)\\s*=\\s*(\\{.*?\\})\\s*;?"

    sget-object v2, Lkotlin/text/RegexOption;->DOT_MATCHES_ALL:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v0, v3, v13, v14, v9}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    if-eqz v0, :cond_20

    .line 750
    :try_start_13
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 751
    new-instance v1, Lorg/json/JSONObject;

    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v6, 0x1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 752
    const-string/jumbo v0, "stream"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_3

    if-nez v2, :cond_12

    goto :goto_e

    :cond_12
    const/4 v0, 0x0

    :goto_e
    const-string v2, "file"

    if-nez v0, :cond_14

    .line 753
    :try_start_14
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_13

    goto :goto_f

    :cond_13
    const/4 v0, 0x0

    .line 754
    :cond_14
    :goto_f
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_16

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    if-eqz v3, :cond_15

    goto :goto_10

    :cond_15
    move v3, v13

    goto :goto_11

    :cond_16
    :goto_10
    const/4 v3, 0x1

    :goto_11
    if-nez v3, :cond_1f

    .line 756
    :try_start_15
    const-string/jumbo v3, "subs"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_17

    const-string/jumbo v3, "tracks"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    :cond_17
    if-eqz v3, :cond_1e

    .line 758
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v1

    move v5, v13

    :goto_12
    if-ge v5, v1, :cond_1e

    .line 759
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_18

    move-object/from16 v9, v18

    goto/16 :goto_14

    .line 760
    :cond_18
    const-string/jumbo v7, "src"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_19

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_19
    move-object/from16 v9, v18

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/String;

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 761
    move-object v11, v7

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1d

    .line 762
    const-string v11, "label"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_1a

    const-string v11, "kind"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :cond_1a
    invoke-static {v11, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Ljava/lang/String;

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 763
    const-string v14, "lang"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_1b

    const-string v14, "language"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    :cond_1b
    invoke-static {v14, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/lang/String;

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 764
    invoke-static {v7, v11, v6}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->guessSubtitleLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v6

    invoke-virtual {v6}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v6}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 765
    move-object v15, v11

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_1c

    invoke-static {v11}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_1c

    goto :goto_13

    :cond_1c
    move-object v11, v6

    .line 766
    :goto_13
    invoke-virtual {v12}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v6

    new-instance v15, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda5;

    invoke-direct {v15, v12, v7, v11, v14}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v15}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1d
    :goto_14
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v18, v9

    goto/16 :goto_12

    :cond_1e
    const/4 v14, 0x2

    .line 773
    new-array v1, v14, [Lkotlin/Pair;

    move-object/from16 v2, v16

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v13

    .line 774
    invoke-static {v12, v8}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v17

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v20, 0x1

    aput-object v2, v1, v20

    .line 772
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 776
    invoke-virtual {v12}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda6;

    invoke-direct {v3, v12, v0, v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_2

    const/4 v13, 0x1

    goto :goto_15

    :catchall_2
    move-exception v0

    const/4 v13, 0x1

    goto :goto_16

    .line 780
    :cond_1f
    :goto_15
    :try_start_16
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 750
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    goto :goto_17

    :catchall_3
    move-exception v0

    :goto_16
    :try_start_17
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_20
    :goto_17
    if-nez v13, :cond_21

    const/16 v1, 0x96

    .line 783
    invoke-static {v8, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\ud83d\udd17 PHP resolve HTML sayfas\u0131 d\u00f6nd\u00fc, follow-up kuyru\u011funa al\u0131n\u0131yor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    invoke-virtual {v12}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda7;

    invoke-direct {v1, v12, v8, v4}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_21
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_b

    .line 699
    :cond_22
    :goto_18
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?:\"file\"|\"url\"|\"src\")\\s*:\\s*\"([^\"]+\\.(?:vtt|srt)(?:\\?[^\"]*)?)\""

    sget-object v5, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 700
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v0, v1, v13, v14, v9}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 914
    invoke-interface {v0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/text/MatchResult;

    .line 701
    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    const/4 v5, 0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Ljava/lang/String;

    const-string v24, "\\/"

    const-string v25, "/"

    const/16 v27, 0x4

    const/16 v28, 0x0

    const/16 v26, 0x0

    invoke-static/range {v23 .. v28}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 702
    const-string v5, "//"

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v1, v5, v13, v14, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "https:"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_23
    const/4 v5, 0x6

    const/4 v9, 0x0

    .line 703
    invoke-static {v1, v9, v9, v5, v9}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->guessSubtitleLanguage$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 704
    invoke-virtual {v12}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v9

    new-instance v11, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda3;

    invoke-direct {v11, v12, v1, v5, v8}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_19

    .line 709
    :cond_24
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\"(?:file|url|stream|src)\"\\s*:\\s*\"([^\"]+)\""

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 710
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v0, v1, v13, v14, v9}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 712
    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v5, 0x1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, Ljava/lang/String;

    const-string v24, "\\/"

    const-string v25, "/"

    const/16 v27, 0x4

    const/16 v28, 0x0

    const/16 v26, 0x0

    invoke-static/range {v23 .. v28}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 713
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 714
    invoke-static {}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->getVIDEO_PATTERNS()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 916
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_26

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_26

    :cond_25
    move v2, v13

    goto :goto_1a

    .line 917
    :cond_26
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 714
    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v7, v3, v13, v14, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    move v2, v5

    :goto_1a
    if-nez v2, :cond_29

    .line 715
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, ".php?"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v2, v3, v13, v14, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    invoke-static {v1, v6, v13, v14, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 716
    invoke-static {v12, v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->isApiStyleVideoEndpoint(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_28

    goto :goto_1b

    :cond_28
    move v6, v13

    goto :goto_1c

    :cond_29
    :goto_1b
    move v6, v5

    .line 718
    :goto_1c
    invoke-static {v12, v0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->isAdUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-static {}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->getAD_VIDEO_DOMAINS()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 919
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_2b

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2b

    :cond_2a
    const/4 v9, 0x0

    goto :goto_1d

    .line 920
    :cond_2b
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 718
    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v14, 0x2

    invoke-static {v7, v3, v13, v14, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    move v13, v5

    :goto_1d
    if-nez v13, :cond_2e

    if-nez v6, :cond_2d

    goto :goto_1e

    :cond_2d
    const/16 v5, 0xc8

    .line 721
    invoke-static {v0, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\ud83c\udfaf PHP JSON i\u00e7inden video URL \u00e7\u0131kar\u0131ld\u0131: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    invoke-virtual {v12}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v7

    move-object v2, v0

    new-instance v0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda4;

    move-object/from16 v6, p3

    move-object/from16 v5, p6

    move-object v15, v9

    move-object v3, v12

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_20

    :cond_2e
    :goto_1e
    move-object v2, v0

    move-object v15, v9

    goto :goto_1f

    :cond_2f
    move-object v2, v0

    const/4 v15, 0x0

    :goto_1f
    const/16 v1, 0x96

    .line 719
    invoke-static {v2, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\ud83d\udeab PHP JSON i\u00e7indeki URL video de\u011fil veya reklam: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto :goto_20

    :cond_30
    const/4 v15, 0x0

    .line 741
    invoke-static {v3, v7}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u274c PHP resolve: JSON i\u00e7inde video linki bulunamad\u0131. Preview="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    :goto_20
    move-object/from16 v4, p5

    goto :goto_22

    :cond_31
    const/4 v15, 0x0

    move-object/from16 v6, p7

    const/16 v0, 0xc8

    .line 662
    :goto_21
    invoke-static {v6, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\ud83c\udfaf PHP endpoint HLS/DASH i\u00e7erik d\u00f6nd\u00fc, URL\'i stream olarak kullan: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 663
    invoke-virtual/range {p4 .. p4}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v12

    new-instance v0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda1;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_5

    move-object/from16 v7, p1

    move-object/from16 v9, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v8, p6

    move v2, v11

    move/from16 v1, v22

    :try_start_18
    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda1;-><init>(ZZLcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 793
    :goto_22
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_4

    move-object/from16 v1, p2

    .line 619
    :try_start_19
    invoke-static {v1, v15}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_2
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    goto :goto_26

    :catchall_4
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_23

    :catchall_5
    move-exception v0

    move-object/from16 v1, p2

    move-object/from16 v4, p5

    goto :goto_23

    :catchall_6
    move-exception v0

    move-object/from16 v1, p2

    move-object v4, v7

    goto :goto_23

    :catchall_7
    move-exception v0

    move-object v4, v7

    move-object v1, v14

    :goto_23
    move-object v2, v0

    :goto_24
    :try_start_1a
    throw v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    :catchall_8
    move-exception v0

    :try_start_1b
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_2
    .catchall {:try_start_1b .. :try_end_1b} :catchall_a

    :catch_2
    move-exception v0

    goto :goto_25

    :catchall_9
    move-exception v0

    move-object v4, v7

    goto :goto_27

    :catch_3
    move-exception v0

    move-object v4, v7

    .line 795
    :goto_25
    :try_start_1c
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u274c PHP resolve hatas\u0131: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_a

    .line 797
    :goto_26
    invoke-virtual/range {p4 .. p4}, Lcom/gunes/tv/IframeVideoExtractor;->getResolvingPhpUrls$app_release()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    return-void

    :catchall_a
    move-exception v0

    :goto_27
    invoke-virtual/range {p4 .. p4}, Lcom/gunes/tv/IframeVideoExtractor;->getResolvingPhpUrls$app_release()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    throw v0
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$1(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 656
    const-string v0, "Referer"

    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    invoke-static {p2}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p2

    .line 655
    const-string v0, "php_resolve"

    invoke-static {p0, p1, v0, p2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->checkForVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$2(ZZLcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 665
    :cond_0
    const-string p0, ".mpd"

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, ".m3u8"

    .line 666
    :goto_1
    invoke-static {p2, p3, p0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->calculatePriority(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 667
    invoke-virtual {p2}, Lcom/gunes/tv/IframeVideoExtractor;->getResolvedPhpUrls$app_release()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 668
    invoke-virtual {p2}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 922
    instance-of p3, p1, Ljava/util/Collection;

    const/4 v0, 0x1

    if-eqz p3, :cond_2

    move-object p3, p1

    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_2

    .line 923
    :cond_2
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;

    .line 668
    invoke-virtual {p3}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, p4, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p3

    if-eqz p3, :cond_3

    return-void

    .line 669
    :cond_4
    :goto_2
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object p1

    .line 670
    const-string p3, "Referer"

    invoke-interface {p1, p3, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 671
    move-object p3, p7

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_5

    const-string p3, "Origin"

    invoke-interface {p1, p3, p7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 672
    :cond_5
    move-object p3, p8

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_6

    const-string p3, "Cookie"

    invoke-interface {p1, p3, p8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 669
    :cond_6
    invoke-static {p1}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 674
    invoke-virtual {p2}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p3

    .line 675
    new-instance p6, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;

    const-string p7, "php_hls_resolve"

    invoke-direct {p6, p4, p7, p0, p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    .line 674
    invoke-virtual {p3, p6}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    const/16 p0, 0xc8

    .line 677
    invoke-static {p5, p0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u2705 PHP HLS video eklendi: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "IframeExtractor"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    invoke-static {p2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->cancelPendingPageNavigation(Lcom/gunes/tv/IframeVideoExtractor;)V

    .line 680
    invoke-virtual {p2}, Lcom/gunes/tv/IframeVideoExtractor;->getPendingDeliveryRunnable$app_release()Ljava/lang/Runnable;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p2}, Lcom/gunes/tv/IframeVideoExtractor;->getCapturedSubtitles$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_3

    :cond_7
    const/4 v0, 0x0

    :cond_8
    :goto_3
    const-wide/16 p0, 0x320

    .line 683
    const-string p3, "php_resolved_stream"

    .line 681
    invoke-static {p2, p0, p1, p3, v0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->scheduleResultDelivery(Lcom/gunes/tv/IframeVideoExtractor;JLjava/lang/String;Z)V

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$3(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 693
    const-string v0, "Referer"

    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    invoke-static {p2}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p2

    const-string v0, "php_redirect"

    invoke-static {p0, p1, v0, p2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->checkForVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$4$0(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 705
    const-string v0, "PHP JSON Altyaz\u0131"

    invoke-static {p0, p1, p2, p3, v0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->addSubtitleIfNew(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$7(Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 723
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v0

    .line 724
    const-string v1, "Referer"

    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 725
    move-object p3, p4

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_0

    const-string p3, "Origin"

    invoke-interface {v0, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 726
    :cond_0
    move-object p3, p5

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_1

    const-string p3, "Cookie"

    invoke-interface {v0, p3, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    :cond_1
    invoke-static {v0}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p3

    .line 728
    move-object p4, p0

    check-cast p4, Ljava/lang/CharSequence;

    const-string p5, "m.php"

    check-cast p5, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p4, p5, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_2

    const-string p5, "master.m3u8"

    check-cast p5, Ljava/lang/CharSequence;

    invoke-static {p4, p5, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_2

    const/4 v7, 0x4

    const/4 v8, 0x0

    .line 729
    const-string v4, "m.php"

    const-string v5, "master.m3u8"

    const/4 v6, 0x0

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/16 p5, 0xc8

    .line 730
    invoke-static {p1, p5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p5

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\ud83c\udfaf PHP JSON m.php -> master.m3u8 t\u00fcretildi: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    const-string v4, "IframeExtractor"

    invoke-static {v4, p5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    const-string p5, "php_json_m3u8"

    invoke-static {p2, p1, p5, p3}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->checkForVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    :cond_2
    move-object v3, p1

    .line 733
    :goto_0
    const-string p1, ".php?"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p4, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, ".php"

    invoke-static {p0, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p2, p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->isApiStyleVideoEndpoint(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    .line 736
    :cond_3
    const-string p0, "php_json_resolve"

    invoke-static {p2, v3, p0, p3}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->checkForVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 734
    :cond_4
    :goto_1
    invoke-static {p2, v3}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->resolvePhpVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)V

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$8$5(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 767
    const-string v0, "Embedded HTML Player"

    invoke-static {p0, p1, p2, p3, v0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->addSubtitleIfNew(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$8$6(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1

    .line 777
    const-string v0, "php_html_player_resolved"

    invoke-static {p0, p1, v0, p2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->checkForVideoUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static final resolvePhpVideoUrl$lambda$3$1$9(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 785
    const-string v0, "Referer"

    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    invoke-static {p2}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p2

    const-string v0, "php_resolve_html"

    invoke-static {p0, p1, v0, p2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->maybeQueueFollowUpPage(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static final tryValidateCandidateWithAuth(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/util/Map;Ljava/lang/String;)Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/IframeVideoExtractor;",
            "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    .line 160
    const-string v3, "no-cache"

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "toLowerCase(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 861
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v7, "Referer"

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v6, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Ljava/util/Map$Entry;

    .line 161
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10, v7, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_0

    goto :goto_0

    :cond_1
    move-object v6, v9

    :goto_0
    check-cast v6, Ljava/util/Map$Entry;

    if-eqz v6, :cond_2

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v0, v9

    .line 162
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 163
    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getLastProxiedFrameUrl$app_release()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_3

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getDetectedPlayerIframeUrl$app_release()Ljava/lang/String;

    move-result-object v10

    .line 165
    :cond_3
    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    if-eqz v11, :cond_4

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 166
    :cond_4
    move-object v0, v10

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_6

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move-object v0, v10

    goto :goto_3

    .line 167
    :cond_6
    :goto_2
    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 168
    :cond_7
    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v0

    .line 170
    :cond_8
    :goto_3
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .line 863
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_9
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const-string v13, "Origin"

    if-eqz v12, :cond_a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v14, v12

    check-cast v14, Ljava/util/Map$Entry;

    .line 170
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14, v13, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_9

    goto :goto_4

    :cond_a
    move-object v12, v9

    :goto_4
    check-cast v12, Ljava/util/Map$Entry;

    if-eqz v12, :cond_b

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    goto :goto_5

    :cond_b
    move-object v11, v9

    .line 172
    :goto_5
    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    if-eqz v12, :cond_c

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_f

    .line 173
    :cond_c
    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_d

    invoke-static {v1, v0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_6

    .line 174
    :cond_d
    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_e

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_6

    .line 175
    :cond_e
    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 177
    :cond_f
    :goto_6
    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    const-string v14, "/"

    const/4 v15, 0x2

    const/4 v8, 0x0

    if-nez v12, :cond_10

    invoke-static {v11, v14, v8, v15, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_7

    :cond_10
    move-object v12, v11

    .line 180
    :goto_7
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    move/from16 v18, v8

    move-object/from16 v8, v17

    check-cast v8, Ljava/util/List;

    .line 865
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    .line 866
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v19

    invoke-interface/range {v19 .. v19}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_8
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    const-string v15, "Cookie"

    if-eqz v20, :cond_12

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/util/Map$Entry;

    .line 867
    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v23, v4

    move-object/from16 v4, v22

    check-cast v4, Ljava/lang/String;

    move-object/from16 v22, v5

    const/4 v5, 0x1

    .line 183
    invoke-static {v4, v15, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    if-nez v15, :cond_11

    .line 184
    const-string v15, "X-Requested-With"

    invoke-static {v4, v15, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    if-nez v15, :cond_11

    .line 185
    const-string/jumbo v15, "sec-ch-ua"

    invoke-static {v4, v15, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_11

    .line 868
    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v9, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    move-object/from16 v5, v22

    move-object/from16 v4, v23

    const/4 v15, 0x2

    goto :goto_8

    :cond_12
    move-object/from16 v23, v4

    move-object/from16 v22, v5

    .line 871
    check-cast v9, Ljava/util/Map;

    const/4 v4, 0x2

    .line 189
    new-array v5, v4, [Lkotlin/Pair;

    invoke-static {v7, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v19

    aput-object v19, v5, v18

    invoke-static {v13, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v19

    const/16 v16, 0x1

    aput-object v19, v5, v16

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v9, v5}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    const-string v4, "origin_slash_referer"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x2

    .line 191
    new-array v5, v4, [Lkotlin/Pair;

    invoke-static {v7, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v5, v18

    invoke-static {v13, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v5, v16

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v4

    invoke-static {v9, v4}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    const-string v5, "full_referer"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    move-object v4, v10

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_15

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_13

    goto/16 :goto_a

    .line 195
    :cond_13
    invoke-static {v1, v10}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 196
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15

    const/4 v5, 0x1

    invoke-static {v4, v11, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v19

    if-nez v19, :cond_15

    move-object/from16 v19, v3

    move/from16 v3, v18

    const/4 v1, 0x0

    const/4 v5, 0x2

    .line 197
    invoke-static {v4, v14, v3, v5, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_14

    move-object v1, v4

    goto :goto_9

    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_9
    move/from16 v18, v3

    .line 198
    new-array v3, v5, [Lkotlin/Pair;

    invoke-static {v7, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v18

    invoke-static {v13, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v16, 0x1

    aput-object v1, v3, v16

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v9, v1}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    const-string v3, "frame_origin_slash"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    new-array v1, v5, [Lkotlin/Pair;

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v1, v18

    invoke-static {v13, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v1, v16

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v9, v1}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    const-string v3, "frame_full_referer"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_15
    :goto_a
    move-object/from16 v19, v3

    .line 872
    :goto_b
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 873
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_16
    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 874
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v10, 0x1

    .line 204
    invoke-static {v5, v7, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v16

    if-nez v16, :cond_16

    invoke-static {v5, v13, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_16

    .line 875
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    .line 878
    :cond_17
    check-cast v1, Ljava/util/Map;

    .line 204
    const-string v3, "no_referer"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    move-object v1, v6

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_18

    const/4 v5, 0x1

    invoke-static {v6, v11, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_18

    .line 208
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    .line 209
    new-array v3, v4, [Lkotlin/Pair;

    invoke-static {v7, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v18, 0x0

    aput-object v1, v3, v18

    invoke-static {v13, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v5

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v9, v1}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    const-string v3, "candidate_domain_referer"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    :cond_18
    move-object v1, v2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_19

    const/4 v3, 0x3

    .line 213
    new-array v4, v3, [Lkotlin/Pair;

    invoke-static {v7, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v18, 0x0

    aput-object v5, v4, v18

    invoke-static {v13, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v16, 0x1

    aput-object v5, v4, v16

    invoke-static {v15, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v21, 0x2

    aput-object v5, v4, v21

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v4

    invoke-static {v9, v4}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    const-string v5, "origin_with_cookie"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    new-array v3, v3, [Lkotlin/Pair;

    invoke-static {v7, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v18, 0x0

    aput-object v0, v3, v18

    invoke-static {v13, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v16, 0x1

    aput-object v0, v3, v16

    invoke-static {v15, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v21, 0x2

    aput-object v0, v3, v21

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v9, v0}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "full_referer_with_cookie"

    invoke-static {v3, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    :cond_19
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v5, "IframeExtractor"

    const-string v8, ".m3u8"

    const-string v9, ".mpd"

    if-eqz v0, :cond_2e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 219
    :try_start_0
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v20, v1

    .line 220
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 221
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v1

    .line 222
    const-string v4, "Accept"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object/from16 v24, v3

    :try_start_2
    const-string v3, "*/*"

    invoke-virtual {v1, v4, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 223
    const-string v3, "Cache-Control"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    move-object/from16 v4, v19

    :try_start_3
    invoke-virtual {v1, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 224
    const-string v3, "Pragma"

    invoke-virtual {v1, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 225
    const-string v3, "Sec-Fetch-Site"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v19, v4

    :try_start_4
    const-string v4, "cross-site"

    invoke-virtual {v1, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 226
    const-string v3, "Sec-Fetch-Mode"

    const-string v4, "cors"

    invoke-virtual {v1, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 227
    const-string v3, "Sec-Fetch-Dest"

    const-string v4, "empty"

    invoke-virtual {v1, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 879
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v26, v3

    move-object/from16 v3, v25

    check-cast v3, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 228
    invoke-virtual {v1, v3, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-object/from16 v3, v26

    goto :goto_e

    .line 230
    :cond_1a
    sget-object v3, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v3}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v3

    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v3, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    check-cast v1, Ljava/io/Closeable;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    :try_start_5
    move-object v3, v1

    check-cast v3, Lokhttp3/Response;

    .line 231
    invoke-virtual {v3}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 232
    invoke-virtual {v3}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v25, v8

    .line 233
    const-string v8, "Content-Type"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    move-object/from16 v26, v9

    move-object/from16 v27, v12

    const/4 v9, 0x2

    const/4 v12, 0x0

    :try_start_6
    invoke-static {v3, v8, v12, v9, v12}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-nez v8, :cond_1b

    :try_start_7
    const-string v8, ""
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_f

    :catchall_0
    move-exception v0

    move-object v3, v0

    move-object/from16 v31, v14

    move-object/from16 v9, v22

    move-object/from16 v22, v11

    goto/16 :goto_1e

    :cond_1b
    :goto_f
    :try_start_8
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move-object/from16 v9, v22

    :try_start_9
    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object/from16 v22, v11

    const-wide/16 v11, 0x800

    .line 234
    :try_start_a
    invoke-virtual {v3, v11, v12}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v11

    invoke-virtual {v11}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 235
    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    const-string v28, "#EXTM3U"

    move-object/from16 v29, v3

    move-object/from16 v3, v28

    check-cast v3, Ljava/lang/CharSequence;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    move-object/from16 v28, v8

    move-object/from16 v30, v11

    move-object/from16 v31, v14

    const/4 v8, 0x2

    const/4 v11, 0x0

    const/4 v14, 0x0

    :try_start_b
    invoke-static {v12, v3, v14, v8, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    move-object/from16 v3, v30

    check-cast v3, Ljava/lang/CharSequence;

    const-string v12, "#EXT-X-"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v3, v12, v14, v8, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    move-object/from16 v3, v30

    check-cast v3, Ljava/lang/CharSequence;

    const-string v12, "#EXTINF"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v3, v12, v14, v8, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    goto :goto_10

    :cond_1c
    const/4 v3, 0x0

    goto :goto_11

    :cond_1d
    :goto_10
    const/4 v3, 0x1

    .line 236
    :goto_11
    move-object/from16 v11, v30

    check-cast v11, Ljava/lang/CharSequence;

    const-string v8, "<MPD"

    check-cast v8, Ljava/lang/CharSequence;

    move/from16 v32, v3

    const/4 v3, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v11, v8, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1f

    move-object/from16 v11, v30

    check-cast v11, Ljava/lang/CharSequence;

    const-string/jumbo v8, "urn:mpeg:dash"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v11, v8, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    if-eqz v8, :cond_1e

    goto :goto_12

    :cond_1e
    const/4 v3, 0x0

    goto :goto_13

    :cond_1f
    :goto_12
    const/4 v3, 0x1

    .line 238
    :goto_13
    const-string v8, "dash"

    const-string v11, "mpegurl"

    if-nez v32, :cond_20

    if-nez v3, :cond_20

    :try_start_c
    move-object/from16 v12, v28

    check-cast v12, Ljava/lang/CharSequence;

    move-object v14, v11

    check-cast v14, Ljava/lang/CharSequence;

    move/from16 v30, v3

    move-object/from16 v33, v8

    move-object/from16 v34, v11

    const/4 v3, 0x2

    const/4 v8, 0x0

    const/4 v11, 0x0

    invoke-static {v12, v14, v11, v3, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_21

    move-object/from16 v12, v28

    check-cast v12, Ljava/lang/CharSequence;

    move-object/from16 v14, v33

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v12, v14, v11, v3, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_21

    move-object/from16 v12, v28

    check-cast v12, Ljava/lang/CharSequence;

    const-string/jumbo v14, "video/"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v12, v14, v11, v3, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2d

    goto :goto_14

    :cond_20
    move/from16 v30, v3

    move-object/from16 v33, v8

    move-object/from16 v34, v11

    .line 239
    :cond_21
    :goto_14
    invoke-virtual/range {v29 .. v29}, Lokhttp3/Response;->code()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v8

    const/16 v11, 0x96

    invoke-static {v8, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "\u2705 Video adayi alternatif baslik ile onaylandi ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ") ["

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]: "

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v32, :cond_25

    .line 241
    move-object/from16 v8, v28

    check-cast v8, Ljava/lang/CharSequence;

    move-object/from16 v11, v34

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v8, v11, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_25

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v8, v25

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v3, v8, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    goto :goto_16

    :cond_22
    if-nez v30, :cond_24

    .line 242
    move-object/from16 v8, v28

    check-cast v8, Ljava/lang/CharSequence;

    move-object/from16 v3, v33

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v8, v3, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_24

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v5, v26

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v3, v5, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_15

    .line 243
    :cond_23
    sget-object v3, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_17

    .line 242
    :cond_24
    :goto_15
    sget-object v3, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    goto :goto_17

    .line 241
    :cond_25
    :goto_16
    sget-object v3, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 245
    :goto_17
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v5, Ljava/util/Map;

    .line 246
    invoke-interface {v0, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_27

    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_26

    goto :goto_18

    :cond_26
    const/4 v8, 0x0

    :goto_18
    if-eqz v8, :cond_27

    invoke-interface {v5, v15, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 247
    :cond_27
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_29

    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_28

    goto :goto_19

    :cond_28
    const/4 v8, 0x0

    :goto_19
    if-eqz v8, :cond_29

    invoke-interface {v5, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 248
    :cond_29
    invoke-interface {v0, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2b

    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2a

    goto :goto_1a

    :cond_2a
    const/4 v0, 0x0

    :goto_1a
    if-eqz v0, :cond_2b

    invoke-interface {v5, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 249
    :cond_2b
    new-instance v0, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;

    invoke-direct {v0, v4, v3, v5}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;-><init>(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    const/4 v14, 0x0

    .line 230
    :try_start_d
    invoke-static {v1, v14}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_1b

    :catchall_2
    move-exception v0

    move-object/from16 v22, v11

    :goto_1b
    move-object/from16 v31, v14

    goto :goto_1d

    :catchall_3
    move-exception v0

    goto :goto_1c

    :cond_2c
    move-object/from16 v27, v12

    move-object/from16 v31, v14

    move-object/from16 v9, v22

    move-object/from16 v22, v11

    .line 252
    :cond_2d
    :try_start_e
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    const/4 v14, 0x0

    .line 230
    :try_start_f
    invoke-static {v1, v14}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4

    goto :goto_20

    :catchall_4
    move-exception v0

    goto :goto_1d

    :catchall_5
    move-exception v0

    move-object/from16 v27, v12

    :goto_1c
    move-object/from16 v31, v14

    move-object/from16 v9, v22

    move-object/from16 v22, v11

    :goto_1d
    move-object v3, v0

    :goto_1e
    :try_start_10
    throw v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    :catchall_6
    move-exception v0

    :try_start_11
    invoke-static {v1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_4

    :catch_0
    move-object/from16 v19, v4

    goto :goto_1f

    :catch_1
    move-object/from16 v20, v1

    :catch_2
    move-object/from16 v24, v3

    :catch_3
    :goto_1f
    move-object/from16 v27, v12

    move-object/from16 v31, v14

    move-object/from16 v9, v22

    move-object/from16 v22, v11

    :catch_4
    :goto_20
    move-object/from16 v1, v20

    move-object/from16 v11, v22

    move-object/from16 v3, v24

    move-object/from16 v12, v27

    move-object/from16 v14, v31

    move-object/from16 v22, v9

    goto/16 :goto_d

    :cond_2e
    move-object/from16 v20, v1

    move-object/from16 v25, v8

    move-object/from16 v26, v9

    move-object/from16 v22, v11

    move-object/from16 v27, v12

    move-object/from16 v31, v14

    .line 257
    move-object/from16 v4, v23

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v8, v25

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v4, v8, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    const-string v1, "m.php"

    const-string/jumbo v8, "stream.php"

    if-nez v0, :cond_30

    move-object/from16 v9, v26

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v4, v9, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    .line 258
    const-string v0, "index-v1"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v4, v0, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string v0, "master.txt"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v4, v0, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string v0, "playlist.txt"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v4, v0, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    .line 259
    move-object v0, v8

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v4, v0, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v4, v0, v3, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto :goto_21

    :cond_2f
    const/4 v0, 0x0

    goto :goto_22

    :cond_30
    :goto_21
    const/4 v0, 0x1

    .line 260
    :goto_22
    const-string/jumbo v3, "token="

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v4, v3, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_32

    const-string/jumbo v3, "sig="

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v4, v3, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_32

    const-string/jumbo v3, "st="

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v4, v3, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_32

    const-string v3, "hash="

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v4, v3, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_23

    :cond_31
    move v3, v11

    goto :goto_24

    :cond_32
    :goto_23
    const/4 v3, 0x1

    .line 261
    :goto_24
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v4, v8, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_33

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v4, v1, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    :cond_33
    if-nez v3, :cond_34

    const/4 v1, 0x1

    goto :goto_25

    :cond_34
    const/4 v1, 0x0

    :goto_25
    if-eqz v0, :cond_45

    .line 263
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p0

    invoke-static {v3, v0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->isAdUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_45

    if-nez v1, :cond_45

    .line 264
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "network"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v0, v1, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "master_derived"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    .line 265
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string/jumbo v1, "xhr"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "hook"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    .line 266
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string/jumbo v1, "video_src"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "php"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    .line 267
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    const-string v1, "html_json_config"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getSource()Ljava/lang/String;

    move-result-object v0

    const-string v1, "js_var_scan"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 269
    :cond_35
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/16 v11, 0x96

    invoke-static {v0, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "\u26a1 Korunan video adayi ExoPlayer oturum basliklari ile hazirlaniyor: "

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    move-object/from16 v9, v26

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v4, v9, v11, v12, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    goto :goto_26

    :cond_36
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 271
    :goto_26
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v1, Ljava/util/Map;

    .line 272
    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_37

    invoke-interface {v1, v15, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    :cond_37
    invoke-virtual {v3}, Lcom/gunes/tv/IframeVideoExtractor;->getLastProxiedFrameUrl$app_release()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_38

    invoke-virtual {v3}, Lcom/gunes/tv/IframeVideoExtractor;->getDetectedPlayerIframeUrl$app_release()Ljava/lang/String;

    move-result-object v2

    .line 275
    :cond_38
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_3b

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_39

    goto :goto_27

    :cond_39
    move-object/from16 v11, v22

    const/4 v5, 0x1

    invoke-static {v6, v11, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_3c

    .line 276
    invoke-static {v3, v2}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 277
    move-object v8, v5

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3a

    move-object/from16 v8, v31

    const/4 v9, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v5, v8, v9, v12, v14}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3a

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_28

    :cond_3a
    move-object v12, v2

    goto :goto_28

    :cond_3b
    :goto_27
    move-object/from16 v11, v22

    .line 279
    :cond_3c
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Ljava/lang/String;

    goto :goto_28

    :cond_3d
    move-object/from16 v12, v27

    :goto_28
    if-eqz v4, :cond_3f

    .line 283
    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3e

    goto :goto_29

    :cond_3e
    const/4 v5, 0x1

    invoke-static {v6, v11, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_3f

    invoke-static {v3, v2}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->extractDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_2a

    .line 284
    :cond_3f
    :goto_29
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/lang/String;

    .line 287
    :cond_40
    :goto_2a
    move-object v2, v12

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_42

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_41

    goto :goto_2b

    :cond_41
    invoke-interface {v1, v7, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    :cond_42
    :goto_2b
    move-object v2, v11

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_44

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_43

    goto :goto_2c

    :cond_43
    invoke-interface {v1, v13, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    :cond_44
    :goto_2c
    new-instance v2, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0, v1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;-><init>(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)V

    return-object v2

    :cond_45
    const/16 v17, 0x0

    return-object v17
.end method

.method private static final validateHlsReferencedAudio(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/lang/String;Ljava/util/Map;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/IframeVideoExtractor;",
            "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 488
    const-string v0, "IframeExtractor"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object p2

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda10;-><init>()V

    .line 489
    invoke-static {p2, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p2

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda11;-><init>()V

    .line 493
    invoke-static {p2, v1}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p2

    .line 494
    new-instance v1, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;)V

    invoke-static {p2, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p0

    new-instance p1, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda13;

    invoke-direct {p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda13;-><init>()V

    .line 495
    invoke-static {p0, p1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p0

    .line 496
    invoke-static {p0}, Lkotlin/sequences/SequencesKt;->distinct(Lkotlin/sequences/Sequence;)Lkotlin/sequences/Sequence;

    move-result-object p0

    const/4 p1, 0x2

    .line 497
    invoke-static {p0, p1}, Lkotlin/sequences/SequencesKt;->take(Lkotlin/sequences/Sequence;I)Lkotlin/sequences/Sequence;

    move-result-object p0

    .line 498
    invoke-static {p0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object p0

    .line 500
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    return p2

    .line 502
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 v1, 0x0

    .line 504
    :try_start_0
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 505
    invoke-virtual {v2, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 506
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v2

    .line 507
    const-string v3, "Accept"

    const-string v4, "*/*"

    invoke-virtual {v2, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 508
    const-string v3, "Cache-Control"

    const-string v4, "no-cache"

    invoke-virtual {v2, v3, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 890
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 511
    invoke-virtual {v2, v5, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_1

    .line 514
    :cond_1
    sget-object v3, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v3}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v3

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v3, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v2

    invoke-interface {v2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v2

    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v3, v2

    check-cast v3, Lokhttp3/Response;

    .line 515
    invoke-virtual {v3}, Lokhttp3/Response;->code()I

    move-result v4

    const/16 v5, 0x1ad

    const/16 v6, 0xb4

    const/4 v7, 0x0

    if-ne v4, v5, :cond_2

    .line 516
    invoke-static {p1, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "HLS master audio gecici olarak dogrulanamadi [http_429]: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 514
    :goto_2
    :try_start_2
    invoke-static {v2, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return v1

    .line 519
    :cond_2
    :try_start_3
    invoke-virtual {v3}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    if-nez v4, :cond_3

    .line 520
    invoke-virtual {v3}, Lokhttp3/Response;->code()I

    move-result p0

    invoke-static {p1, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "HLS master audio dogrulanamadi [http_"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]: "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 523
    :cond_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 514
    :try_start_4
    invoke-static {v2, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto/16 :goto_0

    :catchall_0
    move-exception p0

    :try_start_5
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-static {v2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception p0

    .line 525
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "HLS master audio dogrulama hatasi: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_4
    return p2
.end method

.method private static final validateHlsReferencedAudio$lambda$0(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "line"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 490
    check-cast p0, Ljava/lang/CharSequence;

    const-string v0, "#EXT-X-MEDIA"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 491
    const-string v0, "TYPE=AUDIO"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final validateHlsReferencedAudio$lambda$1(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "line"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 493
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "URI=\"([^\"]+)\""

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, p0, v1, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    return-object v3
.end method

.method private static final validateHlsReferencedAudio$lambda$2(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "rawUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 494
    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->normalizeCandidateUrlAgainst(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final validateHlsReferencedAudio$lambda$3(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 495
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static final validateVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;)Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;
    .locals 33

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "invalid_dash_body"

    const-string v3, "invalid_hls_body"

    const-string v4, "html_or_script"

    const-string v5, "http_"

    const-string v6, "no-cache"

    const-string v7, "playlist.txt"

    const-string v8, "master.txt"

    const-string v9, ".m3u8"

    const-string v10, ".mpd"

    const-string v11, "IframeExtractor"

    const-string v12, "<this>"

    invoke-static {v1, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v12, "candidate"

    invoke-static {v2, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 311
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->getWebCookiesForCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 312
    move-object v13, v12

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    const-string v15, "Cookie"

    if-nez v14, :cond_0

    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v14

    invoke-interface {v14, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_0

    .line 313
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v14

    invoke-static {v15, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v16

    move-object/from16 v17, v7

    invoke-static/range {v16 .. v16}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v7

    invoke-static {v14, v7}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v7

    goto :goto_0

    :cond_0
    move-object/from16 v17, v7

    .line 315
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v7

    .line 317
    :goto_0
    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getCurrentPageUrl$app_release()Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_1

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getIframeUrl$app_release()Ljava/lang/String;

    move-result-object v14

    :cond_1
    check-cast v14, Ljava/lang/String;

    invoke-static {v1, v14, v7}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->buildNavigationHeaders(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v7

    .line 318
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v16, v8

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v14, "toLowerCase(...)"

    invoke-static {v8, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 320
    invoke-static {v1, v8}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isAtvSecureVideoTokenEndpoint(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v18

    move-object/from16 v19, v8

    const/4 v8, 0x0

    if-eqz v18, :cond_2

    .line 321
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "atv_secure_token_endpoint"

    invoke-static {v1, v0, v2}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :cond_2
    move-object/from16 v18, v8

    .line 324
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isUnsignedAtvDaionManifestUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 325
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "atv_unsigned_manifest"

    invoke-static {v1, v0, v2}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    return-object v18

    .line 330
    :cond_3
    :try_start_0
    new-instance v8, Lokhttp3/Request$Builder;

    invoke-direct {v8}, Lokhttp3/Request$Builder;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    move-object/from16 v21, v9

    .line 331
    :try_start_1
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v8

    .line 332
    invoke-virtual {v8}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v8

    .line 333
    const-string v9, "Accept"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5

    move-object/from16 v22, v10

    :try_start_2
    const-string v10, "*/*"

    invoke-virtual {v8, v9, v10}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v8

    .line 334
    const-string v9, "Cache-Control"

    invoke-virtual {v8, v9, v6}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v8

    .line 335
    const-string v9, "Pragma"

    invoke-virtual {v8, v9, v6}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v6

    .line 336
    const-string v8, "Sec-Fetch-Site"

    const-string v9, "cross-site"

    invoke-virtual {v6, v8, v9}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v6

    .line 337
    const-string v8, "Sec-Fetch-Mode"

    const-string v9, "cors"

    invoke-virtual {v6, v8, v9}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v6

    .line 338
    const-string v8, "Sec-Fetch-Dest"

    const-string v9, "empty"

    invoke-virtual {v6, v8, v9}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v6

    .line 882
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    if-eqz v9, :cond_7

    :try_start_3
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    move-object/from16 v23, v8

    .line 341
    const-string v8, "X-Requested-With"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-object/from16 v24, v13

    const/4 v13, 0x1

    :try_start_4
    invoke-static {v10, v8, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_5

    .line 342
    const-string/jumbo v8, "sec-ch-ua"

    invoke-static {v10, v8, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_4

    move-object v8, v9

    check-cast v8, Ljava/lang/CharSequence;

    const-string v20, "Android WebView"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move-object/from16 v25, v15

    :try_start_5
    move-object/from16 v15, v20

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v8, v15, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_2

    :cond_4
    move-object/from16 v25, v15

    .line 344
    :goto_2
    invoke-virtual {v6, v10, v9}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_3

    :cond_5
    move-object/from16 v25, v15

    :cond_6
    :goto_3
    move-object/from16 v8, v23

    move-object/from16 v13, v24

    move-object/from16 v15, v25

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v24, v13

    :goto_4
    move-object/from16 v25, v15

    goto/16 :goto_16

    :cond_7
    move-object/from16 v24, v13

    move-object/from16 v25, v15

    .line 348
    sget-object v8, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v8}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v8

    invoke-virtual {v6}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v6

    invoke-virtual {v8, v6}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v6

    invoke-interface {v6}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v6

    check-cast v6, Ljava/io/Closeable;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    :try_start_6
    move-object v8, v6

    check-cast v8, Lokhttp3/Response;

    .line 349
    invoke-virtual {v8}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v9

    invoke-virtual {v9}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v9

    invoke-virtual {v9}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v9

    .line 350
    const-string v10, "Content-Type"

    move-object/from16 v15, v18

    const/4 v13, 0x2

    invoke-static {v8, v10, v15, v13, v15}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-nez v10, :cond_8

    :try_start_7
    const-string v10, ""
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v4, v0

    move-object/from16 v3, v25

    goto/16 :goto_15

    :cond_8
    :goto_5
    :try_start_8
    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v13, v3

    move-object v15, v4

    const-wide/16 v3, 0x800

    .line 351
    invoke-virtual {v8, v3, v4}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v9

    move-object/from16 v23, v10

    const-wide/32 v9, 0x8000

    .line 352
    invoke-virtual {v8, v9, v10}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v9

    invoke-virtual {v9}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 353
    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 355
    invoke-virtual {v8}, Lokhttp3/Response;->isSuccessful()Z

    move-result v26
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-nez v26, :cond_d

    .line 356
    :try_start_9
    invoke-virtual {v8}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v3, 0x1ad

    if-ne v0, v3, :cond_9

    .line 357
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0xb4

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Video adayi gecici olarak dogrulanamadi [http_429]: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v15, 0x0

    goto :goto_7

    .line 360
    :cond_9
    invoke-virtual {v8}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v3, 0x193

    if-eq v0, v3, :cond_a

    invoke-virtual {v8}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v3, 0x191

    if-ne v0, v3, :cond_b

    .line 361
    :cond_a
    invoke-static {v1, v2, v7, v12}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->tryValidateCandidateWithAuth(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/util/Map;Ljava/lang/String;)Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-eqz v0, :cond_b

    const/4 v15, 0x0

    .line 348
    :try_start_a
    invoke-static {v6, v15}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    return-object v0

    .line 366
    :cond_b
    :try_start_b
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8}, Lokhttp3/Response;->code()I

    move-result v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v3}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x1

    invoke-static {v4, v0, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    .line 368
    invoke-virtual {v8}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v4, v0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :cond_c
    :goto_6
    const/4 v15, 0x0

    .line 348
    :goto_7
    :try_start_c
    invoke-static {v6, v15}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    return-object v15

    .line 374
    :cond_d
    :try_start_d
    move-object/from16 v5, v23

    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v26, "text/html"

    move-object/from16 v27, v3

    move-object/from16 v3, v26

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v26, v8

    move-object/from16 v28, v13

    move-object/from16 v29, v15

    const/4 v8, 0x2

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-static {v5, v3, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    if-nez v3, :cond_f

    .line 375
    :try_start_e
    const-string v3, "<!doctype html"

    invoke-static {v10, v3, v13, v8, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 376
    const-string v3, "<html"

    invoke-static {v10, v3, v13, v8, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 377
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "<body"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 378
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "http 403"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 379
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "forbidden"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 380
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "access denied"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    if-eqz v3, :cond_e

    goto :goto_8

    :cond_e
    const/4 v3, 0x0

    goto :goto_9

    :cond_f
    :goto_8
    const/4 v3, 0x1

    .line 383
    :goto_9
    :try_start_f
    const-string v5, "(function(){"

    const/4 v8, 0x2

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-static {v10, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    if-nez v5, :cond_11

    .line 384
    :try_start_10
    const-string v5, "(()=>"

    invoke-static {v10, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    .line 385
    move-object v5, v10

    check-cast v5, Ljava/lang/CharSequence;

    const-string v18, "popup_enabled"

    move/from16 v30, v3

    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v5, v3, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    .line 386
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "bar_enabled"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    .line 387
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "limited-time deal"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    .line 388
    check-cast v10, Ljava/lang/CharSequence;

    const-string v3, "claim your discount"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v10, v3, v13, v8, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    if-eqz v3, :cond_10

    goto :goto_a

    :cond_10
    const/4 v3, 0x0

    goto :goto_b

    :cond_11
    move/from16 v30, v3

    :cond_12
    :goto_a
    const/4 v3, 0x1

    .line 390
    :goto_b
    :try_start_11
    move-object/from16 v8, v19

    check-cast v8, Ljava/lang/CharSequence;

    move-object/from16 v5, v21

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v10, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v8, v5, v10, v13, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    .line 391
    move-object/from16 v8, v19

    check-cast v8, Ljava/lang/CharSequence;

    move/from16 v19, v3

    move-object/from16 v3, v22

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v8, v3, v10, v13, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    .line 393
    move-object/from16 v8, v27

    check-cast v8, Ljava/lang/CharSequence;

    const-string v18, "#EXTM3U"

    move/from16 v31, v3

    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v8, v3, v10, v13, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    if-nez v3, :cond_14

    .line 394
    :try_start_12
    move-object/from16 v3, v27

    check-cast v3, Ljava/lang/CharSequence;

    const-string v8, "#EXT-X-"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v3, v8, v10, v13, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    .line 395
    move-object/from16 v3, v27

    check-cast v3, Ljava/lang/CharSequence;

    const-string v8, "#EXTINF"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v3, v8, v10, v13, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    if-eqz v3, :cond_13

    goto :goto_c

    :cond_13
    const/4 v3, 0x0

    goto :goto_d

    :cond_14
    :goto_c
    const/4 v3, 0x1

    .line 397
    :goto_d
    :try_start_13
    move-object/from16 v8, v27

    check-cast v8, Ljava/lang/CharSequence;

    const-string v10, "<MPD"

    check-cast v10, Ljava/lang/CharSequence;

    move/from16 v32, v3

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v8, v10, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    if-nez v8, :cond_16

    :try_start_14
    move-object/from16 v8, v27

    check-cast v8, Ljava/lang/CharSequence;

    const-string/jumbo v10, "urn:mpeg:dash"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_15

    goto :goto_e

    :cond_15
    const/4 v3, 0x0

    goto :goto_f

    :cond_16
    :goto_e
    const/4 v3, 0x1

    :goto_f
    if-nez v30, :cond_17

    if-eqz v19, :cond_18

    :cond_17
    if-nez v32, :cond_18

    if-nez v3, :cond_18

    .line 400
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v15, v29

    invoke-static {v1, v0, v15}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x1

    invoke-static {v4, v0, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    .line 402
    invoke-static {v1, v4, v15}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    goto/16 :goto_6

    .line 407
    :cond_18
    const-string v8, "mpegurl"

    if-eqz v5, :cond_19

    if-nez v32, :cond_19

    :try_start_15
    move-object/from16 v10, v23

    check-cast v10, Ljava/lang/CharSequence;

    move-object v5, v8

    check-cast v5, Ljava/lang/CharSequence;

    move/from16 v19, v3

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v10, v5, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1a

    .line 408
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v13, v28

    invoke-static {v1, v0, v13}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-static {v4, v0, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    .line 410
    invoke-static {v1, v4, v13}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    goto/16 :goto_6

    :cond_19
    move/from16 v19, v3

    .line 415
    :cond_1a
    const-string v3, "dash"

    if-eqz v31, :cond_1b

    if-nez v19, :cond_1b

    :try_start_16
    move-object/from16 v10, v23

    check-cast v10, Ljava/lang/CharSequence;

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    move-object/from16 v27, v3

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v10, v5, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1c

    .line 416
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v3

    const/4 v13, 0x1

    invoke-static {v4, v3, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_c

    .line 418
    invoke-static {v1, v4, v0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_1b
    move-object/from16 v27, v3

    :cond_1c
    if-eqz v32, :cond_1d

    .line 423
    invoke-static {v1, v9}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->hasHlsReferencedAudio(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 424
    invoke-static {v1, v2, v9, v7}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->validateHlsReferencedAudio(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 426
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x96

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u26a0\ufe0f HLS master audio do\u011frulamas\u0131 ba\u015far\u0131s\u0131z oldu, ancak video ak\u0131\u015f\u0131 yine de kabul ediliyor: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_0

    .line 432
    :cond_1d
    :try_start_17
    invoke-virtual/range {v26 .. v26}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x96

    invoke-static {v3, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "\u2705 Video adayi dogrulandi ["

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "] "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 430
    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_2

    if-nez v32, :cond_21

    .line 435
    :try_start_18
    move-object/from16 v10, v23

    check-cast v10, Ljava/lang/CharSequence;

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v10, v8, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    move-object/from16 v9, v21

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v0, v9, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 436
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    move-object/from16 v8, v16

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v0, v8, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    move-object/from16 v7, v17

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v0, v7, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 437
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "/hls/"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v0, v3, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, ".txt"

    invoke-static {v0, v3, v15, v13, v5}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_11

    :cond_1e
    if-nez v19, :cond_20

    .line 438
    move-object/from16 v10, v23

    check-cast v10, Ljava/lang/CharSequence;

    move-object/from16 v3, v27

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v10, v3, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    move-object/from16 v10, v22

    check-cast v10, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v0, v10, v15, v13, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_10

    .line 439
    :cond_1f
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_12

    .line 438
    :cond_20
    :goto_10
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_0

    goto :goto_12

    .line 437
    :cond_21
    :goto_11
    :try_start_19
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 442
    :goto_12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Validated video candidate format: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    move-object v3, v12

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_2

    if-nez v3, :cond_22

    move-object/from16 v3, v25

    :try_start_1a
    invoke-static {v3, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v5

    goto :goto_13

    :cond_22
    move-object/from16 v3, v25

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    .line 444
    :goto_13
    new-instance v7, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;

    invoke-direct {v7, v4, v0, v5}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;-><init>(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    const/4 v15, 0x0

    .line 348
    :try_start_1b
    invoke-static {v6, v15}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_2

    return-object v7

    :catchall_1
    move-exception v0

    goto :goto_14

    :catchall_2
    move-exception v0

    move-object/from16 v3, v25

    :goto_14
    move-object v4, v0

    :goto_15
    :try_start_1c
    throw v4
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_1d
    invoke-static {v6, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_2

    :catch_2
    move-exception v0

    goto :goto_19

    :catch_3
    move-exception v0

    :goto_16
    move-object/from16 v3, v25

    goto :goto_19

    :catch_4
    move-exception v0

    goto :goto_18

    :catch_5
    move-exception v0

    goto :goto_17

    :catch_6
    move-exception v0

    move-object/from16 v21, v9

    :goto_17
    move-object/from16 v22, v10

    :goto_18
    move-object/from16 v24, v13

    move-object v3, v15

    .line 447
    :goto_19
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 448
    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v9, v21

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v4, v9, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    move-object/from16 v10, v22

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v4, v10, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    .line 449
    const-string v6, "index-v1"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    move-object/from16 v8, v16

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v4, v8, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    move-object/from16 v7, v17

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v4, v7, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    .line 450
    const-string/jumbo v6, "stream.php"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    const-string v6, "m.php"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2c

    .line 451
    :cond_23
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->isAdUrl(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2c

    .line 452
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v1

    const/16 v5, 0x96

    invoke-static {v1, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u26a1 Video adayi dogrulama istisnasi ["

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "], gercek video akisi dogrudan kabul ediliyor: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    move-object/from16 v10, v22

    check-cast v10, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v13, 0x2

    const/4 v15, 0x0

    invoke-static {v4, v10, v15, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    goto :goto_1a

    :cond_24
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 454
    :goto_1a
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v1, Ljava/util/Map;

    .line 455
    invoke-static/range {v24 .. v24}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_25

    invoke-interface {v1, v3, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    :cond_25
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 884
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "Referer"

    if-eqz v4, :cond_27

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object v4, v15

    check-cast v4, Ljava/util/Map$Entry;

    .line 456
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v13, 0x1

    invoke-static {v4, v5, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_1b

    :cond_27
    const/4 v15, 0x0

    :goto_1b
    check-cast v15, Ljava/util/Map$Entry;

    if-eqz v15, :cond_28

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_28

    .line 457
    invoke-interface {v1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 456
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 459
    :cond_28
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getHeaders()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 886
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_29
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "Origin"

    if-eqz v4, :cond_2a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/util/Map$Entry;

    .line 459
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v13, 0x1

    invoke-static {v6, v5, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_29

    move-object v8, v4

    goto :goto_1c

    :cond_2a
    const/4 v8, 0x0

    :goto_1c
    check-cast v8, Ljava/util/Map$Entry;

    if-eqz v8, :cond_2b

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_2b

    .line 460
    invoke-interface {v1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 459
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 462
    :cond_2b
    new-instance v3, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;

    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2, v0, v1}, Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;-><init>(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)V

    return-object v3

    .line 464
    :cond_2c
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "exception_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->rejectVideoCandidate(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v18, 0x0

    return-object v18
.end method
