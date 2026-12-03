.class public final Lcom/gunes/tv/IframeVideoExtractor;
.super Ljava/lang/Object;
.source "IframeVideoExtractor.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;,
        Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;,
        Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;,
        Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;,
        Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIframeVideoExtractor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IframeVideoExtractor.kt\ncom/gunes/tv/IframeVideoExtractor\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,452:1\n1761#2,3:453\n2746#2,3:456\n295#2,2:466\n488#3,7:459\n1#4:468\n*S KotlinDebug\n*F\n+ 1 IframeVideoExtractor.kt\ncom/gunes/tv/IframeVideoExtractor\n*L\n173#1:453,3\n181#1:456,3\n301#1:466,2\n297#1:459,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b8\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\r\n\u0002\u0010$\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u00081\n\u0002\u0010 \n\u0002\u0008!\u0008\u0007\u0018\u00002\u00020\u0001:\n\u00c5\u0001\u00c6\u0001\u00c7\u0001\u00c8\u0001\u00c9\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J_\u0010\u00ae\u0001\u001a\u0002012\u0006\u0010@\u001a\u0002072\u0015\u0008\u0002\u0010\u00af\u0001\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070I2\t\u0008\u0002\u0010\u00b0\u0001\u001a\u00020;2\u0017\u0008\u0002\u0010\u00b1\u0001\u001a\u0010\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u000201\u0018\u00010/2\u0013\u0010\u00b2\u0001\u001a\u000e\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u0002010/J-\u0010\u00b3\u0001\u001a\u0002012\u0007\u0010\u00b4\u0001\u001a\u0002072\u0013\u0010\u00b5\u0001\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070IH\u0000\u00a2\u0006\u0003\u0008\u00b6\u0001J-\u0010\u00b7\u0001\u001a\u0002012\u0007\u0010\u00b4\u0001\u001a\u0002072\u0013\u0010\u00b8\u0001\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070IH\u0000\u00a2\u0006\u0003\u0008\u00b9\u0001J\u0018\u0010\u00ba\u0001\u001a\u0002012\u0007\u0010\u00bb\u0001\u001a\u000200H\u0000\u00a2\u0006\u0003\u0008\u00bc\u0001J\u0007\u0010\u00bd\u0001\u001a\u000201J\u000f\u0010\u00be\u0001\u001a\u000201H\u0000\u00a2\u0006\u0003\u0008\u00bf\u0001J\u000f\u0010\u00c0\u0001\u001a\u000201H\u0000\u00a2\u0006\u0003\u0008\u00c1\u0001J\u000f\u0010\u00c2\u0001\u001a\u000201H\u0000\u00a2\u0006\u0003\u0008\u00c3\u0001J\u0007\u0010\u00c4\u0001\u001a\u000201R\u0014\u0010\u0002\u001a\u00020\u0003X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0014\u0010\u0004\u001a\u00020\u0005X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001c\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017R\u001c\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010!\"\u0004\u0008\"\u0010#R\u001c\u0010$\u001a\u0004\u0018\u00010%X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008&\u0010\'\"\u0004\u0008(\u0010)R\u0014\u0010*\u001a\u00020+X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008,\u0010-R(\u0010.\u001a\u0010\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u000201\u0018\u00010/X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00082\u00103\"\u0004\u00084\u00105R(\u00106\u001a\u0010\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u000201\u0018\u00010/X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00088\u00103\"\u0004\u00089\u00105R\u001a\u0010:\u001a\u00020;X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008<\u0010=\"\u0004\u0008>\u0010?R\u001a\u0010@\u001a\u000207X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008A\u0010B\"\u0004\u0008C\u0010DR\u001a\u0010E\u001a\u000207X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008F\u0010B\"\u0004\u0008G\u0010DR&\u0010H\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070IX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008J\u0010K\"\u0004\u0008L\u0010MR\u001a\u0010N\u001a\u00020OX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008P\u0010Q\"\u0004\u0008R\u0010SR\u001a\u0010T\u001a\u0008\u0012\u0004\u0012\u00020V0UX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008W\u0010XR\u001a\u0010Y\u001a\u0008\u0012\u0004\u0012\u00020Z0UX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008[\u0010XR\u001a\u0010\\\u001a\u0008\u0012\u0004\u0012\u00020]0UX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008^\u0010XR\u001a\u0010_\u001a\u0008\u0012\u0004\u0012\u0002070UX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008`\u0010XR\u001a\u0010a\u001a\u0008\u0012\u0004\u0012\u0002070UX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008b\u0010XR\u001a\u0010c\u001a\u0008\u0012\u0004\u0012\u0002070UX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008d\u0010XR\u001a\u0010e\u001a\u0008\u0012\u0004\u0012\u00020\r0UX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008f\u0010XRT\u0010g\u001aB\u0012\u000c\u0012\n i*\u0004\u0018\u00010707\u0012\u000c\u0012\n i*\u0004\u0018\u00010;0; i* \u0012\u000c\u0012\n i*\u0004\u0018\u00010707\u0012\u000c\u0012\n i*\u0004\u0018\u00010;0;\u0018\u00010h0hX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008j\u0010kRT\u0010l\u001aB\u0012\u000c\u0012\n i*\u0004\u0018\u00010707\u0012\u000c\u0012\n i*\u0004\u0018\u00010;0; i* \u0012\u000c\u0012\n i*\u0004\u0018\u00010707\u0012\u000c\u0012\n i*\u0004\u0018\u00010;0;\u0018\u00010h0hX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008m\u0010kR \u0010n\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u00020p0oX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008q\u0010rR\u001a\u0010s\u001a\u00020OX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008t\u0010Q\"\u0004\u0008u\u0010SR\u001c\u0010v\u001a\u0004\u0018\u00010wX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008x\u0010y\"\u0004\u0008z\u0010{R\u001c\u0010|\u001a\u0004\u0018\u00010wX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008}\u0010y\"\u0004\u0008~\u0010{R\u001e\u0010\u007f\u001a\u0004\u0018\u00010wX\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0080\u0001\u0010y\"\u0005\u0008\u0081\u0001\u0010{R\u001f\u0010\u0082\u0001\u001a\u0004\u0018\u00010wX\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0083\u0001\u0010y\"\u0005\u0008\u0084\u0001\u0010{R\u001d\u0010\u0085\u0001\u001a\u00020OX\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0086\u0001\u0010Q\"\u0005\u0008\u0087\u0001\u0010SR\u001d\u0010\u0088\u0001\u001a\u000207X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0089\u0001\u0010B\"\u0005\u0008\u008a\u0001\u0010DR\u001f\u0010\u008b\u0001\u001a\u0004\u0018\u000107X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u008c\u0001\u0010B\"\u0005\u0008\u008d\u0001\u0010DR\u001f\u0010\u008e\u0001\u001a\u0004\u0018\u000107X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u008f\u0001\u0010B\"\u0005\u0008\u0090\u0001\u0010DR\u001f\u0010\u0091\u0001\u001a\u0004\u0018\u000107X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0092\u0001\u0010B\"\u0005\u0008\u0093\u0001\u0010DR\u001d\u0010\u0094\u0001\u001a\u00020;X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0095\u0001\u0010=\"\u0005\u0008\u0096\u0001\u0010?R\u001d\u0010\u0097\u0001\u001a\u00020;X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0098\u0001\u0010=\"\u0005\u0008\u0099\u0001\u0010?R\u001d\u0010\u009a\u0001\u001a\u000207X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u009b\u0001\u0010B\"\u0005\u0008\u009c\u0001\u0010DR\u001d\u0010\u009d\u0001\u001a\u00020;X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u009e\u0001\u0010=\"\u0005\u0008\u009f\u0001\u0010?R\u001f\u0010\u00a0\u0001\u001a\u00020pX\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u00a1\u0001\u0010\u00a2\u0001\"\u0006\u0008\u00a3\u0001\u0010\u00a4\u0001R\u001d\u0010\u00a5\u0001\u001a\u000207X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u00a6\u0001\u0010B\"\u0005\u0008\u00a7\u0001\u0010DR/\u0010\u00a8\u0001\u001a\u0011\u0012\u000c\u0012\n i*\u0004\u0018\u000107070\u00a9\u00018@X\u0080\u0084\u0002\u00a2\u0006\u0010\n\u0006\u0008\u00ac\u0001\u0010\u00ad\u0001\u001a\u0006\u0008\u00aa\u0001\u0010\u00ab\u0001\u00a8\u0006\u00ca\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/IframeVideoExtractor;",
        "",
        "context",
        "Landroid/content/Context;",
        "parentView",
        "Landroid/view/ViewGroup;",
        "<init>",
        "(Landroid/content/Context;Landroid/view/ViewGroup;)V",
        "getContext$app_release",
        "()Landroid/content/Context;",
        "getParentView$app_release",
        "()Landroid/view/ViewGroup;",
        "webView",
        "Landroid/webkit/WebView;",
        "getWebView$app_release",
        "()Landroid/webkit/WebView;",
        "setWebView$app_release",
        "(Landroid/webkit/WebView;)V",
        "ghostGeckoExtractor",
        "Lcom/gunes/tv/GhostGeckoExtractor;",
        "getGhostGeckoExtractor$app_release",
        "()Lcom/gunes/tv/GhostGeckoExtractor;",
        "setGhostGeckoExtractor$app_release",
        "(Lcom/gunes/tv/GhostGeckoExtractor;)V",
        "customView",
        "Landroid/view/View;",
        "getCustomView$app_release",
        "()Landroid/view/View;",
        "setCustomView$app_release",
        "(Landroid/view/View;)V",
        "customViewContainer",
        "Landroid/widget/FrameLayout;",
        "getCustomViewContainer$app_release",
        "()Landroid/widget/FrameLayout;",
        "setCustomViewContainer$app_release",
        "(Landroid/widget/FrameLayout;)V",
        "customViewCallback",
        "Landroid/webkit/WebChromeClient$CustomViewCallback;",
        "getCustomViewCallback$app_release",
        "()Landroid/webkit/WebChromeClient$CustomViewCallback;",
        "setCustomViewCallback$app_release",
        "(Landroid/webkit/WebChromeClient$CustomViewCallback;)V",
        "mainHandler",
        "Landroid/os/Handler;",
        "getMainHandler$app_release",
        "()Landroid/os/Handler;",
        "resultCallback",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;",
        "",
        "getResultCallback$app_release",
        "()Lkotlin/jvm/functions/Function1;",
        "setResultCallback$app_release",
        "(Lkotlin/jvm/functions/Function1;)V",
        "progressCallback",
        "",
        "getProgressCallback$app_release",
        "setProgressCallback$app_release",
        "isExtracted",
        "",
        "isExtracted$app_release",
        "()Z",
        "setExtracted$app_release",
        "(Z)V",
        "iframeUrl",
        "getIframeUrl$app_release",
        "()Ljava/lang/String;",
        "setIframeUrl$app_release",
        "(Ljava/lang/String;)V",
        "currentPageUrl",
        "getCurrentPageUrl$app_release",
        "setCurrentPageUrl$app_release",
        "initialRequestHeaders",
        "",
        "getInitialRequestHeaders$app_release",
        "()Ljava/util/Map;",
        "setInitialRequestHeaders$app_release",
        "(Ljava/util/Map;)V",
        "followUpDepth",
        "",
        "getFollowUpDepth$app_release",
        "()I",
        "setFollowUpDepth$app_release",
        "(I)V",
        "capturedVideoUrls",
        "Ljava/util/concurrent/CopyOnWriteArrayList;",
        "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;",
        "getCapturedVideoUrls$app_release",
        "()Ljava/util/concurrent/CopyOnWriteArrayList;",
        "capturedSubtitles",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
        "getCapturedSubtitles$app_release",
        "queuedFollowUpPages",
        "Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;",
        "getQueuedFollowUpPages$app_release",
        "visitedPageUrls",
        "getVisitedPageUrls$app_release",
        "blockedFollowUpUrls",
        "getBlockedFollowUpUrls$app_release",
        "rejectedVideoUrls",
        "getRejectedVideoUrls$app_release",
        "popupWebViews",
        "getPopupWebViews$app_release",
        "resolvingPhpUrls",
        "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "kotlin.jvm.PlatformType",
        "getResolvingPhpUrls$app_release",
        "()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "resolvedPhpUrls",
        "getResolvedPhpUrls$app_release",
        "phpResolveRetryAfterMs",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "getPhpResolveRetryAfterMs$app_release",
        "()Ljava/util/concurrent/ConcurrentHashMap;",
        "jsScanCount",
        "getJsScanCount$app_release",
        "setJsScanCount$app_release",
        "timeoutRunnable",
        "Ljava/lang/Runnable;",
        "getTimeoutRunnable$app_release",
        "()Ljava/lang/Runnable;",
        "setTimeoutRunnable$app_release",
        "(Ljava/lang/Runnable;)V",
        "pendingDeliveryRunnable",
        "getPendingDeliveryRunnable$app_release",
        "setPendingDeliveryRunnable$app_release",
        "pendingPageNavigationRunnable",
        "getPendingPageNavigationRunnable$app_release",
        "setPendingPageNavigationRunnable$app_release",
        "funMessageRunnable",
        "getFunMessageRunnable$app_release",
        "setFunMessageRunnable$app_release",
        "funMessageIndex",
        "getFunMessageIndex$app_release",
        "setFunMessageIndex$app_release",
        "lastBlockedScriptPageUrl",
        "getLastBlockedScriptPageUrl$app_release",
        "setLastBlockedScriptPageUrl$app_release",
        "activeFollowUpTargetUrl",
        "getActiveFollowUpTargetUrl$app_release",
        "setActiveFollowUpTargetUrl$app_release",
        "lastProxiedFrameUrl",
        "getLastProxiedFrameUrl$app_release",
        "setLastProxiedFrameUrl$app_release",
        "detectedPlayerIframeUrl",
        "getDetectedPlayerIframeUrl$app_release",
        "setDetectedPlayerIframeUrl$app_release",
        "javascriptScanningStarted",
        "getJavascriptScanningStarted$app_release",
        "setJavascriptScanningStarted$app_release",
        "subtitleHintFetchStarted",
        "getSubtitleHintFetchStarted$app_release",
        "setSubtitleHintFetchStarted$app_release",
        "resolvedIframeUserAgent",
        "getResolvedIframeUserAgent$app_release",
        "setResolvedIframeUserAgent$app_release",
        "candidateValidationInProgress",
        "getCandidateValidationInProgress$app_release",
        "setCandidateValidationInProgress$app_release",
        "extractionStartedAtMs",
        "getExtractionStartedAtMs$app_release",
        "()J",
        "setExtractionStartedAtMs$app_release",
        "(J)V",
        "activeExtractionTier",
        "getActiveExtractionTier$app_release",
        "setActiveExtractionTier$app_release",
        "funLoadingMessages",
        "",
        "getFunLoadingMessages$app_release",
        "()Ljava/util/List;",
        "funLoadingMessages$delegate",
        "Lkotlin/Lazy;",
        "extract",
        "initialHeaders",
        "bypassCache",
        "onProgress",
        "callback",
        "startStealthWebViewFallback",
        "targetUrl",
        "headers",
        "startStealthWebViewFallback$app_release",
        "loadPageSafely",
        "rawHeaders",
        "loadPageSafely$app_release",
        "deliverResult",
        "result",
        "deliverResult$app_release",
        "applyInteractiveMode",
        "startTimeoutWatcher",
        "startTimeoutWatcher$app_release",
        "startFunMessages",
        "startFunMessages$app_release",
        "stopFunMessages",
        "stopFunMessages$app_release",
        "release",
        "ExtractedSubtitle",
        "ExtractionResult",
        "CapturedUrl",
        "FollowUpPage",
        "ValidatedVideoCandidate",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private activeExtractionTier:Ljava/lang/String;

.field private activeFollowUpTargetUrl:Ljava/lang/String;

.field private final blockedFollowUpUrls:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile candidateValidationInProgress:Z

.field private final capturedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field private final capturedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private currentPageUrl:Ljava/lang/String;

.field private customView:Landroid/view/View;

.field private customViewCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

.field private customViewContainer:Landroid/widget/FrameLayout;

.field private detectedPlayerIframeUrl:Ljava/lang/String;

.field private extractionStartedAtMs:J

.field private followUpDepth:I

.field private final funLoadingMessages$delegate:Lkotlin/Lazy;

.field private funMessageIndex:I

.field private funMessageRunnable:Ljava/lang/Runnable;

.field private ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

.field private iframeUrl:Ljava/lang/String;

.field private initialRequestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isExtracted:Z

.field private javascriptScanningStarted:Z

.field private jsScanCount:I

.field private lastBlockedScriptPageUrl:Ljava/lang/String;

.field private lastProxiedFrameUrl:Ljava/lang/String;

.field private final mainHandler:Landroid/os/Handler;

.field private final parentView:Landroid/view/ViewGroup;

.field private pendingDeliveryRunnable:Ljava/lang/Runnable;

.field private pendingPageNavigationRunnable:Ljava/lang/Runnable;

.field private final phpResolveRetryAfterMs:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final popupWebViews:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field

.field private progressCallback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final queuedFollowUpPages:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;",
            ">;"
        }
    .end annotation
.end field

.field private final rejectedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private resolvedIframeUserAgent:Ljava/lang/String;

.field private final resolvedPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final resolvingPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private resultCallback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private subtitleHintFetchStarted:Z

.field private timeoutRunnable:Ljava/lang/Runnable;

.field private final visitedPageUrls:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private webView:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$Lvc99nq2kEpnQDX7QQaswFvVjKU(Lcom/gunes/tv/IframeVideoExtractor;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractor;->funLoadingMessages_delegate$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PhSSvP2nmJfcddk7F5klkDL94GU(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractor;->startTimeoutWatcher$lambda$1(Lcom/gunes/tv/IframeVideoExtractor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SgqNTUu_0g-E72TOasiXJAGLanI(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$lambda$2(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c5x6f1veA_-rE2L8Pin2wYdME9w(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractor;->applyInteractiveMode$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qxPx2pDbveN5HfUoh9XIN9PyxjY(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractor;->startStealthWebViewFallback$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    .line 22
    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->parentView:Landroid/view/ViewGroup;

    .line 58
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    .line 62
    const-string p1, ""

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    .line 63
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->currentPageUrl:Ljava/lang/String;

    .line 64
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->initialRequestHeaders:Ljava/util/Map;

    .line 67
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->capturedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 68
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->capturedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 69
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->queuedFollowUpPages:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 70
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->visitedPageUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 71
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->blockedFollowUpUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 72
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->rejectedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 73
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->popupWebViews:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 74
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object p2

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->resolvingPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 75
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object p2

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->resolvedPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 76
    new-instance p2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->phpResolveRetryAfterMs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 105
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->lastBlockedScriptPageUrl:Ljava/lang/String;

    .line 111
    const-string p1, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->resolvedIframeUserAgent:Ljava/lang/String;

    .line 115
    const-string p1, "GHOST_GECKOVIEW"

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    .line 116
    new-instance p1, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/IframeVideoExtractor;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->funLoadingMessages$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private static final applyInteractiveMode$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 1

    .line 372
    iget-object p0, p0, Lcom/gunes/tv/IframeVideoExtractor;->webView:Landroid/webkit/WebView;

    if-eqz p0, :cond_0

    .line 373
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->applyDebugVisibleExtractorState(Landroid/webkit/WebView;)V

    .line 374
    invoke-virtual {p0}, Landroid/webkit/WebView;->bringToFront()V

    const/16 v0, 0x82

    .line 375
    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->requestFocus(I)Z

    :cond_0
    return-void
.end method

.method private static final deliverResult$lambda$2(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V
    .locals 12

    const/4 v0, 0x0

    .line 330
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->webView:Landroid/webkit/WebView;

    if-eqz v1, :cond_0

    .line 331
    const-string v2, "(function(){ try { if (window.__videoExtractorGateInterval) { clearInterval(window.__videoExtractorGateInterval); window.__videoExtractorGateInterval = null; } } catch(e){} })();"

    .line 330
    invoke-virtual {v1, v2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 336
    :catch_0
    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    if-eqz v1, :cond_3

    .line 337
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    const-string v2, "TIER0_CACHE"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 338
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/gunes/tv/IframeVideoExtractor;->extractionStartedAtMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1

    invoke-static {v1, v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v10

    .line 339
    sget-object v5, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    .line 340
    iget-object v6, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    .line 341
    iget-object v7, p0, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    .line 342
    move-object v8, p1

    check-cast v8, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    .line 343
    iget-object v9, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    .line 339
    invoke-virtual/range {v5 .. v11}, Lcom/gunes/tv/IframeResolverPipeline;->recordExtractionSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;J)V

    .line 349
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->release()V

    .line 350
    :cond_2
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    .line 351
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->cleanupWebView(Lcom/gunes/tv/IframeVideoExtractor;)V

    goto :goto_0

    .line 352
    :cond_3
    instance-of v1, p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$InteractiveFallback;

    if-eqz v1, :cond_5

    .line 353
    sget-object v1, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/IframeResolverPipeline;->recordExtractionFailure(Landroid/content/Context;Ljava/lang/String;)V

    .line 354
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->release()V

    .line 355
    :cond_4
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    goto :goto_0

    .line 358
    :cond_5
    sget-object v1, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/IframeResolverPipeline;->recordExtractionFailure(Landroid/content/Context;Ljava/lang/String;)V

    .line 359
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->release()V

    .line 360
    :cond_6
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    .line 361
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->cleanupWebView(Lcom/gunes/tv/IframeVideoExtractor;)V

    .line 363
    :goto_0
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->resultCallback:Lkotlin/jvm/functions/Function1;

    .line 364
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->resultCallback:Lkotlin/jvm/functions/Function1;

    .line 365
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->progressCallback:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_7

    .line 366
    invoke-interface {v1, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    return-void
.end method

.method public static synthetic extract$default(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_0

    .line 129
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    :cond_0
    move-object v2, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_1

    const/4 p3, 0x0

    :cond_1
    move v3, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_2

    const/4 p4, 0x0

    :cond_2
    move-object v0, p0

    move-object v1, p1

    move-object v4, p4

    move-object v5, p5

    .line 127
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/IframeVideoExtractor;->extract(Ljava/lang/String;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final funLoadingMessages_delegate$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;)Ljava/util/List;
    .locals 1

    .line 117
    iget-object p0, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/gunes/tv/R$array;->iframe_fun_loading_messages:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const-string v0, "getStringArray(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0}, Lkotlin/collections/ArraysKt;->toList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static final startStealthWebViewFallback$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V
    .locals 4

    .line 276
    iget-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    if-eqz v0, :cond_0

    return-void

    .line 278
    :cond_0
    :try_start_0
    const-string v0, "STEALTH_WEBVIEW"

    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    .line 279
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->setupWebView(Lcom/gunes/tv/IframeVideoExtractor;)V

    .line 280
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractor;->loadPageSafely$app_release(Ljava/lang/String;Ljava/util/Map;)V

    .line 281
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->startTimeoutWatcher$app_release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 283
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WebView ba\u015flat\u0131lamad\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    move-object v0, p1

    check-cast v0, Ljava/lang/Throwable;

    const-string v1, "IframeExtractor"

    invoke-static {v1, p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    new-instance p2, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;

    .line 286
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    .line 287
    sget v1, Lcom/gunes/tv/R$string;->iframe_extract_webview_init_error_format:I

    .line 288
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v2, "getString(...)"

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->common_unknown:I

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 286
    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 288
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 285
    invoke-direct {p2, p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;-><init>(Ljava/lang/String;)V

    check-cast p2, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    .line 284
    invoke-virtual {p0, p2}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    return-void
.end method

.method private static final startTimeoutWatcher$lambda$1(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 4

    .line 383
    iget-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    if-nez v0, :cond_4

    .line 384
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->capturedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const-string v1, "IframeExtractor"

    if-nez v0, :cond_0

    .line 385
    const-string/jumbo v0, "\u23f0 Zaman a\u015f\u0131m\u0131 ama video var \u2192 En iyi sonu\u00e7 teslim ediliyor"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->deliverBestResult(Lcom/gunes/tv/IframeVideoExtractor;)V

    return-void

    .line 387
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->queuedFollowUpPages:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->followUpDepth:I

    const/16 v2, 0x8

    if-ge v0, v2, :cond_1

    .line 388
    const-string v0, "Timeout reached with pending follow-up pages, forcing deep navigation"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 389
    invoke-static {p0, v0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->scheduleFollowUpNavigation(Lcom/gunes/tv/IframeVideoExtractor;Z)V

    .line 390
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->startTimeoutWatcher$app_release()V

    return-void

    .line 391
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->webView:Landroid/webkit/WebView;

    const-string v2, "getString(...)"

    if-eqz v0, :cond_3

    .line 392
    const-string/jumbo v0, "\u23f0 Zaman a\u015f\u0131m\u0131! Etkile\u015fimli web oynat\u0131c\u0131 (Tier 3) devreye al\u0131n\u0131yor..."

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->currentPageUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    :cond_2
    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->iframe_extract_timeout:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$InteractiveFallback;

    invoke-direct {v2, v0, v1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$InteractiveFallback;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v2, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    invoke-virtual {p0, v2}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    return-void

    .line 395
    :cond_3
    const-string/jumbo v0, "\u23f0 Zaman a\u015f\u0131m\u0131! Hi\u00e7 video URL bulunamad\u0131."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    new-instance v0, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->iframe_extract_timeout:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    invoke-virtual {p0, v0}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    :cond_4
    return-void
.end method


# virtual methods
.method public final applyInteractiveMode()V
    .locals 2

    .line 371
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/IframeVideoExtractor;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V
    .locals 2

    const-string/jumbo v0, "result"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 319
    iget-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 320
    iput-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    .line 322
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->timeoutRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 323
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->pendingDeliveryRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 324
    :cond_2
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->cancelPendingPageNavigation(Lcom/gunes/tv/IframeVideoExtractor;)V

    const/4 v0, 0x0

    .line 325
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->pendingDeliveryRunnable:Ljava/lang/Runnable;

    .line 326
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->stopFunMessages$app_release()V

    .line 328
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final extract(Ljava/lang/String;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v3, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v0, p5

    const-string v4, "iframeUrl"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "initialHeaders"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "callback"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    iput-object v1, v3, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    .line 135
    iput-object v1, v3, Lcom/gunes/tv/IframeVideoExtractor;->currentPageUrl:Ljava/lang/String;

    .line 136
    iput-object v2, v3, Lcom/gunes/tv/IframeVideoExtractor;->initialRequestHeaders:Ljava/util/Map;

    .line 137
    iput-object v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->resultCallback:Lkotlin/jvm/functions/Function1;

    move-object/from16 v4, p4

    .line 138
    iput-object v4, v3, Lcom/gunes/tv/IframeVideoExtractor;->progressCallback:Lkotlin/jvm/functions/Function1;

    const/4 v0, 0x0

    .line 139
    iput-boolean v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    .line 140
    iput v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->followUpDepth:I

    .line 141
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->capturedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 142
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->capturedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 143
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->queuedFollowUpPages:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 144
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->visitedPageUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 145
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->blockedFollowUpUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 146
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->rejectedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 147
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->resolvingPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 148
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->resolvedPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 149
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->phpResolveRetryAfterMs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 150
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->visitedPageUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    iput v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->jsScanCount:I

    .line 152
    const-string v5, ""

    iput-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->lastBlockedScriptPageUrl:Ljava/lang/String;

    const/4 v5, 0x0

    .line 153
    iput-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->activeFollowUpTargetUrl:Ljava/lang/String;

    .line 154
    iput-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->lastProxiedFrameUrl:Ljava/lang/String;

    .line 155
    iput-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->detectedPlayerIframeUrl:Ljava/lang/String;

    .line 156
    iput-boolean v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->javascriptScanningStarted:Z

    .line 157
    iput-boolean v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->subtitleHintFetchStarted:Z

    .line 158
    iput-boolean v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->candidateValidationInProgress:Z

    .line 159
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v3, Lcom/gunes/tv/IframeVideoExtractor;->extractionStartedAtMs:J

    .line 160
    const-string v6, "GHOST_GECKOVIEW"

    iput-object v6, v3, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    .line 161
    invoke-static {v3}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->cancelPendingPageNavigation(Lcom/gunes/tv/IframeVideoExtractor;)V

    .line 162
    iget-object v6, v3, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lcom/gunes/tv/GhostGeckoExtractor;->release()V

    .line 163
    :cond_0
    iput-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    .line 165
    const-string v6, "IframeExtractor"

    const-string/jumbo v7, "\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550\u2550"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    const-string/jumbo v8, "\ud83c\udfac Iframe Video \u00c7\u0131karma Ba\u015flat\u0131ld\u0131 (Evrensel Hayalet Motor - GeckoView)"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\ud83d\udcce URL: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v7, 0x2

    if-nez p3, :cond_d

    .line 172
    sget-object v8, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v8, v1}, Lcom/gunes/tv/IframeResolverPipeline;->getCachedStream(Ljava/lang/String;)Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v8

    if-eqz v8, :cond_e

    .line 173
    invoke-virtual {v8}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getSubtitles()Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .line 453
    instance-of v10, v9, Ljava/util/Collection;

    const-string v11, "Bilinmeyen"

    if-eqz v10, :cond_1

    move-object v10, v9

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_0

    .line 454
    :cond_1
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 173
    invoke-virtual {v10}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v10}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    :cond_3
    const/4 v0, 0x1

    .line 174
    :cond_4
    :goto_0
    invoke-virtual {v8}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getSubtitles()Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    const-string v10, "TIER0_CACHE"

    if-nez v9, :cond_5

    if-nez v0, :cond_5

    .line 175
    iput-object v10, v3, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    .line 176
    check-cast v8, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    invoke-virtual {v3, v8}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    return-void

    .line 180
    :cond_5
    sget-object v9, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v9, v1, v2}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v12

    if-eqz v12, :cond_b

    .line 181
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_b

    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .line 456
    instance-of v13, v9, Ljava/util/Collection;

    if-eqz v13, :cond_6

    move-object v13, v9

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_1

    .line 457
    :cond_6
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 181
    invoke-virtual {v13}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_b

    invoke-virtual {v13}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_7

    goto :goto_3

    .line 182
    :cond_8
    :goto_1
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u26a1 \u00d6nbellekteki altyaz\u0131lar yetersizdi, yerel \u00e7\u00f6z\u00fcc\u00fc ("

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") ile altyaz\u0131l\u0131 g\u00fcncellendi!"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    new-instance v13, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    .line 184
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_9
    invoke-virtual {v8}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object v14, v0

    .line 185
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v15

    .line 186
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getDetectedReferer()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    invoke-virtual {v8}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getDetectedReferer()Ljava/lang/String;

    move-result-object v0

    :cond_a
    move-object/from16 v16, v0

    .line 187
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getDetectedFormat()Lcom/gunes/tv/MediaSourceType;

    move-result-object v17

    .line 188
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object v18

    .line 183
    invoke-direct/range {v13 .. v18}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;)V

    .line 190
    sget-object v4, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    .line 191
    iget-object v5, v3, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    .line 194
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v8

    const-wide/16 v9, 0x1

    move-object v6, v1

    move-object v7, v13

    .line 190
    invoke-virtual/range {v4 .. v10}, Lcom/gunes/tv/IframeResolverPipeline;->recordExtractionSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;J)V

    .line 197
    invoke-virtual {v12}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    .line 198
    check-cast v13, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    invoke-virtual {v3, v13}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    return-void

    :cond_b
    :goto_3
    if-nez v0, :cond_c

    .line 202
    iput-object v10, v3, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    .line 203
    check-cast v8, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    invoke-virtual {v3, v8}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    return-void

    .line 206
    :cond_c
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-static {v0, v1, v5, v7, v5}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream$default(Lcom/gunes/tv/IframeResolverPipeline;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    goto :goto_4

    .line 210
    :cond_d
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-static {v0, v1, v5, v7, v5}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream$default(Lcom/gunes/tv/IframeResolverPipeline;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    .line 214
    :cond_e
    :goto_4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    new-instance v0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    move-object v1, v6

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getActiveExtractionTier$app_release()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    return-object v0
.end method

.method public final getActiveFollowUpTargetUrl$app_release()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeFollowUpTargetUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getBlockedFollowUpUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->blockedFollowUpUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getCandidateValidationInProgress$app_release()Z
    .locals 1

    .line 113
    iget-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->candidateValidationInProgress:Z

    return v0
.end method

.method public final getCapturedSubtitles$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->capturedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getCapturedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->capturedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getContext$app_release()Landroid/content/Context;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getCurrentPageUrl$app_release()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->currentPageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getCustomView$app_release()Landroid/view/View;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->customView:Landroid/view/View;

    return-object v0
.end method

.method public final getCustomViewCallback$app_release()Landroid/webkit/WebChromeClient$CustomViewCallback;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->customViewCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-object v0
.end method

.method public final getCustomViewContainer$app_release()Landroid/widget/FrameLayout;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->customViewContainer:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public final getDetectedPlayerIframeUrl$app_release()Ljava/lang/String;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->detectedPlayerIframeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getExtractionStartedAtMs$app_release()J
    .locals 2

    .line 114
    iget-wide v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->extractionStartedAtMs:J

    return-wide v0
.end method

.method public final getFollowUpDepth$app_release()I
    .locals 1

    .line 65
    iget v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->followUpDepth:I

    return v0
.end method

.method public final getFunLoadingMessages$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->funLoadingMessages$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final getFunMessageIndex$app_release()I
    .locals 1

    .line 104
    iget v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageIndex:I

    return v0
.end method

.method public final getFunMessageRunnable$app_release()Ljava/lang/Runnable;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method public final getGhostGeckoExtractor$app_release()Lcom/gunes/tv/GhostGeckoExtractor;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    return-object v0
.end method

.method public final getIframeUrl$app_release()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getInitialRequestHeaders$app_release()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->initialRequestHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public final getJavascriptScanningStarted$app_release()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->javascriptScanningStarted:Z

    return v0
.end method

.method public final getJsScanCount$app_release()I
    .locals 1

    .line 99
    iget v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->jsScanCount:I

    return v0
.end method

.method public final getLastBlockedScriptPageUrl$app_release()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->lastBlockedScriptPageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastProxiedFrameUrl$app_release()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->lastProxiedFrameUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getMainHandler$app_release()Landroid/os/Handler;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public final getParentView$app_release()Landroid/view/ViewGroup;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->parentView:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public final getPendingDeliveryRunnable$app_release()Ljava/lang/Runnable;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->pendingDeliveryRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method public final getPendingPageNavigationRunnable$app_release()Ljava/lang/Runnable;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->pendingPageNavigationRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method public final getPhpResolveRetryAfterMs$app_release()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->phpResolveRetryAfterMs:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public final getPopupWebViews$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->popupWebViews:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getProgressCallback$app_release()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->progressCallback:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getQueuedFollowUpPages$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->queuedFollowUpPages:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getRejectedVideoUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->rejectedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getResolvedIframeUserAgent$app_release()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->resolvedIframeUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public final getResolvedPhpUrls$app_release()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->resolvedPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    return-object v0
.end method

.method public final getResolvingPhpUrls$app_release()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->resolvingPhpUrls:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    return-object v0
.end method

.method public final getResultCallback$app_release()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->resultCallback:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getSubtitleHintFetchStarted$app_release()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->subtitleHintFetchStarted:Z

    return v0
.end method

.method public final getTimeoutRunnable$app_release()Ljava/lang/Runnable;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->timeoutRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method public final getVisitedPageUrls$app_release()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->visitedPageUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getWebView$app_release()Landroid/webkit/WebView;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->webView:Landroid/webkit/WebView;

    return-object v0
.end method

.method public final isExtracted$app_release()Z
    .locals 1

    .line 61
    iget-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    return v0
.end method

.method public final loadPageSafely$app_release(Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "targetUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "rawHeaders"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 459
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 460
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "Cookie"

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 461
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 298
    invoke-static {v5, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_0

    .line 299
    const-string v3, "User-Agent"

    invoke-static {v5, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_0

    .line 462
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 465
    :cond_1
    check-cast v0, Ljava/util/Map;

    .line 301
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 466
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/Map$Entry;

    .line 301
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_4

    .line 302
    move-object v1, p2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 303
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/IframeVideoExtractor;

    .line 304
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    .line 305
    invoke-virtual {v1, p1, p2}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    invoke-virtual {v1}, Landroid/webkit/CookieManager;->flush()V

    .line 307
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 303
    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    :cond_4
    :goto_2
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_5

    .line 311
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    const/16 v1, 0x78

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Temiz navigasyon ba\u015fl\u0131klar\u0131 ile sayfa y\u00fckleniyor ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "): "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "IframeExtractor"

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    iget-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->webView:Landroid/webkit/WebView;

    if-eqz p2, :cond_6

    invoke-virtual {p2, p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_3

    .line 314
    :cond_5
    iget-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor;->webView:Landroid/webkit/WebView;

    if-eqz p2, :cond_6

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_6
    :goto_3
    return-void
.end method

.method public final release()V
    .locals 3

    const/4 v0, 0x1

    .line 430
    iput-boolean v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    const/4 v0, 0x0

    .line 431
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->resultCallback:Lkotlin/jvm/functions/Function1;

    .line 432
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->progressCallback:Lkotlin/jvm/functions/Function1;

    .line 433
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->capturedVideoUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 434
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->capturedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 435
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->queuedFollowUpPages:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 436
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->visitedPageUrls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 437
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->initialRequestHeaders:Ljava/util/Map;

    .line 438
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->lastProxiedFrameUrl:Ljava/lang/String;

    .line 439
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->detectedPlayerIframeUrl:Ljava/lang/String;

    const/4 v1, 0x0

    .line 440
    iput-boolean v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->javascriptScanningStarted:Z

    .line 441
    iput-boolean v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->subtitleHintFetchStarted:Z

    .line 442
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->timeoutRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 443
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->pendingDeliveryRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 444
    :cond_1
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->cancelPendingPageNavigation(Lcom/gunes/tv/IframeVideoExtractor;)V

    .line 445
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->stopFunMessages$app_release()V

    .line 446
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 447
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/gunes/tv/GhostGeckoExtractor;->release()V

    .line 448
    :cond_2
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    .line 449
    invoke-static {p0}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->cleanupWebView(Lcom/gunes/tv/IframeVideoExtractor;)V

    return-void
.end method

.method public final setActiveExtractionTier$app_release(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeExtractionTier:Ljava/lang/String;

    return-void
.end method

.method public final setActiveFollowUpTargetUrl$app_release(Ljava/lang/String;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->activeFollowUpTargetUrl:Ljava/lang/String;

    return-void
.end method

.method public final setCandidateValidationInProgress$app_release(Z)V
    .locals 0

    .line 113
    iput-boolean p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->candidateValidationInProgress:Z

    return-void
.end method

.method public final setCurrentPageUrl$app_release(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->currentPageUrl:Ljava/lang/String;

    return-void
.end method

.method public final setCustomView$app_release(Landroid/view/View;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->customView:Landroid/view/View;

    return-void
.end method

.method public final setCustomViewCallback$app_release(Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->customViewCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-void
.end method

.method public final setCustomViewContainer$app_release(Landroid/widget/FrameLayout;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->customViewContainer:Landroid/widget/FrameLayout;

    return-void
.end method

.method public final setDetectedPlayerIframeUrl$app_release(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->detectedPlayerIframeUrl:Ljava/lang/String;

    return-void
.end method

.method public final setExtracted$app_release(Z)V
    .locals 0

    .line 61
    iput-boolean p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted:Z

    return-void
.end method

.method public final setExtractionStartedAtMs$app_release(J)V
    .locals 0

    .line 114
    iput-wide p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->extractionStartedAtMs:J

    return-void
.end method

.method public final setFollowUpDepth$app_release(I)V
    .locals 0

    .line 65
    iput p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->followUpDepth:I

    return-void
.end method

.method public final setFunMessageIndex$app_release(I)V
    .locals 0

    .line 104
    iput p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageIndex:I

    return-void
.end method

.method public final setFunMessageRunnable$app_release(Ljava/lang/Runnable;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setGhostGeckoExtractor$app_release(Lcom/gunes/tv/GhostGeckoExtractor;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->ghostGeckoExtractor:Lcom/gunes/tv/GhostGeckoExtractor;

    return-void
.end method

.method public final setIframeUrl$app_release(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->iframeUrl:Ljava/lang/String;

    return-void
.end method

.method public final setInitialRequestHeaders$app_release(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->initialRequestHeaders:Ljava/util/Map;

    return-void
.end method

.method public final setJavascriptScanningStarted$app_release(Z)V
    .locals 0

    .line 109
    iput-boolean p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->javascriptScanningStarted:Z

    return-void
.end method

.method public final setJsScanCount$app_release(I)V
    .locals 0

    .line 99
    iput p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->jsScanCount:I

    return-void
.end method

.method public final setLastBlockedScriptPageUrl$app_release(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->lastBlockedScriptPageUrl:Ljava/lang/String;

    return-void
.end method

.method public final setLastProxiedFrameUrl$app_release(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->lastProxiedFrameUrl:Ljava/lang/String;

    return-void
.end method

.method public final setPendingDeliveryRunnable$app_release(Ljava/lang/Runnable;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->pendingDeliveryRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setPendingPageNavigationRunnable$app_release(Ljava/lang/Runnable;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->pendingPageNavigationRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setProgressCallback$app_release(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->progressCallback:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setResolvedIframeUserAgent$app_release(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 111
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->resolvedIframeUserAgent:Ljava/lang/String;

    return-void
.end method

.method public final setResultCallback$app_release(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->resultCallback:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setSubtitleHintFetchStarted$app_release(Z)V
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->subtitleHintFetchStarted:Z

    return-void
.end method

.method public final setTimeoutRunnable$app_release(Ljava/lang/Runnable;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->timeoutRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setWebView$app_release(Landroid/webkit/WebView;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor;->webView:Landroid/webkit/WebView;

    return-void
.end method

.method public final startFunMessages$app_release()V
    .locals 4

    .line 407
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->progressCallback:Lkotlin/jvm/functions/Function1;

    if-nez v0, :cond_0

    return-void

    .line 409
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getFunLoadingMessages$app_release()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    sget-object v1, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    check-cast v1, Lkotlin/random/Random;

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->random(Lkotlin/ranges/IntRange;Lkotlin/random/Random;)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageIndex:I

    .line 410
    new-instance v0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;

    invoke-direct {v0, p0}, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;-><init>(Lcom/gunes/tv/IframeVideoExtractor;)V

    check-cast v0, Ljava/lang/Runnable;

    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageRunnable:Ljava/lang/Runnable;

    .line 420
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final startStealthWebViewFallback$app_release(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "targetUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 275
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final startTimeoutWatcher$app_release()V
    .locals 4

    .line 381
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->timeoutRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 382
    :cond_0
    new-instance v0, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/gunes/tv/IframeVideoExtractor$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/IframeVideoExtractor;)V

    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->timeoutRunnable:Ljava/lang/Runnable;

    .line 400
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/32 v2, 0x15f90

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 403
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->stopFunMessages$app_release()V

    .line 404
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->startFunMessages$app_release()V

    return-void
.end method

.method public final stopFunMessages$app_release()V
    .locals 2

    .line 424
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    .line 425
    iput-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor;->funMessageRunnable:Ljava/lang/Runnable;

    return-void
.end method
