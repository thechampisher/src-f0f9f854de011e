.class public final Lcom/gunes/tv/IframeVideoExtractorAutomationKt;
.super Ljava/lang/Object;
.source "IframeVideoExtractorAutomation.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIframeVideoExtractorAutomation.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IframeVideoExtractorAutomation.kt\ncom/gunes/tv/IframeVideoExtractorAutomationKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,970:1\n1761#2,3:971\n1761#2,3:974\n1761#2,3:977\n1#3:980\n*S KotlinDebug\n*F\n+ 1 IframeVideoExtractorAutomation.kt\ncom/gunes/tv/IframeVideoExtractorAutomationKt\n*L\n15#1:971,3\n43#1:974,3\n48#1:977,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u001a\u0016\u0010\u0002\u001a\u00020\u0003*\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0001H\u0000\u001a\u0016\u0010\u0006\u001a\u00020\u0003*\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0001H\u0000\u001a\u0016\u0010\u0007\u001a\u00020\u0003*\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0001H\u0000\u001a \u0010\u0008\u001a\u00020\t*\u00020\u00042\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u0000\u001a\u0016\u0010\r\u001a\u00020\t*\u00020\u00042\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0000\u001a\u0014\u0010\u000e\u001a\u00020\t*\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "TAG",
        "",
        "isTargetedGatePage",
        "",
        "Lcom/gunes/tv/IframeVideoExtractor;",
        "url",
        "isTargetedBootstrapPage",
        "isPassiveExtractionDomain",
        "runTargetedGateAutomation",
        "",
        "view",
        "Landroid/webkit/WebView;",
        "pageUrl",
        "runAdAndPlayerAutomation",
        "dispatchTrustedNativeTap",
        "rawPayload",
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
.method public static synthetic $r8$lambda$8STcdlj9juV5roHHoQrXtMnqgd8(Lcom/gunes/tv/IframeVideoExtractor;FFFFLjava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/IframeVideoExtractorAutomationKt;->dispatchTrustedNativeTap$lambda$2(Lcom/gunes/tv/IframeVideoExtractor;FFFFLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gURM7clX32XQN4G8KToeQ9y9DsE(Lcom/gunes/tv/IframeVideoExtractor;JJFFLandroid/webkit/WebView;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/IframeVideoExtractorAutomationKt;->dispatchTrustedNativeTap$lambda$2$2$0(Lcom/gunes/tv/IframeVideoExtractor;JJFFLandroid/webkit/WebView;)V

    return-void
.end method

.method public static final dispatchTrustedNativeTap(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)V
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "rawPayload"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 911
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const-string/jumbo p1, "|"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 912
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 913
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v6

    const/4 v0, 0x1

    .line 914
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v7

    const/4 v0, 0x2

    .line 915
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_4

    move-object v2, v0

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    const/4 v4, 0x0

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v4

    :goto_0
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v2, 0x3

    .line 916
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    if-eqz v2, :cond_4

    move-object v5, v2

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    cmpl-float v3, v5, v3

    if-lez v3, :cond_2

    move-object v4, v2

    :cond_2
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 917
    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_3

    const-string p1, ""

    :cond_3
    move-object v8, p1

    .line 919
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object p1

    new-instance v2, Lcom/gunes/tv/IframeVideoExtractorAutomationKt$$ExternalSyntheticLambda0;

    move-object v3, p0

    move v4, v0

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/IframeVideoExtractorAutomationKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/IframeVideoExtractor;FFFFLjava/lang/String;)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    return-void
.end method

.method private static final dispatchTrustedNativeTap$lambda$2(Lcom/gunes/tv/IframeVideoExtractor;FFFFLjava/lang/String;)V
    .locals 17

    .line 920
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/IframeVideoExtractor;->getWebView$app_release()Landroid/webkit/WebView;

    move-result-object v8

    if-nez v8, :cond_0

    goto :goto_0

    .line 921
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 923
    :cond_1
    invoke-virtual {v8}, Landroid/webkit/WebView;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    goto :goto_2

    :cond_3
    move/from16 v0, p1

    .line 924
    :goto_2
    invoke-virtual {v8}, Landroid/webkit/WebView;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_4

    move-object v2, v1

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    goto :goto_3

    :cond_5
    move/from16 v1, p2

    .line 927
    :goto_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const/4 v4, 0x5

    int-to-long v4, v4

    rem-long/2addr v2, v4

    const/4 v6, 0x2

    int-to-long v6, v6

    sub-long/2addr v2, v6

    long-to-float v2, v2

    .line 928
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    const/4 v3, 0x7

    int-to-long v11, v3

    div-long/2addr v9, v11

    rem-long/2addr v9, v4

    sub-long/2addr v9, v6

    long-to-float v3, v9

    div-float v4, p3, p1

    mul-float/2addr v4, v0

    add-float/2addr v4, v2

    const/high16 v2, 0x40800000    # 4.0f

    sub-float/2addr v0, v2

    .line 930
    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v0

    invoke-static {v4, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v14

    div-float v0, p4, p2

    mul-float/2addr v0, v1

    add-float/2addr v0, v3

    sub-float/2addr v1, v2

    .line 931
    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v1

    invoke-static {v0, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v15

    .line 933
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 934
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const/16 v4, 0x23

    int-to-long v4, v4

    rem-long/2addr v0, v4

    const-wide/16 v4, 0x0

    invoke-static {v0, v1, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    const-wide/16 v4, 0x2a

    add-long/2addr v4, v0

    .line 936
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-wide v11, v2

    move-wide v9, v2

    .line 937
    invoke-static/range {v9 .. v16}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 945
    invoke-virtual {v8, v0}, Landroid/webkit/WebView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 946
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 948
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v9

    new-instance v0, Lcom/gunes/tv/IframeVideoExtractorAutomationKt$$ExternalSyntheticLambda1;

    move-object/from16 v1, p0

    move v6, v14

    move v7, v15

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/IframeVideoExtractorAutomationKt$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/IframeVideoExtractor;JJFFLandroid/webkit/WebView;)V

    invoke-virtual {v9, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 966
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 936
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final dispatchTrustedNativeTap$lambda$2$2$0(Lcom/gunes/tv/IframeVideoExtractor;JJFFLandroid/webkit/WebView;)V
    .locals 8

    .line 949
    :try_start_0
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    add-long v2, p1, p3

    const/4 v4, 0x1

    const/4 v7, 0x0

    move-wide v0, p1

    move v5, p5

    move v6, p6

    .line 950
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p0

    .line 958
    invoke-virtual {p7, p0}, Landroid/webkit/WebView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 959
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 960
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 949
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static final isPassiveExtractionDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_3

    .line 47
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    invoke-static {}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->getPASSIVE_EXTRACTION_DOMAINS()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 977
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return p0

    .line 978
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 48
    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v2, v1, p0, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    :cond_3
    :goto_0
    return p0
.end method

.method public static final isTargetedBootstrapPage(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z
    .locals 17

    move-object/from16 v0, p1

    const-string v1, "<this>"

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 37
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v3, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    invoke-static/range {p0 .. p1}, Lcom/gunes/tv/IframeVideoExtractorAutomationKt;->isPassiveExtractionDomain(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 42
    :cond_1
    const-string v15, "/dizi/"

    const-string v16, "/film/"

    const-string v4, "canli-yayin"

    const-string v5, "/canli"

    const-string v6, "/live"

    const-string v7, "live/"

    const-string v8, "/watch"

    const-string v9, "/player"

    const-string v10, "/video"

    const-string v11, "/embed"

    const-string/jumbo v12, "stream"

    const-string v13, "broadcast"

    const-string v14, "dizipal"

    filled-new-array/range {v4 .. v16}, [Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 974
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_2

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    .line 975
    :cond_2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 43
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v4, v2, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_4
    :goto_0
    return v1
.end method

.method public static final isTargetedGatePage(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_8

    .line 14
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 15
    :cond_0
    invoke-static {}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->getNON_VIDEO_EXTENSIONS()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 971
    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 972
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 15
    invoke-static {p1, v1, p0, v3, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "?"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v4, v1, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_3
    return p0

    .line 16
    :cond_4
    :goto_0
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "/assets/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 17
    const-string v0, "/static/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 18
    const-string v0, "/images/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 19
    const-string v0, "/img/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 20
    const-string v0, "/fonts/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 21
    const-string v0, "/css/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 22
    const-string v0, "/js/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 24
    :cond_5
    const-string v0, "dplayer"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 25
    const-string v0, "dizipal"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 26
    const-string v0, "iframe.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 27
    const-string v0, "ag2m4"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 28
    const-string v0, "gate.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 29
    const-string v0, "/gate"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 30
    const-string v0, "/embed"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 31
    const-string v0, "/player/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 32
    const-string v0, "player.php"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 33
    const-string v0, "player.html"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, p0, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    :cond_6
    return p0

    :cond_7
    :goto_1
    const/4 p0, 0x1

    :cond_8
    :goto_2
    return p0
.end method

.method public static final runAdAndPlayerAutomation(Lcom/gunes/tv/IframeVideoExtractor;Landroid/webkit/WebView;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 560
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->buildViewportExpansionHelpersJs(Lcom/gunes/tv/IframeVideoExtractor;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n            (function() {\n                function normalizeText(value) {\n                    return (value || \'\')\n                        .toLowerCase()\n                        .replace(/[\u00e7]/g, \'c\')\n                        .replace(/[\u011f]/g, \'g\')\n                        .replace(/[\u0131]/g, \'i\')\n                        .replace(/[\u00f6]/g, \'o\')\n                        .replace(/[\u015f]/g, \'s\')\n                        .replace(/[\u00fc]/g, \'u\')\n                        .trim();\n                }\n                "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n\n                function isVisible(el) {\n                    if (!el) return false;\n                    var style = window.getComputedStyle(el);\n                    if (!style || style.display === \'none\' || style.visibility === \'hidden\' || style.opacity === \'0\') {\n                        return false;\n                    }\n                    var rect = el.getBoundingClientRect();\n                    return rect.width > 3 && rect.height > 3;\n                }\n\n                function clickElement(el, reason) {\n                    if (!el || !isVisible(el)) return false;\n                    try {\n                        var shouldExpand =\n                            reason.indexOf(\'player-host:\') === 0 ||\n                            reason.indexOf(\'surface:\') === 0 ||\n                            reason.indexOf(\'video\') === 0;\n\n                        if (shouldExpand) {\n                            expandElementTree(el, reason);\n                        }\n                        try {\n                            el.scrollIntoView({ block: \'center\', inline: \'center\', behavior: \'instant\' });\n                        } catch (e) {}\n                        try {\n                            var r = el.getBoundingClientRect();\n                            var cx = Math.round(r.left + (r.width / 2));\n                            var cy = Math.round(r.top + (r.height / 2));\n                            var vw = Math.round(window.innerWidth || 1280);\n                            var vh = Math.round(window.innerHeight || 720);\n                            if (cx > 0 && cy > 0 && cx <= vw && cy <= vh) {\n                                console.log(\'gunes_trusted_tap:\' + cx + \'|\' + cy + \'|\' + vw + \'|\' + vh + \'|\' + reason);\n                            }\n                        } catch (te) {}\n                        el.click();\n                        el.dispatchEvent(new MouseEvent(\'click\', { view: window, bubbles: true, cancelable: true }));\n                        var nestedMedia = shouldExpand ? findNestedMediaNode(el) : null;\n                        if (nestedMedia) {\n                            expandElementTree(nestedMedia, reason + \':nested\');\n                        }\n                        console.log(\'auto_action:\' + reason);\n                        return true;\n                    } catch (e) {\n                        return false;\n                    }\n                }\n\n                function removeBlockingLayers() {\n                    var removed = 0;\n                    var nodes = document.querySelectorAll(\'div, section, aside, dialog\');\n                    nodes.forEach(function(el) {\n                        try {\n                            if (el.querySelector(\'video\') || el.querySelector(\'iframe\')) return;\n                            if (el.getAttribute(\'data-video-extractor-expanded\') === \'1\' || (el.closest && el.closest(\'[data-video-extractor-expanded=\"1\"]\'))) return;\n                            var elId = (el.id || \'\').toLowerCase();\n                            var elCls = (el.className || \'\').toLowerCase();\n                            if (elId.indexOf(\'player\') >= 0 || elCls.indexOf(\'player\') >= 0 || elId.indexOf(\'video\') >= 0 || elCls.indexOf(\'video\') >= 0) return;\n                            var style = window.getComputedStyle(el);\n                            var zIndex = parseInt(style.zIndex || \'0\', 10) || 0;\n                            var isFixed = style.position === \'fixed\' || style.position === \'absolute\';\n                            var rect = el.getBoundingClientRect();\n                            if (isFixed && zIndex >= 1000 && rect.width >= window.innerWidth * 0.35 && rect.height >= window.innerHeight * 0.15) {\n                                el.remove();\n                                removed++;\n                            }\n                        } catch (e) {}\n                    });\n                    return removed;\n                }\n\n                function isAnyVideoPlaying() {\n                    try {\n                        var videos = document.querySelectorAll(\'video\');\n                        for (var i = 0; i < videos.length; i++) {\n                            var v = videos[i];\n                            if (v && !v.paused && v.currentTime > 0) return true;\n                        }\n                    } catch (e) {}\n                    try {\n                        var iframes = document.querySelectorAll(\'iframe\');\n                        for (var j = 0; j < iframes.length; j++) {\n                            try {\n                                var doc = iframes[j].contentDocument || iframes[j].contentWindow.document;\n                                if (doc) {\n                                    var ivideos = doc.querySelectorAll(\'video\');\n                                    for (var k = 0; k < ivideos.length; k++) {\n                                        var iv = ivideos[k];\n                                        if (iv && !iv.paused && iv.currentTime > 0) return true;\n                                    }\n                                }\n                            } catch (fe) {}\n                        }\n                    } catch (e) {}\n                    return false;\n                }\n\n                var seenActionKeys = {};\n\n                function clickActionButtons() {\n                    var scope = (function() {\n                        var best = pickLargestViewportMedia();\n                        return best && best.el ? (findViewportRoot(best.el) || best.el) : null;\n                    })();\n                    if (!scope) return false;\n\n                    var selectors = [\n                        \'button\', \'[role=\"button\"]\', \'input[type=\"button\"]\', \'input[type=\"submit\"]\',\n                        \'a[href=\"#\"]\', \'a[href=\"javascript:void(0)\"]\', \'a[role=\"button\"]\',\n                        \'[class*=\"skip\"]\', \'[id*=\"skip\"]\',\n                        \'[class*=\"close\"]\', \'[id*=\"close\"]\',\n                        \'[class*=\"dismiss\"]\', \'[class*=\"continue\"]\',\n                        \'[class*=\"play\"]\', \'[class*=\"start\"]\',\n                        \'[class*=\"next\"]\', \'[class*=\"proceed\"]\',\n                        \'[aria-label]\', \'[title]\'\n                    ];\n\n                    var clicked = false;\n                    var textRegex = /(skip|close|dismiss|continue|resume|play|start|proceed|later|gec|kapat|atla|devam|oynat|tamam|ok)/i;\n                    var ignoreRegex = /(logo|menu|header|navbar|navigation|player-logo|brand|home|telegram|channel list|season|episode|series|movie|dizi|film)/i;\n\n                    function intersectsScope(rect, scopeRect) {\n                        return !(rect.right < scopeRect.left ||\n                            rect.left > scopeRect.right ||\n                            rect.bottom < scopeRect.top ||\n                            rect.top > scopeRect.bottom);\n                    }\n\n                    selectors.forEach(function(selector) {\n                        try {\n                            document.querySelectorAll(selector).forEach(function(el) {\n                                if (!isVisible(el)) return;\n                                if (el === scope) return;\n                                if (el.getAttribute(\'data-action-clicked\') === \'1\') return;\n\n                                var rect = el.getBoundingClientRect();\n                                var scopeRect = scope.getBoundingClientRect();\n                                if (!intersectsScope(rect, scopeRect)) return;\n                                if (rect.width > window.innerWidth * 0.9 && rect.height > window.innerHeight * 0.6) return;\n\n                                var tagName = (el.tagName || \'\').toLowerCase();\n                                if (tagName === \'a\') {\n                                    var href = (el.getAttribute(\'href\') || \'\').trim().toLowerCase();\n                                    if (href && href !== \'#\' && !href.startsWith(\'javascript:\')) return;\n                                }\n\n                                var descriptor = [\n                                    normalizeText(el.innerText),\n                                    normalizeText(el.textContent),\n                                    normalizeText(el.getAttribute(\'aria-label\')),\n                                    normalizeText(el.getAttribute(\'title\')),\n                                    normalizeText(el.id),\n                                    normalizeText(el.className)\n                                ].join(\' \');\n\n                                if (ignoreRegex.test(descriptor)) return;\n                                if (!textRegex.test(descriptor)) return;\n                                if (!/\\b(skip|close|dismiss|continue|resume|play|start|proceed|later|gec|kapat|atla|devam|oynat|tamam|ok)\\b/i.test(descriptor)) return;\n\n                                var key = selector + \':\' + descriptor + \':\' + Math.round(rect.left) + \':\' + Math.round(rect.top);\n                                if (seenActionKeys[key]) return;\n                                seenActionKeys[key] = true;\n                                el.setAttribute(\'data-action-clicked\', \'1\');\n\n                                clicked = clickElement(el, \'button:\' + descriptor.substring(0, 40)) || clicked;\n                            });\n                        } catch (e) {}\n                    });\n\n                    return clicked;\n                }\n\n                function clickLikelyPlayerHosts() {\n                    if (isAnyVideoPlaying()) return false;\n\n                    var selectors = [\n                        \'#live\',\n                        \'[id*=\"live\"]\',\n                        \'[class*=\"broadcast\"]\',\n                        \'[id*=\"broadcast\"]\',\n                        \'[id*=\"player\"]\',\n                        \'[class*=\"player\"]\',\n                        \'[data-player]\',\n                        \'[data-video]\',\n                        \'video\'\n                    ];\n\n                    var best = null;\n\n                    selectors.forEach(function(selector, index) {\n                        try {\n                            document.querySelectorAll(selector).forEach(function(el) {\n                                if (!isVisible(el)) return;\n                                if (el.getAttribute(\'data-player-host-clicked\') === \'1\') return;\n\n                                var rect = el.getBoundingClientRect();\n                                if (rect.width < window.innerWidth * 0.35 || rect.height < 48) return;\n                                if (rect.top > window.innerHeight * 0.92 || rect.bottom < window.innerHeight * 0.08) return;\n\n                                var descriptor = normalizeText(\n                                    (el.id || \'\') + \' \' +\n                                    (el.className || \'\') + \' \' +\n                                    (el.innerText || \'\')\n                                );\n\n                                var score =\n                                    (index * 10_000) +\n                                    Math.abs((rect.left + rect.width / 2) - (window.innerWidth / 2)) +\n                                    Math.abs((rect.top + rect.height / 2) - (window.innerHeight * 0.45));\n\n                                if (!best || score < best.score) {\n                                    best = {\n                                        el: el,\n                                        reason: selector + \':\' + descriptor.substring(0, 32),\n                                        score: score\n                                    };\n                                }\n                            });\n                        } catch (e) {}\n                    });\n\n                    if (!best) return false;\n\n                    best.el.setAttribute(\'data-player-host-clicked\', \'1\');\n                    expandElementTree(best.el, \'player-host:\' + best.reason);\n                    return clickElement(best.el, \'player-host:\' + best.reason);\n                }\n\n                function clickCornerCloseButtons() {\n                    var points = [\n                        [window.innerWidth - 24, 24],\n                        [window.innerWidth - 40, 40],\n                        [window.innerWidth - 60, 24],\n                        [window.innerWidth / 2, window.innerHeight / 2]\n                    ];\n                    var clicked = false;\n\n                    points.forEach(function(point) {\n                        try {\n                            var elements = document.elementsFromPoint(point[0], point[1]);\n                            elements.forEach(function(el) {\n                                if (!isVisible(el)) return;\n                                if (el.getAttribute(\'data-corner-close-clicked\') === \'1\') return;\n                                var tagName = (el.tagName || \'\').toLowerCase();\n                                if (tagName === \'html\' || tagName === \'body\' || tagName === \'iframe\' || tagName === \'pre\') return;\n                                var rect = el.getBoundingClientRect();\n                                var descriptor = normalizeText((el.innerText || \'\') + \' \' + (el.className || \'\') + \' \' + (el.id || \'\'));\n                                var small = rect.width <= 80 && rect.height <= 80;\n                                var closeLike =\n                                    descriptor.indexOf(\'close\') >= 0 ||\n                                    descriptor.indexOf(\'kapat\') >= 0 ||\n                                    descriptor === \'x\' ||\n                                    descriptor === \'\u00d7\';\n                                if (small && closeLike) {\n                                    el.setAttribute(\'data-corner-close-clicked\', \'1\');\n                                    clicked = clickElement(el, \'corner-close\') || clicked;\n                                }\n                            });\n                        } catch (e) {}\n                    });\n\n                    return clicked;\n                }\n\n                function pokeVideo() {\n                    var video = document.querySelector(\'video\');\n                    if (!video) return false;\n\n                    try {\n                        expandElementTree(video, \'video\');\n                        video.muted = false;\n                        video.volume = 1.0;\n                        video.removeAttribute(\'muted\');\n                        var playPromise = video.play();\n                        if (playPromise && playPromise.catch) {\n                            playPromise.catch(function() {\n                                try {\n                                    video.muted = true;\n                                    var p2 = video.play();\n                                    if (p2 && p2.then) {\n                                        p2.then(function() {\n                                            setTimeout(function() {\n                                                try { video.muted = false; video.volume = 1.0; video.removeAttribute(\'muted\'); } catch(e){}\n                                            }, 400);\n                                        }).catch(function(){});\n                                    }\n                                } catch(e){}\n                            });\n                        }\n                    } catch (e) {}\n\n                    return true;\n                }\n\n                function expandLikelyPlayerSurface() {\n                    var best = pickLargestViewportMedia();\n                    if (!best || !best.el) return false;\n\n                    expandElementTree(best.el, \'surface:\' + best.reason);\n                    return true;\n                }\n\n                function runCycle() {\n                    removeBlockingLayers();\n                    var expanded = expandLikelyPlayerSurface();\n                    if (isAnyVideoPlaying()) {\n                        return true;\n                    }\n                    var videoStarted = pokeVideo();\n                    var hostTaken = clickLikelyPlayerHosts();\n                    var actionTaken = clickActionButtons();\n                    var closeTaken = clickCornerCloseButtons();\n                    return expanded || videoStarted || hostTaken || actionTaken || closeTaken;\n                }\n\n                if (window.__videoExtractorAutoPilot) {\n                    window.__videoExtractorAutoPilot();\n                    return;\n                }\n\n                window.__videoExtractorAutoPilot = function() {\n                    var attempts = 0;\n                    var maxAttempts = 120;\n\n                    runCycle();\n\n                    var interval = setInterval(function() {\n                        attempts++;\n                        runCycle();\n                        if (attempts >= maxAttempts) {\n                            clearInterval(interval);\n                        }\n                    }, 750);\n                };\n\n                window.__videoExtractorAutoPilot();\n            })();\n        "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 898
    invoke-static {p0}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 546
    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method public static final runTargetedGateAutomation(Lcom/gunes/tv/IframeVideoExtractor;Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 52
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_1

    const-string v1, ""

    .line 55
    :cond_1
    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "atv.com.tr"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v1, v2, v3, v4, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string/jumbo v2, "tmgrup.com.tr"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    if-eqz p1, :cond_3

    .line 73
    const-string v1, "(function() {\n    try {\n        var container = document.getElementById(\"tmdvpcontainer\");\n        if (container && typeof tmdPlayer !== \'undefined\' && container.children.length === 0) {\n            container.innerHTML = tmdPlayer;\n            console.log(\"\ud83c\udfac ATV tmdPlayer enjekte edildi!\");\n        }\n        var fGen = document.getElementsByClassName(\"fGeneral\")[0];\n        if (fGen) {\n            fGen.scrollIntoView();\n        }\n        var badPopups = document.querySelectorAll(\'.detayPops, .adPop, .maskPop, #adPop, #detayPops, #modalShowcasePop\');\n        badPopups.forEach(function(el) { el.remove(); });\n    } catch(e) {}\n})();"

    .line 56
    invoke-virtual {p1, v1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 78
    :cond_3
    invoke-static {p0, p2}, Lcom/gunes/tv/IframeVideoExtractorAutomationKt;->isTargetedGatePage(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result v1

    .line 79
    invoke-static {p0, p2}, Lcom/gunes/tv/IframeVideoExtractorAutomationKt;->isTargetedBootstrapPage(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)Z

    move-result p2

    if-nez v1, :cond_4

    if-nez p2, :cond_4

    goto :goto_2

    :cond_4
    if-eqz p1, :cond_5

    .line 82
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->buildAutoPlayBypassJs(Lcom/gunes/tv/IframeVideoExtractor;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_5
    if-eqz v1, :cond_6

    .line 84
    const-string p2, "gate"

    goto :goto_1

    :cond_6
    const-string p2, "bootstrap"

    :goto_1
    if-eqz p1, :cond_7

    .line 97
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->buildViewportExpansionHelpersJs(Lcom/gunes/tv/IframeVideoExtractor;)Ljava/lang/String;

    move-result-object p0

    .line 539
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n            (function(mode) {\n                if (window.__videoExtractorGateAutoPilotInstalled) {\n                    if (typeof window.__videoExtractorRunGateTick === \'function\') {\n                        window.__videoExtractorRunGateTick();\n                    }\n                    return;\n                }\n\n                window.__videoExtractorGateAutoPilotInstalled = true;\n                "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n\n                function isVisible(el) {\n                    if (!el) return false;\n                    var style = window.getComputedStyle(el);\n                    if (!style || style.display === \'none\' || style.visibility === \'hidden\' || style.opacity === \'0\') {\n                        return false;\n                    }\n                    var rect = el.getBoundingClientRect();\n                    return rect.width > 3 && rect.height > 3;\n                }\n\n                function describe(el) {\n                    if (!el) return \'null\';\n                    return [\n                        (el.tagName || \'\').toLowerCase(),\n                        el.id ? (\'#\' + el.id) : \'\',\n                        el.className ? (\'.\' + String(el.className).replace(/\\s+/g, \'.\')) : \'\',\n                        (el.innerText || el.textContent || \'\').trim().substring(0, 60)\n                    ].join(\'\');\n                }\n\n                function getRectCenterDistance(rect) {\n                    var centerX = window.innerWidth / 2;\n                    var centerY = window.innerHeight / 2;\n                    var rectCenterX = rect.left + (rect.width / 2);\n                    var rectCenterY = rect.top + (rect.height / 2);\n                    var dx = rectCenterX - centerX;\n                    var dy = rectCenterY - centerY;\n                    return Math.sqrt(dx * dx + dy * dy);\n                }\n\n                function containsViewportCenter(rect) {\n                    var centerX = window.innerWidth / 2;\n                    var centerY = window.innerHeight / 2;\n                    return centerX >= rect.left && centerX <= rect.right && centerY >= rect.top && centerY <= rect.bottom;\n                }\n\n                function isCenterish(rect) {\n                    var distance = getRectCenterDistance(rect);\n                    return containsViewportCenter(rect) || distance <= Math.min(window.innerWidth, window.innerHeight) * 0.22;\n                }\n\n                function isAdVideo(v) {\n                    if (!v) return false;\n                    try {\n                        var src = (v.currentSrc || v.src || \'\').toLowerCase();\n                        var id = (v.id || \'\').toLowerCase();\n                        var cls = (v.className || \'\').toLowerCase();\n                        if (id.indexOf(\'ad\') >= 0 || id.indexOf(\'preroll\') >= 0) return true;\n                        if (cls.indexOf(\'ad\') >= 0 || cls.indexOf(\'preroll\') >= 0) return true;\n                        if (src.indexOf(\'lups1\') >= 0 || src.indexOf(\'kralbet\') >= 0 || src.indexOf(\'marsbet\') >= 0 || src.indexOf(\'statbest\') >= 0 || src.indexOf(\'malker\') >= 0 || src.indexOf(\'xpartner\') >= 0) return true;\n                        if (v.closest && (v.closest(\'#custom_preroll_ad\') || v.closest(\'[id*=\"preroll\"]\') || v.closest(\'[class*=\"preroll\"]\') || v.closest(\'.malker\') || v.closest(\'[class*=\"malker\"]\') || v.closest(\'a[href*=\"t2m.co\"]\') || v.closest(\'a[href*=\"zltgir\"]\'))) return true;\n                        if (v.hasAttribute(\'loop\') && v.hasAttribute(\'muted\') && v.hasAttribute(\'autoplay\')) {\n                            var rect = v.getBoundingClientRect();\n                            if (rect.width < 400 && rect.height < 250) return true;\n                        }\n                    } catch (e) {}\n                    return false;\n                }\n\n                function playerSeemsReady() {\n                    try {\n                        var videos = document.querySelectorAll(\'video\');\n                        for (var i = 0; i < videos.length; i++) {\n                            var video = videos[i];\n                            if (isAdVideo(video)) continue;\n                            if ((video.currentSrc && video.currentSrc.length > 0 && !video.paused && video.currentTime > 0) ||\n                                (video.src && video.src.length > 0 && !video.paused && video.currentTime > 0) ||\n                                (video.readyState >= 2 && !video.paused && video.currentTime > 0)) {\n                                return true;\n                            }\n                        }\n\n                        if (window.jwplayer && typeof window.jwplayer === \'function\') {\n                            var jw = window.jwplayer();\n                            if (jw && typeof jw.getState === \'function\') {\n                                var st = jw.getState();\n                                if (st === \'playing\' || st === \'buffering\') return true;\n                            }\n                        }\n                    } catch (e) {}\n\n                    return false;\n                }\n\n                function dispatchClick(el, reason) {\n                    if (!el || !isVisible(el)) return false;\n\n                    try {\n                        if (mode === \'bootstrap\') {\n                            expandElementTree(el, \'gate:\' + reason);\n                        }\n\n                        // 0. Native Trusted Touch (event.isTrusted === true) koordinat sinyali\n                        try {\n                            var r = el.getBoundingClientRect();\n                            var cx = Math.round(r.left + (r.width / 2));\n                            var cy = Math.round(r.top + (r.height / 2));\n                            var vw = Math.round(window.innerWidth || 1280);\n                            var vh = Math.round(window.innerHeight || 720);\n                            if (cx > 0 && cy > 0 && cx <= vw && cy <= vh) {\n                                console.log(\'gunes_trusted_tap:\' + cx + \'|\' + cy + \'|\' + vw + \'|\' + vh + \'|\' + reason);\n                            }\n                        } catch (te) {}\n\n                        // 1. Standart Click\n                        el.click();\n\n                        // 2. Mouse Events\n                        [\'mouseover\', \'mousedown\', \'mouseup\', \'click\'].forEach(function(eventType) {\n                            var event = new MouseEvent(eventType, {\n                                bubbles: true,\n                                cancelable: true,\n                                view: window,\n                                clientX: el.getBoundingClientRect().left + el.offsetWidth / 2,\n                                clientY: el.getBoundingClientRect().top + el.offsetHeight / 2\n                            });\n                            el.dispatchEvent(event);\n                        });\n\n                        // 3. Touch Events (Mobil cihazlar i\u00e7in)\n                        if (window.TouchEvent) {\n                            [\'touchstart\', \'touchend\'].forEach(function(eventType) {\n                                var touch = new Touch({\n                                    identifier: Date.now(),\n                                    target: el,\n                                    clientX: el.getBoundingClientRect().left + el.offsetWidth / 2,\n                                    clientY: el.getBoundingClientRect().top + el.offsetHeight / 2,\n                                    radiusX: 2.5,\n                                    radiusY: 2.5,\n                                    rotationAngle: 10,\n                                    force: 0.5\n                                });\n                                var touchEvent = new TouchEvent(eventType, {\n                                    cancelable: true,\n                                    bubbles: true,\n                                    touches: [touch],\n                                    targetTouches: [touch],\n                                    changedTouches: [touch]\n                                });\n                                el.dispatchEvent(touchEvent);\n                            });\n                        }\n\n                        // 4. JWPlayer \u00d6zel Tetikleme\n                        if (window.jwplayer && typeof window.jwplayer === \'function\') {\n                            try {\n                                var jw = window.jwplayer();\n                                if (jw && typeof jw.play === \'function\') {\n                                    jw.play();\n                                }\n                            } catch (jwe) {}\n                        }\n\n                        // 5. Video.js \u00d6zel Tetikleme\n                        if (window.videojs && typeof window.videojs === \'function\') {\n                            try {\n                                var players = window.videojs.players;\n                                if (players) {\n                                    Object.keys(players).forEach(function(key) {\n                                        var p = players[key];\n                                        if (p && typeof p.play === \'function\') {\n                                            p.play();\n                                        }\n                                    });\n                                }\n                            } catch (vje) {}\n                        }\n\n                        // 5.1 DPlayer \u00d6zel Tetikleme\n                        if (window.dp) {\n                            try {\n                                if (typeof window.dp.play === \'function\') {\n                                    window.dp.play();\n                                }\n                                if (window.dp.video && typeof window.dp.video.play === \'function\') {\n                                    window.dp.video.play();\n                                }\n                            } catch (dpe) {}\n                        }\n\n                        // 6. \u0130\u00e7indeki veya yak\u0131n\u0131ndaki video elementini oynat (reklam olmayan, ses a\u00e7\u0131k)\n                        var video = el.querySelector(\'video\') || (el.parentElement && el.parentElement.querySelector(\'video\')) || document.querySelector(\'video\');\n                        if (video && !isAdVideo(video)) {\n                            try {\n                                video.muted = false;\n                                video.volume = 1.0;\n                                video.removeAttribute(\'muted\');\n                                var vp = video.play();\n                                if (vp && vp.catch) {\n                                    vp.catch(function() {\n                                        try {\n                                            video.muted = true;\n                                            var vp2 = video.play();\n                                            if (vp2 && vp2.then) {\n                                                vp2.then(function() {\n                                                    setTimeout(function() {\n                                                        try { video.muted = false; video.volume = 1.0; video.removeAttribute(\'muted\'); } catch(e){}\n                                                    }, 400);\n                                                }).catch(function(){});\n                                            }\n                                        } catch(e){}\n                                    });\n                                }\n                            } catch (ve) {}\n                        }\n\n                        console.log(\'gate_click:\' + reason + \':\' + describe(el));\n                        return true;\n                    } catch (e) {\n                        console.log(\'gate_state:click_error:\' + reason + \':\' + e.message);\n                        return false;\n                    }\n                }\n\n                function collectCandidates() {\n                    var results = [];\n                    var seen = [];\n\n                    function pushCandidate(el, reason, weight) {\n                        if (!el || seen.indexOf(el) >= 0 || !isVisible(el)) return;\n\n                        var tag = (el.tagName || \'\').toLowerCase();\n                        if (tag === \'body\' || tag === \'html\') return;\n\n                        var elText = (el.innerText || el.textContent || \'\').toLowerCase();\n                        var elHref = (el.getAttribute(\'href\') || \'\').toLowerCase();\n                        var elTarget = (el.getAttribute(\'data-bs-target\') || el.getAttribute(\'data-target\') || \'\').toLowerCase();\n                        if (elText.indexOf(\'fragman\') >= 0 || elText.indexOf(\'trailer\') >= 0 || elTarget.indexOf(\'fragman\') >= 0 || elHref.indexOf(\'fragman\') >= 0) return;\n                        if (el.closest && (el.closest(\'#fragmanModal\') || el.closest(\'[id*=\"fragman\"]\') || el.closest(\'[class*=\"fragman\"]\'))) return;\n\n                        // \u00c7oklu buton bar\u0131, sunucu/kanal se\u00e7ici veya navigasyon kapsay\u0131c\u0131lar\u0131n\u0131 t\u0131klama listesinden hari\u00e7 tut\n                        if (el.querySelectorAll && el.querySelectorAll(\'button, a\').length >= 3) return;\n                        var elCls = (el.className || \'\').toLowerCase();\n                        var elId = (el.id || \'\').toLowerCase();\n                        if ((elCls.indexOf(\'actions\') >= 0 || elCls.indexOf(\'tabs\') >= 0 || elCls.indexOf(\'nav\') >= 0 ||\n                             elId.indexOf(\'actions\') >= 0 || elId.indexOf(\'tabs\') >= 0 || elId.indexOf(\'nav\') >= 0) &&\n                            el.querySelectorAll && el.querySelectorAll(\'button, a\').length >= 1) return;\n\n                        var rect = el.getBoundingClientRect();\n                        if (rect.width < 18 || rect.height < 18) return;\n                        if (rect.width > window.innerWidth * 0.97 && rect.height > window.innerHeight * 0.97) return;\n\n                        var relaxedLargeTarget = mode === \'bootstrap\' &&\n                            rect.width >= window.innerWidth * 0.45 &&\n                            rect.height >= 48 &&\n                            rect.top < window.innerHeight * 0.92 &&\n                            rect.bottom > window.innerHeight * 0.08;\n\n                        if (!relaxedLargeTarget && !isCenterish(rect)) return;\n\n                        seen.push(el);\n\n                        var distanceScore = Math.round(getRectCenterDistance(rect));\n                        var idealArea = 82 * 82;\n                        var area = Math.round(rect.width * rect.height);\n                        var areaPenalty = Math.min(Math.abs(area - idealArea), 8000);\n\n                        results.push({\n                            el: el,\n                            reason: reason,\n                            score: (weight * 10_000) + distanceScore + areaPenalty\n                        });\n                    }\n\n                    var selectorGroups = mode === \'gate\'\n                        ? [\n                            [\'.before-player\', 1],\n                            [\'.play-that-video\', 1],\n                            [\'.play-icon\', 1],\n                            [\'.hdmv-play-container\', 2],\n                            [\'.video-parts a.active\', 2],\n                            [\'.video-parts a\', 3],\n                            [\'#custom_preroll_playbtn\', 1],\n                            [\'#custom_preroll_skip\', 2],\n                            [\'#custom_preroll_ad\', 3],\n                            [\'.removePlayer\', 4],\n                            [\'.alertCenter\', 5],\n                            [\'#mPlayerFd\', 6],\n                            [\'#adContentWrapper\', 7],\n                            [\'[class*=\"play-pre\"]\', 8],\n                            [\'[class*=\"removePlayer\"]\', 9],\n                            [\'[class*=\"alertCenter\"]\', 10],\n                            [\'.play-btn\', 11],\n                            [\'.play\', 12],\n                            [\'.jw-display-icon-container\', 13],\n                            [\'.jw-icon-display\', 14],\n                            [\'.vjs-big-play-button\', 15],\n                            [\'.dplayer-play-icon\', 16],\n                            [\'.dplayer-mobile-play\', 16],\n                            [\'.dplayer-video-wrap\', 16],\n                            [\'#Player\', 16],\n                            [\'.plyr__control--overlaid\', 17],\n                            [\'[data-plyr=\"play\"]\', 18],\n                            [\'button[class*=\"play\"]\', 19],\n                            [\'div[class*=\"play\"]\', 20],\n                            [\'[id*=\"play\"]\', 21],\n                            [\'svg\', 22],\n                            [\'i\', 23]\n                        ]\n                        : [\n                            [\'.before-player\', 1],\n                            [\'#live\', 1],\n                            [\'[id*=\"live\"]\', 2],\n                            [\'[class*=\"broadcast\"]\', 3],\n                            [\'[id*=\"broadcast\"]\', 4],\n                            [\'[id*=\"player\"]\', 5],\n                            [\'[class*=\"player\"]\', 6],\n                            [\'[data-player]\', 7],\n                            [\'[data-video]\', 8],\n                            [\'[data-video_url]\', 9],\n                            [\'[onclick*=\"play\"]\', 10],\n                            [\'[onclick*=\"start\"]\', 11],\n                            [\'video\', 12],\n                            [\'iframe[src*=\"player\"]\', 13],\n                            [\'iframe[src*=\"video\"]\', 14],\n                            [\'iframe[data-src]\', 15]\n                        ];\n\n                    selectorGroups.forEach(function(entry) {\n                        try {\n                            document.querySelectorAll(entry[0]).forEach(function(el) {\n                                pushCandidate(el, \'selector:\' + entry[0], entry[1]);\n                            });\n                        } catch (e) {}\n                    });\n\n                    var probePoints = mode === \'gate\'\n                        ? [\n                            [window.innerWidth / 2, window.innerHeight / 2],\n                            [window.innerWidth / 2, window.innerHeight / 2 - 44],\n                            [window.innerWidth / 2, window.innerHeight / 2 + 44],\n                            [window.innerWidth / 2 - 44, window.innerHeight / 2],\n                            [window.innerWidth / 2 + 44, window.innerHeight / 2]\n                        ]\n                        : [\n                            [window.innerWidth / 2, window.innerHeight * 0.38],\n                            [window.innerWidth / 2, window.innerHeight * 0.46],\n                            [window.innerWidth / 2, window.innerHeight * 0.54],\n                            [window.innerWidth * 0.35, window.innerHeight * 0.46],\n                            [window.innerWidth * 0.65, window.innerHeight * 0.46]\n                        ];\n\n                    probePoints.forEach(function(point, index) {\n                        try {\n                            document.elementsFromPoint(point[0], point[1]).forEach(function(el) {\n                                var descriptor = ((el.id || \'\') + \' \' + (el.className || \'\') + \' \' + (el.innerText || \'\')).toLowerCase();\n                                if (mode === \'bootstrap\' && descriptor && !/(live|broadcast|player|video|play|start|watch)/.test(descriptor)) {\n                                    return;\n                                }\n                                pushCandidate(el, \'probe:\' + index, 20 + index);\n                            });\n                        } catch (e) {}\n                    });\n\n                    results.sort(function(a, b) { return a.score - b.score; });\n                    return results;\n                }\n\n                function runTick() {\n                    // ag2m4 / playerjs initPlayer tetikle\n                    try {\n                        if (typeof window.initPlayer === \'function\') {\n                            window.initPlayer();\n                        }\n                    } catch(e) {}\n\n                    if (playerSeemsReady()) {\n                        console.log(\'gate_state:player_ready\');\n                        return \'ready\';\n                    }\n\n                    var now = Date.now();\n                    if (window.__videoExtractorGateLastClickAt && (now - window.__videoExtractorGateLastClickAt) < 1500) {\n                        return \'cooldown\';\n                    }\n\n                    var candidates = collectCandidates();\n                    if (!candidates.length) {\n                        var v = document.querySelector(\'video\');\n                        if (v && !isAdVideo(v)) {\n                            try {\n                                v.muted = false;\n                                v.volume = 1.0;\n                                v.removeAttribute(\'muted\');\n                                var vp = v.play();\n                                if (vp && vp.catch) {\n                                    vp.catch(function() {\n                                        try {\n                                            v.muted = true;\n                                            var vp2 = v.play();\n                                            if (vp2 && vp2.then) {\n                                                vp2.then(function() {\n                                                    setTimeout(function() {\n                                                        try { v.muted = false; v.volume = 1.0; v.removeAttribute(\'muted\'); } catch(e){}\n                                                    }, 400);\n                                                }).catch(function(){});\n                                            }\n                                        } catch(e){}\n                                    });\n                                }\n                            } catch(e) {}\n                        }\n                        try { if (window.jwplayer && typeof window.jwplayer === \'function\') window.jwplayer().play(); } catch(e){}\n                        try { if (window.dp && typeof window.dp.play === \'function\') window.dp.play(); } catch(e){}\n                        console.log(\'gate_state:no_candidate\');\n                        return \'none\';\n                    }\n\n                    var chosen = candidates[0];\n                    console.log(\'gate_state:candidate:\' + chosen.reason + \':\' + describe(chosen.el));\n                    var clicked = dispatchClick(chosen.el, chosen.reason);\n                    if (clicked) {\n                        window.__videoExtractorGateLastClickAt = now;\n                        return \'clicked\';\n                    }\n\n                    return \'idle\';\n                }\n\n                window.__videoExtractorRunGateTick = runTick;\n\n                if (window.__videoExtractorGateInterval) {\n                    clearInterval(window.__videoExtractorGateInterval);\n                }\n\n                window.__videoExtractorGateAttempts = 0;\n                runTick();\n\n                window.__videoExtractorGateInterval = setInterval(function() {\n                    window.__videoExtractorGateAttempts++;\n\n                    var state = runTick();\n                    if (state === \'ready\' || window.__videoExtractorGateAttempts >= 24) {\n                        if (state !== \'ready\') {\n                            console.log(\'gate_state:stopped:max_attempts\');\n                        }\n                        clearInterval(window.__videoExtractorGateInterval);\n                        window.__videoExtractorGateInterval = null;\n                    }\n                }, 650);\n            })(\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\');\n        "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 540
    invoke-static {p0}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 86
    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_7
    :goto_2
    return-void
.end method
