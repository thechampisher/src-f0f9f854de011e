package com.gunes.tv;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.CookieManager;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.widget.FrameLayout;
import androidx.media3.common.C;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import com.sun.jna.Callback;
import java.io.Serializable;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.random.Random;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: compiled from: IframeVideoExtractor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000¸\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\r\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b1\n\u0002\u0010 \n\u0002\b!\b\u0007\u0018\u00002\u00020\u0001:\nÅ\u0001Æ\u0001Ç\u0001È\u0001É\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J_\u0010®\u0001\u001a\u0002012\u0006\u0010@\u001a\u0002072\u0015\b\u0002\u0010¯\u0001\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070I2\t\b\u0002\u0010°\u0001\u001a\u00020;2\u0017\b\u0002\u0010±\u0001\u001a\u0010\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u000201\u0018\u00010/2\u0013\u0010²\u0001\u001a\u000e\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u0002010/J-\u0010³\u0001\u001a\u0002012\u0007\u0010´\u0001\u001a\u0002072\u0013\u0010µ\u0001\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070IH\u0000¢\u0006\u0003\b¶\u0001J-\u0010·\u0001\u001a\u0002012\u0007\u0010´\u0001\u001a\u0002072\u0013\u0010¸\u0001\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070IH\u0000¢\u0006\u0003\b¹\u0001J\u0018\u0010º\u0001\u001a\u0002012\u0007\u0010»\u0001\u001a\u000200H\u0000¢\u0006\u0003\b¼\u0001J\u0007\u0010½\u0001\u001a\u000201J\u000f\u0010¾\u0001\u001a\u000201H\u0000¢\u0006\u0003\b¿\u0001J\u000f\u0010À\u0001\u001a\u000201H\u0000¢\u0006\u0003\bÁ\u0001J\u000f\u0010Â\u0001\u001a\u000201H\u0000¢\u0006\u0003\bÃ\u0001J\u0007\u0010Ä\u0001\u001a\u000201R\u0014\u0010\u0002\u001a\u00020\u0003X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\u0004\u001a\u00020\u0005X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u001c\u0010\f\u001a\u0004\u0018\u00010\rX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0015\"\u0004\b\u0016\u0010\u0017R\u001c\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u001b\"\u0004\b\u001c\u0010\u001dR\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b \u0010!\"\u0004\b\"\u0010#R\u001c\u0010$\u001a\u0004\u0018\u00010%X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b&\u0010'\"\u0004\b(\u0010)R\u0014\u0010*\u001a\u00020+X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b,\u0010-R(\u0010.\u001a\u0010\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u000201\u0018\u00010/X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b2\u00103\"\u0004\b4\u00105R(\u00106\u001a\u0010\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u000201\u0018\u00010/X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b8\u00103\"\u0004\b9\u00105R\u001a\u0010:\u001a\u00020;X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b<\u0010=\"\u0004\b>\u0010?R\u001a\u0010@\u001a\u000207X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bA\u0010B\"\u0004\bC\u0010DR\u001a\u0010E\u001a\u000207X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bF\u0010B\"\u0004\bG\u0010DR&\u0010H\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u0002070IX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bJ\u0010K\"\u0004\bL\u0010MR\u001a\u0010N\u001a\u00020OX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bP\u0010Q\"\u0004\bR\u0010SR\u001a\u0010T\u001a\b\u0012\u0004\u0012\u00020V0UX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bW\u0010XR\u001a\u0010Y\u001a\b\u0012\u0004\u0012\u00020Z0UX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b[\u0010XR\u001a\u0010\\\u001a\b\u0012\u0004\u0012\u00020]0UX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b^\u0010XR\u001a\u0010_\u001a\b\u0012\u0004\u0012\u0002070UX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b`\u0010XR\u001a\u0010a\u001a\b\u0012\u0004\u0012\u0002070UX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bb\u0010XR\u001a\u0010c\u001a\b\u0012\u0004\u0012\u0002070UX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bd\u0010XR\u001a\u0010e\u001a\b\u0012\u0004\u0012\u00020\r0UX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bf\u0010XRT\u0010g\u001aB\u0012\f\u0012\n i*\u0004\u0018\u00010707\u0012\f\u0012\n i*\u0004\u0018\u00010;0; i* \u0012\f\u0012\n i*\u0004\u0018\u00010707\u0012\f\u0012\n i*\u0004\u0018\u00010;0;\u0018\u00010h0hX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bj\u0010kRT\u0010l\u001aB\u0012\f\u0012\n i*\u0004\u0018\u00010707\u0012\f\u0012\n i*\u0004\u0018\u00010;0; i* \u0012\f\u0012\n i*\u0004\u0018\u00010707\u0012\f\u0012\n i*\u0004\u0018\u00010;0;\u0018\u00010h0hX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bm\u0010kR \u0010n\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u00020p0oX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bq\u0010rR\u001a\u0010s\u001a\u00020OX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bt\u0010Q\"\u0004\bu\u0010SR\u001c\u0010v\u001a\u0004\u0018\u00010wX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bx\u0010y\"\u0004\bz\u0010{R\u001c\u0010|\u001a\u0004\u0018\u00010wX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b}\u0010y\"\u0004\b~\u0010{R\u001e\u0010\u007f\u001a\u0004\u0018\u00010wX\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0080\u0001\u0010y\"\u0005\b\u0081\u0001\u0010{R\u001f\u0010\u0082\u0001\u001a\u0004\u0018\u00010wX\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0083\u0001\u0010y\"\u0005\b\u0084\u0001\u0010{R\u001d\u0010\u0085\u0001\u001a\u00020OX\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0086\u0001\u0010Q\"\u0005\b\u0087\u0001\u0010SR\u001d\u0010\u0088\u0001\u001a\u000207X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0089\u0001\u0010B\"\u0005\b\u008a\u0001\u0010DR\u001f\u0010\u008b\u0001\u001a\u0004\u0018\u000107X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u008c\u0001\u0010B\"\u0005\b\u008d\u0001\u0010DR\u001f\u0010\u008e\u0001\u001a\u0004\u0018\u000107X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u008f\u0001\u0010B\"\u0005\b\u0090\u0001\u0010DR\u001f\u0010\u0091\u0001\u001a\u0004\u0018\u000107X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0092\u0001\u0010B\"\u0005\b\u0093\u0001\u0010DR\u001d\u0010\u0094\u0001\u001a\u00020;X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0095\u0001\u0010=\"\u0005\b\u0096\u0001\u0010?R\u001d\u0010\u0097\u0001\u001a\u00020;X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0098\u0001\u0010=\"\u0005\b\u0099\u0001\u0010?R\u001d\u0010\u009a\u0001\u001a\u000207X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u009b\u0001\u0010B\"\u0005\b\u009c\u0001\u0010DR\u001d\u0010\u009d\u0001\u001a\u00020;X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u009e\u0001\u0010=\"\u0005\b\u009f\u0001\u0010?R\u001f\u0010 \u0001\u001a\u00020pX\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b¡\u0001\u0010¢\u0001\"\u0006\b£\u0001\u0010¤\u0001R\u001d\u0010¥\u0001\u001a\u000207X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b¦\u0001\u0010B\"\u0005\b§\u0001\u0010DR/\u0010¨\u0001\u001a\u0011\u0012\f\u0012\n i*\u0004\u0018\u000107070©\u00018@X\u0080\u0084\u0002¢\u0006\u0010\n\u0006\b¬\u0001\u0010\u00ad\u0001\u001a\u0006\bª\u0001\u0010«\u0001¨\u0006Ê\u0001"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor;", "", "context", "Landroid/content/Context;", "parentView", "Landroid/view/ViewGroup;", "<init>", "(Landroid/content/Context;Landroid/view/ViewGroup;)V", "getContext$app_release", "()Landroid/content/Context;", "getParentView$app_release", "()Landroid/view/ViewGroup;", "webView", "Landroid/webkit/WebView;", "getWebView$app_release", "()Landroid/webkit/WebView;", "setWebView$app_release", "(Landroid/webkit/WebView;)V", "ghostGeckoExtractor", "Lcom/gunes/tv/GhostGeckoExtractor;", "getGhostGeckoExtractor$app_release", "()Lcom/gunes/tv/GhostGeckoExtractor;", "setGhostGeckoExtractor$app_release", "(Lcom/gunes/tv/GhostGeckoExtractor;)V", "customView", "Landroid/view/View;", "getCustomView$app_release", "()Landroid/view/View;", "setCustomView$app_release", "(Landroid/view/View;)V", "customViewContainer", "Landroid/widget/FrameLayout;", "getCustomViewContainer$app_release", "()Landroid/widget/FrameLayout;", "setCustomViewContainer$app_release", "(Landroid/widget/FrameLayout;)V", "customViewCallback", "Landroid/webkit/WebChromeClient$CustomViewCallback;", "getCustomViewCallback$app_release", "()Landroid/webkit/WebChromeClient$CustomViewCallback;", "setCustomViewCallback$app_release", "(Landroid/webkit/WebChromeClient$CustomViewCallback;)V", "mainHandler", "Landroid/os/Handler;", "getMainHandler$app_release", "()Landroid/os/Handler;", "resultCallback", "Lkotlin/Function1;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;", "", "getResultCallback$app_release", "()Lkotlin/jvm/functions/Function1;", "setResultCallback$app_release", "(Lkotlin/jvm/functions/Function1;)V", "progressCallback", "", "getProgressCallback$app_release", "setProgressCallback$app_release", "isExtracted", "", "isExtracted$app_release", "()Z", "setExtracted$app_release", "(Z)V", "iframeUrl", "getIframeUrl$app_release", "()Ljava/lang/String;", "setIframeUrl$app_release", "(Ljava/lang/String;)V", "currentPageUrl", "getCurrentPageUrl$app_release", "setCurrentPageUrl$app_release", "initialRequestHeaders", "", "getInitialRequestHeaders$app_release", "()Ljava/util/Map;", "setInitialRequestHeaders$app_release", "(Ljava/util/Map;)V", "followUpDepth", "", "getFollowUpDepth$app_release", "()I", "setFollowUpDepth$app_release", "(I)V", "capturedVideoUrls", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;", "getCapturedVideoUrls$app_release", "()Ljava/util/concurrent/CopyOnWriteArrayList;", "capturedSubtitles", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "getCapturedSubtitles$app_release", "queuedFollowUpPages", "Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;", "getQueuedFollowUpPages$app_release", "visitedPageUrls", "getVisitedPageUrls$app_release", "blockedFollowUpUrls", "getBlockedFollowUpUrls$app_release", "rejectedVideoUrls", "getRejectedVideoUrls$app_release", "popupWebViews", "getPopupWebViews$app_release", "resolvingPhpUrls", "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "kotlin.jvm.PlatformType", "getResolvingPhpUrls$app_release", "()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "resolvedPhpUrls", "getResolvedPhpUrls$app_release", "phpResolveRetryAfterMs", "Ljava/util/concurrent/ConcurrentHashMap;", "", "getPhpResolveRetryAfterMs$app_release", "()Ljava/util/concurrent/ConcurrentHashMap;", "jsScanCount", "getJsScanCount$app_release", "setJsScanCount$app_release", "timeoutRunnable", "Ljava/lang/Runnable;", "getTimeoutRunnable$app_release", "()Ljava/lang/Runnable;", "setTimeoutRunnable$app_release", "(Ljava/lang/Runnable;)V", "pendingDeliveryRunnable", "getPendingDeliveryRunnable$app_release", "setPendingDeliveryRunnable$app_release", "pendingPageNavigationRunnable", "getPendingPageNavigationRunnable$app_release", "setPendingPageNavigationRunnable$app_release", "funMessageRunnable", "getFunMessageRunnable$app_release", "setFunMessageRunnable$app_release", "funMessageIndex", "getFunMessageIndex$app_release", "setFunMessageIndex$app_release", "lastBlockedScriptPageUrl", "getLastBlockedScriptPageUrl$app_release", "setLastBlockedScriptPageUrl$app_release", "activeFollowUpTargetUrl", "getActiveFollowUpTargetUrl$app_release", "setActiveFollowUpTargetUrl$app_release", "lastProxiedFrameUrl", "getLastProxiedFrameUrl$app_release", "setLastProxiedFrameUrl$app_release", "detectedPlayerIframeUrl", "getDetectedPlayerIframeUrl$app_release", "setDetectedPlayerIframeUrl$app_release", "javascriptScanningStarted", "getJavascriptScanningStarted$app_release", "setJavascriptScanningStarted$app_release", "subtitleHintFetchStarted", "getSubtitleHintFetchStarted$app_release", "setSubtitleHintFetchStarted$app_release", "resolvedIframeUserAgent", "getResolvedIframeUserAgent$app_release", "setResolvedIframeUserAgent$app_release", "candidateValidationInProgress", "getCandidateValidationInProgress$app_release", "setCandidateValidationInProgress$app_release", "extractionStartedAtMs", "getExtractionStartedAtMs$app_release", "()J", "setExtractionStartedAtMs$app_release", "(J)V", "activeExtractionTier", "getActiveExtractionTier$app_release", "setActiveExtractionTier$app_release", "funLoadingMessages", "", "getFunLoadingMessages$app_release", "()Ljava/util/List;", "funLoadingMessages$delegate", "Lkotlin/Lazy;", "extract", "initialHeaders", "bypassCache", "onProgress", Callback.METHOD_NAME, "startStealthWebViewFallback", "targetUrl", "headers", "startStealthWebViewFallback$app_release", "loadPageSafely", "rawHeaders", "loadPageSafely$app_release", "deliverResult", "result", "deliverResult$app_release", "applyInteractiveMode", "startTimeoutWatcher", "startTimeoutWatcher$app_release", "startFunMessages", "startFunMessages$app_release", "stopFunMessages", "stopFunMessages$app_release", "release", "ExtractedSubtitle", "ExtractionResult", "CapturedUrl", "FollowUpPage", "ValidatedVideoCandidate", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class IframeVideoExtractor {
    public static final int $stable = 8;
    private String activeExtractionTier;
    private String activeFollowUpTargetUrl;
    private final CopyOnWriteArrayList<String> blockedFollowUpUrls;
    private volatile boolean candidateValidationInProgress;
    private final CopyOnWriteArrayList<ExtractedSubtitle> capturedSubtitles;
    private final CopyOnWriteArrayList<CapturedUrl> capturedVideoUrls;
    private final Context context;
    private String currentPageUrl;
    private View customView;
    private WebChromeClient.CustomViewCallback customViewCallback;
    private FrameLayout customViewContainer;
    private String detectedPlayerIframeUrl;
    private long extractionStartedAtMs;
    private int followUpDepth;

    /* JADX INFO: renamed from: funLoadingMessages$delegate, reason: from kotlin metadata */
    private final Lazy funLoadingMessages;
    private int funMessageIndex;
    private Runnable funMessageRunnable;
    private GhostGeckoExtractor ghostGeckoExtractor;
    private String iframeUrl;
    private Map<String, String> initialRequestHeaders;
    private boolean isExtracted;
    private boolean javascriptScanningStarted;
    private int jsScanCount;
    private String lastBlockedScriptPageUrl;
    private String lastProxiedFrameUrl;
    private final Handler mainHandler;
    private final ViewGroup parentView;
    private Runnable pendingDeliveryRunnable;
    private Runnable pendingPageNavigationRunnable;
    private final ConcurrentHashMap<String, Long> phpResolveRetryAfterMs;
    private final CopyOnWriteArrayList<WebView> popupWebViews;
    private Function1<? super String, Unit> progressCallback;
    private final CopyOnWriteArrayList<FollowUpPage> queuedFollowUpPages;
    private final CopyOnWriteArrayList<String> rejectedVideoUrls;
    private String resolvedIframeUserAgent;
    private final ConcurrentHashMap.KeySetView<String, Boolean> resolvedPhpUrls;
    private final ConcurrentHashMap.KeySetView<String, Boolean> resolvingPhpUrls;
    private Function1<? super ExtractionResult, Unit> resultCallback;
    private boolean subtitleHintFetchStarted;
    private Runnable timeoutRunnable;
    private final CopyOnWriteArrayList<String> visitedPageUrls;
    private WebView webView;

    public IframeVideoExtractor(Context context, ViewGroup parentView) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(parentView, "parentView");
        this.context = context;
        this.parentView = parentView;
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.iframeUrl = "";
        this.currentPageUrl = "";
        this.initialRequestHeaders = MapsKt.emptyMap();
        this.capturedVideoUrls = new CopyOnWriteArrayList<>();
        this.capturedSubtitles = new CopyOnWriteArrayList<>();
        this.queuedFollowUpPages = new CopyOnWriteArrayList<>();
        this.visitedPageUrls = new CopyOnWriteArrayList<>();
        this.blockedFollowUpUrls = new CopyOnWriteArrayList<>();
        this.rejectedVideoUrls = new CopyOnWriteArrayList<>();
        this.popupWebViews = new CopyOnWriteArrayList<>();
        this.resolvingPhpUrls = ConcurrentHashMap.newKeySet();
        this.resolvedPhpUrls = ConcurrentHashMap.newKeySet();
        this.phpResolveRetryAfterMs = new ConcurrentHashMap<>();
        this.lastBlockedScriptPageUrl = "";
        this.resolvedIframeUserAgent = IframeVideoExtractorConstantsKt.MOBILE_CHROME_USER_AGENT;
        this.activeExtractionTier = "GHOST_GECKOVIEW";
        this.funLoadingMessages = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.IframeVideoExtractor$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return IframeVideoExtractor.funLoadingMessages_delegate$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: renamed from: getContext$app_release, reason: from getter */
    public final Context getContext() {
        return this.context;
    }

    /* JADX INFO: renamed from: getParentView$app_release, reason: from getter */
    public final ViewGroup getParentView() {
        return this.parentView;
    }

    /* JADX INFO: compiled from: IframeVideoExtractor.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "Ljava/io/Serializable;", ImagesContract.URL, "", Constants.ScionAnalytics.PARAM_LABEL, TranslationsController.RuntimeTranslation.LANGUAGE, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getLabel", "getLanguage", "component1", "component2", "component3", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ExtractedSubtitle implements Serializable {
        public static final int $stable = 0;
        private final String label;
        private final String language;
        private final String url;

        public static /* synthetic */ ExtractedSubtitle copy$default(ExtractedSubtitle extractedSubtitle, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = extractedSubtitle.url;
            }
            if ((i & 2) != 0) {
                str2 = extractedSubtitle.label;
            }
            if ((i & 4) != 0) {
                str3 = extractedSubtitle.language;
            }
            return extractedSubtitle.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getLabel() {
            return this.label;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getLanguage() {
            return this.language;
        }

        public final ExtractedSubtitle copy(String url, String label, String language) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(language, "language");
            return new ExtractedSubtitle(url, label, language);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ExtractedSubtitle)) {
                return false;
            }
            ExtractedSubtitle extractedSubtitle = (ExtractedSubtitle) other;
            return Intrinsics.areEqual(this.url, extractedSubtitle.url) && Intrinsics.areEqual(this.label, extractedSubtitle.label) && Intrinsics.areEqual(this.language, extractedSubtitle.language);
        }

        public int hashCode() {
            return (((this.url.hashCode() * 31) + this.label.hashCode()) * 31) + this.language.hashCode();
        }

        public String toString() {
            return "ExtractedSubtitle(url=" + this.url + ", label=" + this.label + ", language=" + this.language + ")";
        }

        public ExtractedSubtitle(String url, String label, String language) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(language, "language");
            this.url = url;
            this.label = label;
            this.language = language;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getLabel() {
            return this.label;
        }

        public final String getLanguage() {
            return this.language;
        }
    }

    /* JADX INFO: compiled from: IframeVideoExtractor.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b7\u0018\u00002\u00020\u0001:\u0004\u0004\u0005\u0006\u0007B\t\b\u0004¢\u0006\u0004\b\u0002\u0010\u0003\u0082\u0001\u0004\b\t\n\u000b¨\u0006\f"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;", "", "<init>", "()V", "Success", "MediaNotFound", "InteractiveFallback", "Error", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$InteractiveFallback;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$MediaNotFound;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static abstract class ExtractionResult {
        public static final int $stable = 0;

        public /* synthetic */ ExtractionResult(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: compiled from: IframeVideoExtractor.kt */
        @Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BM\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\bHÆ\u0003J\u000f\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u000b0\nHÆ\u0003JQ\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\nHÆ\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010 HÖ\u0003J\t\u0010!\u001a\u00020\"HÖ\u0001J\t\u0010#\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016¨\u0006$"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;", "videoUrl", "", "headers", "", "detectedReferer", "detectedFormat", "Lcom/gunes/tv/MediaSourceType;", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;)V", "getVideoUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getDetectedReferer", "getDetectedFormat", "()Lcom/gunes/tv/MediaSourceType;", "getSubtitles", "()Ljava/util/List;", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Success extends ExtractionResult {
            public static final int $stable = 8;
            private final MediaSourceType detectedFormat;
            private final String detectedReferer;
            private final Map<String, String> headers;
            private final List<ExtractedSubtitle> subtitles;
            private final String videoUrl;

            /* JADX WARN: Multi-variable type inference failed */
            public static /* synthetic */ Success copy$default(Success success, String str, Map map, String str2, MediaSourceType mediaSourceType, List list, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = success.videoUrl;
                }
                if ((i & 2) != 0) {
                    map = success.headers;
                }
                if ((i & 4) != 0) {
                    str2 = success.detectedReferer;
                }
                if ((i & 8) != 0) {
                    mediaSourceType = success.detectedFormat;
                }
                if ((i & 16) != 0) {
                    list = success.subtitles;
                }
                List list2 = list;
                String str3 = str2;
                return success.copy(str, map, str3, mediaSourceType, list2);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getVideoUrl() {
                return this.videoUrl;
            }

            public final Map<String, String> component2() {
                return this.headers;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final String getDetectedReferer() {
                return this.detectedReferer;
            }

            /* JADX INFO: renamed from: component4, reason: from getter */
            public final MediaSourceType getDetectedFormat() {
                return this.detectedFormat;
            }

            public final List<ExtractedSubtitle> component5() {
                return this.subtitles;
            }

            public final Success copy(String videoUrl, Map<String, String> headers, String detectedReferer, MediaSourceType detectedFormat, List<ExtractedSubtitle> subtitles) {
                Intrinsics.checkNotNullParameter(videoUrl, "videoUrl");
                Intrinsics.checkNotNullParameter(headers, "headers");
                Intrinsics.checkNotNullParameter(subtitles, "subtitles");
                return new Success(videoUrl, headers, detectedReferer, detectedFormat, subtitles);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof Success)) {
                    return false;
                }
                Success success = (Success) other;
                return Intrinsics.areEqual(this.videoUrl, success.videoUrl) && Intrinsics.areEqual(this.headers, success.headers) && Intrinsics.areEqual(this.detectedReferer, success.detectedReferer) && this.detectedFormat == success.detectedFormat && Intrinsics.areEqual(this.subtitles, success.subtitles);
            }

            public int hashCode() {
                int iHashCode = ((this.videoUrl.hashCode() * 31) + this.headers.hashCode()) * 31;
                String str = this.detectedReferer;
                int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
                MediaSourceType mediaSourceType = this.detectedFormat;
                return ((iHashCode2 + (mediaSourceType != null ? mediaSourceType.hashCode() : 0)) * 31) + this.subtitles.hashCode();
            }

            public String toString() {
                return "Success(videoUrl=" + this.videoUrl + ", headers=" + this.headers + ", detectedReferer=" + this.detectedReferer + ", detectedFormat=" + this.detectedFormat + ", subtitles=" + this.subtitles + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Success(String videoUrl, Map<String, String> headers, String str, MediaSourceType mediaSourceType, List<ExtractedSubtitle> subtitles) {
                super(null);
                Intrinsics.checkNotNullParameter(videoUrl, "videoUrl");
                Intrinsics.checkNotNullParameter(headers, "headers");
                Intrinsics.checkNotNullParameter(subtitles, "subtitles");
                this.videoUrl = videoUrl;
                this.headers = headers;
                this.detectedReferer = str;
                this.detectedFormat = mediaSourceType;
                this.subtitles = subtitles;
            }

            public final String getVideoUrl() {
                return this.videoUrl;
            }

            public /* synthetic */ Success(String str, Map map, String str2, MediaSourceType mediaSourceType, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
                this(str, (i & 2) != 0 ? MapsKt.emptyMap() : map, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? null : mediaSourceType, (i & 16) != 0 ? CollectionsKt.emptyList() : list);
            }

            public final Map<String, String> getHeaders() {
                return this.headers;
            }

            public final String getDetectedReferer() {
                return this.detectedReferer;
            }

            public final MediaSourceType getDetectedFormat() {
                return this.detectedFormat;
            }

            public final List<ExtractedSubtitle> getSubtitles() {
                return this.subtitles;
            }
        }

        private ExtractionResult() {
        }

        /* JADX INFO: compiled from: IframeVideoExtractor.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$MediaNotFound;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "message", "<init>", "(Ljava/lang/String;Ljava/lang/String;)V", "getTitle", "()Ljava/lang/String;", "getMessage", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class MediaNotFound extends ExtractionResult {
            public static final int $stable = 0;
            private final String message;
            private final String title;

            public static /* synthetic */ MediaNotFound copy$default(MediaNotFound mediaNotFound, String str, String str2, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = mediaNotFound.title;
                }
                if ((i & 2) != 0) {
                    str2 = mediaNotFound.message;
                }
                return mediaNotFound.copy(str, str2);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getTitle() {
                return this.title;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final String getMessage() {
                return this.message;
            }

            public final MediaNotFound copy(String title, String message) {
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(message, "message");
                return new MediaNotFound(title, message);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof MediaNotFound)) {
                    return false;
                }
                MediaNotFound mediaNotFound = (MediaNotFound) other;
                return Intrinsics.areEqual(this.title, mediaNotFound.title) && Intrinsics.areEqual(this.message, mediaNotFound.message);
            }

            public int hashCode() {
                return (this.title.hashCode() * 31) + this.message.hashCode();
            }

            public String toString() {
                return "MediaNotFound(title=" + this.title + ", message=" + this.message + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public MediaNotFound(String title, String message) {
                super(null);
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(message, "message");
                this.title = title;
                this.message = message;
            }

            public final String getTitle() {
                return this.title;
            }

            public final String getMessage() {
                return this.message;
            }
        }

        /* JADX INFO: compiled from: IframeVideoExtractor.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$InteractiveFallback;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;", "pageUrl", "", "message", "<init>", "(Ljava/lang/String;Ljava/lang/String;)V", "getPageUrl", "()Ljava/lang/String;", "getMessage", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class InteractiveFallback extends ExtractionResult {
            public static final int $stable = 0;
            private final String message;
            private final String pageUrl;

            public static /* synthetic */ InteractiveFallback copy$default(InteractiveFallback interactiveFallback, String str, String str2, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = interactiveFallback.pageUrl;
                }
                if ((i & 2) != 0) {
                    str2 = interactiveFallback.message;
                }
                return interactiveFallback.copy(str, str2);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getPageUrl() {
                return this.pageUrl;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final String getMessage() {
                return this.message;
            }

            public final InteractiveFallback copy(String pageUrl, String message) {
                Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
                Intrinsics.checkNotNullParameter(message, "message");
                return new InteractiveFallback(pageUrl, message);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof InteractiveFallback)) {
                    return false;
                }
                InteractiveFallback interactiveFallback = (InteractiveFallback) other;
                return Intrinsics.areEqual(this.pageUrl, interactiveFallback.pageUrl) && Intrinsics.areEqual(this.message, interactiveFallback.message);
            }

            public int hashCode() {
                return (this.pageUrl.hashCode() * 31) + this.message.hashCode();
            }

            public String toString() {
                return "InteractiveFallback(pageUrl=" + this.pageUrl + ", message=" + this.message + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public InteractiveFallback(String pageUrl, String message) {
                super(null);
                Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
                Intrinsics.checkNotNullParameter(message, "message");
                this.pageUrl = pageUrl;
                this.message = message;
            }

            public final String getPageUrl() {
                return this.pageUrl;
            }

            public final String getMessage() {
                return this.message;
            }
        }

        /* JADX INFO: compiled from: IframeVideoExtractor.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;", "message", "", "<init>", "(Ljava/lang/String;)V", "getMessage", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Error extends ExtractionResult {
            public static final int $stable = 0;
            private final String message;

            public static /* synthetic */ Error copy$default(Error error, String str, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = error.message;
                }
                return error.copy(str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getMessage() {
                return this.message;
            }

            public final Error copy(String message) {
                Intrinsics.checkNotNullParameter(message, "message");
                return new Error(message);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                return (other instanceof Error) && Intrinsics.areEqual(this.message, ((Error) other).message);
            }

            public int hashCode() {
                return this.message.hashCode();
            }

            public String toString() {
                return "Error(message=" + this.message + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Error(String message) {
                super(null);
                Intrinsics.checkNotNullParameter(message, "message");
                this.message = message;
            }

            public final String getMessage() {
                return this.message;
            }
        }
    }

    /* JADX INFO: renamed from: getWebView$app_release, reason: from getter */
    public final WebView getWebView() {
        return this.webView;
    }

    public final void setWebView$app_release(WebView webView) {
        this.webView = webView;
    }

    /* JADX INFO: renamed from: getGhostGeckoExtractor$app_release, reason: from getter */
    public final GhostGeckoExtractor getGhostGeckoExtractor() {
        return this.ghostGeckoExtractor;
    }

    public final void setGhostGeckoExtractor$app_release(GhostGeckoExtractor ghostGeckoExtractor) {
        this.ghostGeckoExtractor = ghostGeckoExtractor;
    }

    /* JADX INFO: renamed from: getCustomView$app_release, reason: from getter */
    public final View getCustomView() {
        return this.customView;
    }

    public final void setCustomView$app_release(View view) {
        this.customView = view;
    }

    /* JADX INFO: renamed from: getCustomViewContainer$app_release, reason: from getter */
    public final FrameLayout getCustomViewContainer() {
        return this.customViewContainer;
    }

    public final void setCustomViewContainer$app_release(FrameLayout frameLayout) {
        this.customViewContainer = frameLayout;
    }

    /* JADX INFO: renamed from: getCustomViewCallback$app_release, reason: from getter */
    public final WebChromeClient.CustomViewCallback getCustomViewCallback() {
        return this.customViewCallback;
    }

    public final void setCustomViewCallback$app_release(WebChromeClient.CustomViewCallback customViewCallback) {
        this.customViewCallback = customViewCallback;
    }

    /* JADX INFO: renamed from: getMainHandler$app_release, reason: from getter */
    public final Handler getMainHandler() {
        return this.mainHandler;
    }

    public final Function1<ExtractionResult, Unit> getResultCallback$app_release() {
        return this.resultCallback;
    }

    public final void setResultCallback$app_release(Function1<? super ExtractionResult, Unit> function1) {
        this.resultCallback = function1;
    }

    public final Function1<String, Unit> getProgressCallback$app_release() {
        return this.progressCallback;
    }

    public final void setProgressCallback$app_release(Function1<? super String, Unit> function1) {
        this.progressCallback = function1;
    }

    /* JADX INFO: renamed from: isExtracted$app_release, reason: from getter */
    public final boolean getIsExtracted() {
        return this.isExtracted;
    }

    public final void setExtracted$app_release(boolean z) {
        this.isExtracted = z;
    }

    /* JADX INFO: renamed from: getIframeUrl$app_release, reason: from getter */
    public final String getIframeUrl() {
        return this.iframeUrl;
    }

    public final void setIframeUrl$app_release(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.iframeUrl = str;
    }

    /* JADX INFO: renamed from: getCurrentPageUrl$app_release, reason: from getter */
    public final String getCurrentPageUrl() {
        return this.currentPageUrl;
    }

    public final void setCurrentPageUrl$app_release(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.currentPageUrl = str;
    }

    public final Map<String, String> getInitialRequestHeaders$app_release() {
        return this.initialRequestHeaders;
    }

    public final void setInitialRequestHeaders$app_release(Map<String, String> map) {
        Intrinsics.checkNotNullParameter(map, "<set-?>");
        this.initialRequestHeaders = map;
    }

    /* JADX INFO: renamed from: getFollowUpDepth$app_release, reason: from getter */
    public final int getFollowUpDepth() {
        return this.followUpDepth;
    }

    public final void setFollowUpDepth$app_release(int i) {
        this.followUpDepth = i;
    }

    public final CopyOnWriteArrayList<CapturedUrl> getCapturedVideoUrls$app_release() {
        return this.capturedVideoUrls;
    }

    public final CopyOnWriteArrayList<ExtractedSubtitle> getCapturedSubtitles$app_release() {
        return this.capturedSubtitles;
    }

    public final CopyOnWriteArrayList<FollowUpPage> getQueuedFollowUpPages$app_release() {
        return this.queuedFollowUpPages;
    }

    public final CopyOnWriteArrayList<String> getVisitedPageUrls$app_release() {
        return this.visitedPageUrls;
    }

    public final CopyOnWriteArrayList<String> getBlockedFollowUpUrls$app_release() {
        return this.blockedFollowUpUrls;
    }

    public final CopyOnWriteArrayList<String> getRejectedVideoUrls$app_release() {
        return this.rejectedVideoUrls;
    }

    public final CopyOnWriteArrayList<WebView> getPopupWebViews$app_release() {
        return this.popupWebViews;
    }

    public final ConcurrentHashMap.KeySetView<String, Boolean> getResolvingPhpUrls$app_release() {
        return this.resolvingPhpUrls;
    }

    public final ConcurrentHashMap.KeySetView<String, Boolean> getResolvedPhpUrls$app_release() {
        return this.resolvedPhpUrls;
    }

    public final ConcurrentHashMap<String, Long> getPhpResolveRetryAfterMs$app_release() {
        return this.phpResolveRetryAfterMs;
    }

    /* JADX INFO: compiled from: IframeVideoExtractor.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010$\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0014\b\u0002\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0006HÆ\u0003J\u0015\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\bHÆ\u0003J=\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\u0014\b\u0002\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\bHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u0006HÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u001d\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;", "", ImagesContract.URL, "", "source", "priority", "", "headers", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V", "getUrl", "()Ljava/lang/String;", "getSource", "getPriority", "()I", "getHeaders", "()Ljava/util/Map;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class CapturedUrl {
        public static final int $stable = 8;
        private final Map<String, String> headers;
        private final int priority;
        private final String source;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ CapturedUrl copy$default(CapturedUrl capturedUrl, String str, String str2, int i, Map map, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = capturedUrl.url;
            }
            if ((i2 & 2) != 0) {
                str2 = capturedUrl.source;
            }
            if ((i2 & 4) != 0) {
                i = capturedUrl.priority;
            }
            if ((i2 & 8) != 0) {
                map = capturedUrl.headers;
            }
            return capturedUrl.copy(str, str2, i, map);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSource() {
            return this.source;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getPriority() {
            return this.priority;
        }

        public final Map<String, String> component4() {
            return this.headers;
        }

        public final CapturedUrl copy(String url, String source, int priority, Map<String, String> headers) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(source, "source");
            Intrinsics.checkNotNullParameter(headers, "headers");
            return new CapturedUrl(url, source, priority, headers);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CapturedUrl)) {
                return false;
            }
            CapturedUrl capturedUrl = (CapturedUrl) other;
            return Intrinsics.areEqual(this.url, capturedUrl.url) && Intrinsics.areEqual(this.source, capturedUrl.source) && this.priority == capturedUrl.priority && Intrinsics.areEqual(this.headers, capturedUrl.headers);
        }

        public int hashCode() {
            return (((((this.url.hashCode() * 31) + this.source.hashCode()) * 31) + Integer.hashCode(this.priority)) * 31) + this.headers.hashCode();
        }

        public String toString() {
            return "CapturedUrl(url=" + this.url + ", source=" + this.source + ", priority=" + this.priority + ", headers=" + this.headers + ")";
        }

        public CapturedUrl(String url, String source, int i, Map<String, String> headers) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(source, "source");
            Intrinsics.checkNotNullParameter(headers, "headers");
            this.url = url;
            this.source = source;
            this.priority = i;
            this.headers = headers;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getSource() {
            return this.source;
        }

        public final int getPriority() {
            return this.priority;
        }

        public /* synthetic */ CapturedUrl(String str, String str2, int i, Map map, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, i, (i2 & 8) != 0 ? MapsKt.emptyMap() : map);
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }
    }

    /* JADX INFO: compiled from: IframeVideoExtractor.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001BA\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0006HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\tHÆ\u0003JI\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\tHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u0006HÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u001d\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;", "", ImagesContract.URL, "", "source", "priority", "", "refererUrl", "headers", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;)V", "getUrl", "()Ljava/lang/String;", "getSource", "getPriority", "()I", "getRefererUrl", "getHeaders", "()Ljava/util/Map;", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class FollowUpPage {
        public static final int $stable = 8;
        private final Map<String, String> headers;
        private final int priority;
        private final String refererUrl;
        private final String source;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ FollowUpPage copy$default(FollowUpPage followUpPage, String str, String str2, int i, String str3, Map map, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = followUpPage.url;
            }
            if ((i2 & 2) != 0) {
                str2 = followUpPage.source;
            }
            if ((i2 & 4) != 0) {
                i = followUpPage.priority;
            }
            if ((i2 & 8) != 0) {
                str3 = followUpPage.refererUrl;
            }
            if ((i2 & 16) != 0) {
                map = followUpPage.headers;
            }
            Map map2 = map;
            int i3 = i;
            return followUpPage.copy(str, str2, i3, str3, map2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSource() {
            return this.source;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getPriority() {
            return this.priority;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getRefererUrl() {
            return this.refererUrl;
        }

        public final Map<String, String> component5() {
            return this.headers;
        }

        public final FollowUpPage copy(String url, String source, int priority, String refererUrl, Map<String, String> headers) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(source, "source");
            Intrinsics.checkNotNullParameter(headers, "headers");
            return new FollowUpPage(url, source, priority, refererUrl, headers);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FollowUpPage)) {
                return false;
            }
            FollowUpPage followUpPage = (FollowUpPage) other;
            return Intrinsics.areEqual(this.url, followUpPage.url) && Intrinsics.areEqual(this.source, followUpPage.source) && this.priority == followUpPage.priority && Intrinsics.areEqual(this.refererUrl, followUpPage.refererUrl) && Intrinsics.areEqual(this.headers, followUpPage.headers);
        }

        public int hashCode() {
            int iHashCode = ((((this.url.hashCode() * 31) + this.source.hashCode()) * 31) + Integer.hashCode(this.priority)) * 31;
            String str = this.refererUrl;
            return ((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.headers.hashCode();
        }

        public String toString() {
            return "FollowUpPage(url=" + this.url + ", source=" + this.source + ", priority=" + this.priority + ", refererUrl=" + this.refererUrl + ", headers=" + this.headers + ")";
        }

        public FollowUpPage(String url, String source, int i, String str, Map<String, String> headers) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(source, "source");
            Intrinsics.checkNotNullParameter(headers, "headers");
            this.url = url;
            this.source = source;
            this.priority = i;
            this.refererUrl = str;
            this.headers = headers;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getSource() {
            return this.source;
        }

        public final int getPriority() {
            return this.priority;
        }

        public final String getRefererUrl() {
            return this.refererUrl;
        }

        public /* synthetic */ FollowUpPage(String str, String str2, int i, String str3, Map map, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, i, (i2 & 8) != 0 ? null : str3, (i2 & 16) != 0 ? MapsKt.emptyMap() : map);
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }
    }

    /* JADX INFO: compiled from: IframeVideoExtractor.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0014\b\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\u0015\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0007HÆ\u0003J3\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\u0014\b\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0007HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u001d\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/IframeVideoExtractor$ValidatedVideoCandidate;", "", ImagesContract.URL, "", "detectedFormat", "Lcom/gunes/tv/MediaSourceType;", "extraHeaders", "", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)V", "getUrl", "()Ljava/lang/String;", "getDetectedFormat", "()Lcom/gunes/tv/MediaSourceType;", "getExtraHeaders", "()Ljava/util/Map;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ValidatedVideoCandidate {
        public static final int $stable = 8;
        private final MediaSourceType detectedFormat;
        private final Map<String, String> extraHeaders;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ValidatedVideoCandidate copy$default(ValidatedVideoCandidate validatedVideoCandidate, String str, MediaSourceType mediaSourceType, Map map, int i, Object obj) {
            if ((i & 1) != 0) {
                str = validatedVideoCandidate.url;
            }
            if ((i & 2) != 0) {
                mediaSourceType = validatedVideoCandidate.detectedFormat;
            }
            if ((i & 4) != 0) {
                map = validatedVideoCandidate.extraHeaders;
            }
            return validatedVideoCandidate.copy(str, mediaSourceType, map);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final MediaSourceType getDetectedFormat() {
            return this.detectedFormat;
        }

        public final Map<String, String> component3() {
            return this.extraHeaders;
        }

        public final ValidatedVideoCandidate copy(String url, MediaSourceType detectedFormat, Map<String, String> extraHeaders) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(detectedFormat, "detectedFormat");
            Intrinsics.checkNotNullParameter(extraHeaders, "extraHeaders");
            return new ValidatedVideoCandidate(url, detectedFormat, extraHeaders);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ValidatedVideoCandidate)) {
                return false;
            }
            ValidatedVideoCandidate validatedVideoCandidate = (ValidatedVideoCandidate) other;
            return Intrinsics.areEqual(this.url, validatedVideoCandidate.url) && this.detectedFormat == validatedVideoCandidate.detectedFormat && Intrinsics.areEqual(this.extraHeaders, validatedVideoCandidate.extraHeaders);
        }

        public int hashCode() {
            return (((this.url.hashCode() * 31) + this.detectedFormat.hashCode()) * 31) + this.extraHeaders.hashCode();
        }

        public String toString() {
            return "ValidatedVideoCandidate(url=" + this.url + ", detectedFormat=" + this.detectedFormat + ", extraHeaders=" + this.extraHeaders + ")";
        }

        public ValidatedVideoCandidate(String url, MediaSourceType detectedFormat, Map<String, String> extraHeaders) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(detectedFormat, "detectedFormat");
            Intrinsics.checkNotNullParameter(extraHeaders, "extraHeaders");
            this.url = url;
            this.detectedFormat = detectedFormat;
            this.extraHeaders = extraHeaders;
        }

        public final String getUrl() {
            return this.url;
        }

        public final MediaSourceType getDetectedFormat() {
            return this.detectedFormat;
        }

        public /* synthetic */ ValidatedVideoCandidate(String str, MediaSourceType mediaSourceType, Map map, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, mediaSourceType, (i & 4) != 0 ? MapsKt.emptyMap() : map);
        }

        public final Map<String, String> getExtraHeaders() {
            return this.extraHeaders;
        }
    }

    /* JADX INFO: renamed from: getJsScanCount$app_release, reason: from getter */
    public final int getJsScanCount() {
        return this.jsScanCount;
    }

    public final void setJsScanCount$app_release(int i) {
        this.jsScanCount = i;
    }

    /* JADX INFO: renamed from: getTimeoutRunnable$app_release, reason: from getter */
    public final Runnable getTimeoutRunnable() {
        return this.timeoutRunnable;
    }

    public final void setTimeoutRunnable$app_release(Runnable runnable) {
        this.timeoutRunnable = runnable;
    }

    /* JADX INFO: renamed from: getPendingDeliveryRunnable$app_release, reason: from getter */
    public final Runnable getPendingDeliveryRunnable() {
        return this.pendingDeliveryRunnable;
    }

    public final void setPendingDeliveryRunnable$app_release(Runnable runnable) {
        this.pendingDeliveryRunnable = runnable;
    }

    /* JADX INFO: renamed from: getPendingPageNavigationRunnable$app_release, reason: from getter */
    public final Runnable getPendingPageNavigationRunnable() {
        return this.pendingPageNavigationRunnable;
    }

    public final void setPendingPageNavigationRunnable$app_release(Runnable runnable) {
        this.pendingPageNavigationRunnable = runnable;
    }

    /* JADX INFO: renamed from: getFunMessageRunnable$app_release, reason: from getter */
    public final Runnable getFunMessageRunnable() {
        return this.funMessageRunnable;
    }

    public final void setFunMessageRunnable$app_release(Runnable runnable) {
        this.funMessageRunnable = runnable;
    }

    /* JADX INFO: renamed from: getFunMessageIndex$app_release, reason: from getter */
    public final int getFunMessageIndex() {
        return this.funMessageIndex;
    }

    public final void setFunMessageIndex$app_release(int i) {
        this.funMessageIndex = i;
    }

    /* JADX INFO: renamed from: getLastBlockedScriptPageUrl$app_release, reason: from getter */
    public final String getLastBlockedScriptPageUrl() {
        return this.lastBlockedScriptPageUrl;
    }

    public final void setLastBlockedScriptPageUrl$app_release(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.lastBlockedScriptPageUrl = str;
    }

    /* JADX INFO: renamed from: getActiveFollowUpTargetUrl$app_release, reason: from getter */
    public final String getActiveFollowUpTargetUrl() {
        return this.activeFollowUpTargetUrl;
    }

    public final void setActiveFollowUpTargetUrl$app_release(String str) {
        this.activeFollowUpTargetUrl = str;
    }

    /* JADX INFO: renamed from: getLastProxiedFrameUrl$app_release, reason: from getter */
    public final String getLastProxiedFrameUrl() {
        return this.lastProxiedFrameUrl;
    }

    public final void setLastProxiedFrameUrl$app_release(String str) {
        this.lastProxiedFrameUrl = str;
    }

    /* JADX INFO: renamed from: getDetectedPlayerIframeUrl$app_release, reason: from getter */
    public final String getDetectedPlayerIframeUrl() {
        return this.detectedPlayerIframeUrl;
    }

    public final void setDetectedPlayerIframeUrl$app_release(String str) {
        this.detectedPlayerIframeUrl = str;
    }

    /* JADX INFO: renamed from: getJavascriptScanningStarted$app_release, reason: from getter */
    public final boolean getJavascriptScanningStarted() {
        return this.javascriptScanningStarted;
    }

    public final void setJavascriptScanningStarted$app_release(boolean z) {
        this.javascriptScanningStarted = z;
    }

    /* JADX INFO: renamed from: getSubtitleHintFetchStarted$app_release, reason: from getter */
    public final boolean getSubtitleHintFetchStarted() {
        return this.subtitleHintFetchStarted;
    }

    public final void setSubtitleHintFetchStarted$app_release(boolean z) {
        this.subtitleHintFetchStarted = z;
    }

    /* JADX INFO: renamed from: getResolvedIframeUserAgent$app_release, reason: from getter */
    public final String getResolvedIframeUserAgent() {
        return this.resolvedIframeUserAgent;
    }

    public final void setResolvedIframeUserAgent$app_release(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.resolvedIframeUserAgent = str;
    }

    /* JADX INFO: renamed from: getCandidateValidationInProgress$app_release, reason: from getter */
    public final boolean getCandidateValidationInProgress() {
        return this.candidateValidationInProgress;
    }

    public final void setCandidateValidationInProgress$app_release(boolean z) {
        this.candidateValidationInProgress = z;
    }

    /* JADX INFO: renamed from: getExtractionStartedAtMs$app_release, reason: from getter */
    public final long getExtractionStartedAtMs() {
        return this.extractionStartedAtMs;
    }

    public final void setExtractionStartedAtMs$app_release(long j) {
        this.extractionStartedAtMs = j;
    }

    /* JADX INFO: renamed from: getActiveExtractionTier$app_release, reason: from getter */
    public final String getActiveExtractionTier() {
        return this.activeExtractionTier;
    }

    public final void setActiveExtractionTier$app_release(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.activeExtractionTier = str;
    }

    public final List<String> getFunLoadingMessages$app_release() {
        return (List) this.funLoadingMessages.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List funLoadingMessages_delegate$lambda$0(IframeVideoExtractor iframeVideoExtractor) {
        String[] stringArray = iframeVideoExtractor.context.getResources().getStringArray(R.array.iframe_fun_loading_messages);
        Intrinsics.checkNotNullExpressionValue(stringArray, "getStringArray(...)");
        return ArraysKt.toList(stringArray);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void extract$default(IframeVideoExtractor iframeVideoExtractor, String str, Map map, boolean z, Function1 function1, Function1 function2, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        Map map2 = map;
        if ((i & 4) != 0) {
            z = false;
        }
        boolean z2 = z;
        if ((i & 8) != 0) {
            function1 = null;
        }
        iframeVideoExtractor.extract(str, map2, z2, function1, function2);
    }

    public final void extract(String iframeUrl, Map<String, String> initialHeaders, boolean bypassCache, Function1<? super String, Unit> onProgress, Function1<? super ExtractionResult, Unit> callback) {
        Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        Intrinsics.checkNotNullParameter(callback, "callback");
        this.iframeUrl = iframeUrl;
        this.currentPageUrl = iframeUrl;
        this.initialRequestHeaders = initialHeaders;
        this.resultCallback = callback;
        this.progressCallback = onProgress;
        boolean z = false;
        this.isExtracted = false;
        this.followUpDepth = 0;
        this.capturedVideoUrls.clear();
        this.capturedSubtitles.clear();
        this.queuedFollowUpPages.clear();
        this.visitedPageUrls.clear();
        this.blockedFollowUpUrls.clear();
        this.rejectedVideoUrls.clear();
        this.resolvingPhpUrls.clear();
        this.resolvedPhpUrls.clear();
        this.phpResolveRetryAfterMs.clear();
        this.visitedPageUrls.add(iframeUrl);
        this.jsScanCount = 0;
        this.lastBlockedScriptPageUrl = "";
        this.activeFollowUpTargetUrl = null;
        this.lastProxiedFrameUrl = null;
        this.detectedPlayerIframeUrl = null;
        this.javascriptScanningStarted = false;
        this.subtitleHintFetchStarted = false;
        this.candidateValidationInProgress = false;
        this.extractionStartedAtMs = System.currentTimeMillis();
        this.activeExtractionTier = "GHOST_GECKOVIEW";
        IframeVideoExtractorNavigationKt.cancelPendingPageNavigation(this);
        GhostGeckoExtractor ghostGeckoExtractor = this.ghostGeckoExtractor;
        if (ghostGeckoExtractor != null) {
            ghostGeckoExtractor.release();
        }
        this.ghostGeckoExtractor = null;
        Log.d("IframeExtractor", "═══════════════════════════════════════════");
        Log.d("IframeExtractor", "🎬 Iframe Video Çıkarma Başlatıldı (Evrensel Hayalet Motor - GeckoView)");
        Log.d("IframeExtractor", "📎 URL: " + iframeUrl);
        Log.d("IframeExtractor", "═══════════════════════════════════════════");
        if (!bypassCache) {
            ExtractionResult.Success cachedStream = IframeResolverPipeline.INSTANCE.getCachedStream(iframeUrl);
            if (cachedStream != null) {
                List<ExtractedSubtitle> subtitles = cachedStream.getSubtitles();
                if (!(subtitles instanceof Collection) || !subtitles.isEmpty()) {
                    for (ExtractedSubtitle extractedSubtitle : subtitles) {
                        if (Intrinsics.areEqual(extractedSubtitle.getLabel(), "Bilinmeyen") || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(extractedSubtitle.getLabel())) {
                            z = true;
                            break;
                        }
                    }
                }
                if (!cachedStream.getSubtitles().isEmpty() && !z) {
                    this.activeExtractionTier = "TIER0_CACHE";
                    deliverResult$app_release(cachedStream);
                    return;
                }
                ResolvedStreamCandidate resolvedStreamCandidateTryResolveNativeSync = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(iframeUrl, initialHeaders);
                if (resolvedStreamCandidateTryResolveNativeSync != null && !resolvedStreamCandidateTryResolveNativeSync.getSubtitles().isEmpty()) {
                    List<ExtractedSubtitle> subtitles2 = resolvedStreamCandidateTryResolveNativeSync.getSubtitles();
                    if (!(subtitles2 instanceof Collection) || !subtitles2.isEmpty()) {
                        Iterator<T> it = subtitles2.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                ExtractedSubtitle extractedSubtitle2 = (ExtractedSubtitle) it.next();
                                if (Intrinsics.areEqual(extractedSubtitle2.getLabel(), "Bilinmeyen") || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(extractedSubtitle2.getLabel())) {
                                }
                            }
                        }
                    }
                    Log.d("IframeExtractor", "⚡ Önbellekteki altyazılar yetersizdi, yerel çözücü (" + resolvedStreamCandidateTryResolveNativeSync.getResolverId() + ") ile altyazılı güncellendi!");
                    String streamUrl = !StringsKt.isBlank(resolvedStreamCandidateTryResolveNativeSync.getStreamUrl()) ? resolvedStreamCandidateTryResolveNativeSync.getStreamUrl() : cachedStream.getVideoUrl();
                    Map<String, String> headers = resolvedStreamCandidateTryResolveNativeSync.getHeaders();
                    String detectedReferer = resolvedStreamCandidateTryResolveNativeSync.getDetectedReferer();
                    if (detectedReferer == null) {
                        detectedReferer = cachedStream.getDetectedReferer();
                    }
                    ExtractionResult.Success success = new ExtractionResult.Success(streamUrl, headers, detectedReferer, resolvedStreamCandidateTryResolveNativeSync.getDetectedFormat(), resolvedStreamCandidateTryResolveNativeSync.getSubtitles());
                    IframeResolverPipeline.INSTANCE.recordExtractionSuccess(this.context, iframeUrl, success, resolvedStreamCandidateTryResolveNativeSync.getResolverId(), 1L);
                    this.activeExtractionTier = resolvedStreamCandidateTryResolveNativeSync.getResolverId();
                    deliverResult$app_release(success);
                    return;
                }
                if (!z) {
                    this.activeExtractionTier = "TIER0_CACHE";
                    deliverResult$app_release(cachedStream);
                    return;
                }
                IframeResolverPipeline.invalidateCachedStream$default(IframeResolverPipeline.INSTANCE, iframeUrl, null, 2, null);
            }
        } else {
            IframeResolverPipeline.invalidateCachedStream$default(IframeResolverPipeline.INSTANCE, iframeUrl, null, 2, null);
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new AnonymousClass2(iframeUrl, initialHeaders, this, onProgress, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.IframeVideoExtractor$extract$2, reason: invalid class name */
    /* JADX INFO: compiled from: IframeVideoExtractor.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.IframeVideoExtractor$extract$2", f = "IframeVideoExtractor.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $iframeUrl;
        final /* synthetic */ Map<String, String> $initialHeaders;
        final /* synthetic */ Function1<String, Unit> $onProgress;
        int label;
        final /* synthetic */ IframeVideoExtractor this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass2(String str, Map<String, String> map, IframeVideoExtractor iframeVideoExtractor, Function1<? super String, Unit> function1, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$iframeUrl = str;
            this.$initialHeaders = map;
            this.this$0 = iframeVideoExtractor;
            this.$onProgress = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$iframeUrl, this.$initialHeaders, this.this$0, this.$onProgress, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            final ResolvedStreamCandidate resolvedStreamCandidateTryResolveNativeSync = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(this.$iframeUrl, this.$initialHeaders);
            if (resolvedStreamCandidateTryResolveNativeSync != null && !StringsKt.isBlank(resolvedStreamCandidateTryResolveNativeSync.getStreamUrl())) {
                Log.d("IframeExtractor", "⚡ Tier 1 Yerel Çözücü (" + resolvedStreamCandidateTryResolveNativeSync.getResolverId() + ") akışı başarıyla çözdü: " + StringsKt.take(resolvedStreamCandidateTryResolveNativeSync.getStreamUrl(), 120));
                final ExtractionResult.Success success = new ExtractionResult.Success(resolvedStreamCandidateTryResolveNativeSync.getStreamUrl(), resolvedStreamCandidateTryResolveNativeSync.getHeaders(), resolvedStreamCandidateTryResolveNativeSync.getDetectedReferer(), resolvedStreamCandidateTryResolveNativeSync.getDetectedFormat(), resolvedStreamCandidateTryResolveNativeSync.getSubtitles());
                IframeResolverPipeline.INSTANCE.recordExtractionSuccess(this.this$0.getContext(), this.$iframeUrl, success, resolvedStreamCandidateTryResolveNativeSync.getResolverId(), System.currentTimeMillis() - this.this$0.getExtractionStartedAtMs());
                Handler mainHandler = this.this$0.getMainHandler();
                final IframeVideoExtractor iframeVideoExtractor = this.this$0;
                mainHandler.post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        IframeVideoExtractor.AnonymousClass2.invokeSuspend$lambda$0(iframeVideoExtractor, resolvedStreamCandidateTryResolveNativeSync, success);
                    }
                });
                return Unit.INSTANCE;
            }
            Handler mainHandler2 = this.this$0.getMainHandler();
            final IframeVideoExtractor iframeVideoExtractor2 = this.this$0;
            final String str = this.$iframeUrl;
            final Map<String, String> map = this.$initialHeaders;
            final Function1<String, Unit> function1 = this.$onProgress;
            mainHandler2.post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractor$extract$2$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractor.AnonymousClass2.invokeSuspend$lambda$1(iframeVideoExtractor2, str, map, function1);
                }
            });
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0(IframeVideoExtractor iframeVideoExtractor, ResolvedStreamCandidate resolvedStreamCandidate, ExtractionResult.Success success) {
            if (iframeVideoExtractor.getIsExtracted()) {
                return;
            }
            iframeVideoExtractor.setActiveExtractionTier$app_release(resolvedStreamCandidate.getResolverId());
            iframeVideoExtractor.deliverResult$app_release(success);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$1(final IframeVideoExtractor iframeVideoExtractor, String str, Map map, Function1 function1) {
            if (iframeVideoExtractor.getIsExtracted()) {
                return;
            }
            iframeVideoExtractor.stopFunMessages$app_release();
            iframeVideoExtractor.startFunMessages$app_release();
            GhostGeckoExtractor ghostGeckoExtractor = new GhostGeckoExtractor(iframeVideoExtractor.getContext(), iframeVideoExtractor.getParentView());
            iframeVideoExtractor.setGhostGeckoExtractor$app_release(ghostGeckoExtractor);
            if (ghostGeckoExtractor.startExtraction(str, map, function1, new Function1() { // from class: com.gunes.tv.IframeVideoExtractor$extract$2$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return IframeVideoExtractor.AnonymousClass2.invokeSuspend$lambda$1$0(iframeVideoExtractor, (IframeVideoExtractor.ExtractionResult) obj);
                }
            })) {
                return;
            }
            Log.e("IframeExtractor", "❌ GhostGeckoView başlatılamadı: " + str);
            GhostGeckoExtractor ghostGeckoExtractor2 = iframeVideoExtractor.getGhostGeckoExtractor();
            if (ghostGeckoExtractor2 != null) {
                ghostGeckoExtractor2.release();
            }
            iframeVideoExtractor.setGhostGeckoExtractor$app_release(null);
            String string = iframeVideoExtractor.getContext().getString(R.string.iframe_extract_timeout);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            iframeVideoExtractor.deliverResult$app_release(new ExtractionResult.Error(string));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$1$0(IframeVideoExtractor iframeVideoExtractor, ExtractionResult extractionResult) {
            if (iframeVideoExtractor.getIsExtracted()) {
                return Unit.INSTANCE;
            }
            iframeVideoExtractor.setActiveExtractionTier$app_release("GHOST_GECKOVIEW");
            iframeVideoExtractor.deliverResult$app_release(extractionResult);
            return Unit.INSTANCE;
        }
    }

    public final void startStealthWebViewFallback$app_release(final String targetUrl, final Map<String, String> headers) {
        Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        this.mainHandler.post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractor$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractor.startStealthWebViewFallback$lambda$0(this.f$0, targetUrl, headers);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startStealthWebViewFallback$lambda$0(IframeVideoExtractor iframeVideoExtractor, String str, Map map) {
        if (iframeVideoExtractor.isExtracted) {
            return;
        }
        try {
            iframeVideoExtractor.activeExtractionTier = "STEALTH_WEBVIEW";
            IframeVideoExtractorWebViewKt.setupWebView(iframeVideoExtractor);
            iframeVideoExtractor.loadPageSafely$app_release(str, map);
            iframeVideoExtractor.startTimeoutWatcher$app_release();
        } catch (Exception e) {
            Log.e("IframeExtractor", "WebView başlatılamadı: " + e.getMessage(), e);
            Context context = iframeVideoExtractor.context;
            int i = R.string.iframe_extract_webview_init_error_format;
            String message = e.getMessage();
            if (message == null) {
                message = iframeVideoExtractor.context.getString(R.string.common_unknown);
                Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
            }
            String string = context.getString(i, message);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            iframeVideoExtractor.deliverResult$app_release(new ExtractionResult.Error(string));
        }
    }

    public final void deliverResult$app_release(final ExtractionResult result) {
        Intrinsics.checkNotNullParameter(result, "result");
        if (this.isExtracted) {
            return;
        }
        this.isExtracted = true;
        Runnable runnable = this.timeoutRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        Runnable runnable2 = this.pendingDeliveryRunnable;
        if (runnable2 != null) {
            this.mainHandler.removeCallbacks(runnable2);
        }
        IframeVideoExtractorNavigationKt.cancelPendingPageNavigation(this);
        this.pendingDeliveryRunnable = null;
        stopFunMessages$app_release();
        this.mainHandler.post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractor$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractor.deliverResult$lambda$2(this.f$0, result);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void deliverResult$lambda$2(IframeVideoExtractor iframeVideoExtractor, ExtractionResult extractionResult) {
        try {
            WebView webView = iframeVideoExtractor.webView;
            if (webView != null) {
                webView.evaluateJavascript("(function(){ try { if (window.__videoExtractorGateInterval) { clearInterval(window.__videoExtractorGateInterval); window.__videoExtractorGateInterval = null; } } catch(e){} })();", null);
            }
        } catch (Exception unused) {
        }
        if (extractionResult instanceof ExtractionResult.Success) {
            if (!Intrinsics.areEqual(iframeVideoExtractor.activeExtractionTier, "TIER0_CACHE")) {
                IframeResolverPipeline.INSTANCE.recordExtractionSuccess(iframeVideoExtractor.context, iframeVideoExtractor.iframeUrl, (ExtractionResult.Success) extractionResult, iframeVideoExtractor.activeExtractionTier, RangesKt.coerceAtLeast(System.currentTimeMillis() - iframeVideoExtractor.extractionStartedAtMs, 1L));
            }
            GhostGeckoExtractor ghostGeckoExtractor = iframeVideoExtractor.ghostGeckoExtractor;
            if (ghostGeckoExtractor != null) {
                ghostGeckoExtractor.release();
            }
            iframeVideoExtractor.ghostGeckoExtractor = null;
            IframeVideoExtractorWebViewKt.cleanupWebView(iframeVideoExtractor);
        } else if (extractionResult instanceof ExtractionResult.InteractiveFallback) {
            IframeResolverPipeline.INSTANCE.recordExtractionFailure(iframeVideoExtractor.context, iframeVideoExtractor.iframeUrl);
            GhostGeckoExtractor ghostGeckoExtractor2 = iframeVideoExtractor.ghostGeckoExtractor;
            if (ghostGeckoExtractor2 != null) {
                ghostGeckoExtractor2.release();
            }
            iframeVideoExtractor.ghostGeckoExtractor = null;
        } else {
            IframeResolverPipeline.INSTANCE.recordExtractionFailure(iframeVideoExtractor.context, iframeVideoExtractor.iframeUrl);
            GhostGeckoExtractor ghostGeckoExtractor3 = iframeVideoExtractor.ghostGeckoExtractor;
            if (ghostGeckoExtractor3 != null) {
                ghostGeckoExtractor3.release();
            }
            iframeVideoExtractor.ghostGeckoExtractor = null;
            IframeVideoExtractorWebViewKt.cleanupWebView(iframeVideoExtractor);
        }
        Function1<? super ExtractionResult, Unit> function1 = iframeVideoExtractor.resultCallback;
        iframeVideoExtractor.resultCallback = null;
        iframeVideoExtractor.progressCallback = null;
        if (function1 != null) {
            function1.invoke(extractionResult);
        }
    }

    public final void applyInteractiveMode() {
        this.mainHandler.post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractor$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractor.applyInteractiveMode$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyInteractiveMode$lambda$0(IframeVideoExtractor iframeVideoExtractor) {
        WebView webView = iframeVideoExtractor.webView;
        if (webView != null) {
            IframeVideoExtractorWebViewKt.applyDebugVisibleExtractorState(webView);
            webView.bringToFront();
            webView.requestFocus(130);
        }
    }

    public final void startTimeoutWatcher$app_release() {
        Runnable runnable = this.timeoutRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        Runnable runnable2 = new Runnable() { // from class: com.gunes.tv.IframeVideoExtractor$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractor.startTimeoutWatcher$lambda$1(this.f$0);
            }
        };
        this.timeoutRunnable = runnable2;
        Handler handler = this.mainHandler;
        Intrinsics.checkNotNull(runnable2);
        handler.postDelayed(runnable2, 90000L);
        stopFunMessages$app_release();
        startFunMessages$app_release();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startTimeoutWatcher$lambda$1(IframeVideoExtractor iframeVideoExtractor) {
        if (iframeVideoExtractor.isExtracted) {
            return;
        }
        if (!iframeVideoExtractor.capturedVideoUrls.isEmpty()) {
            Log.w("IframeExtractor", "⏰ Zaman aşımı ama video var → En iyi sonuç teslim ediliyor");
            IframeVideoExtractorResultKt.deliverBestResult(iframeVideoExtractor);
            return;
        }
        if (!iframeVideoExtractor.queuedFollowUpPages.isEmpty() && iframeVideoExtractor.followUpDepth < 8) {
            Log.w("IframeExtractor", "Timeout reached with pending follow-up pages, forcing deep navigation");
            IframeVideoExtractorNavigationKt.scheduleFollowUpNavigation(iframeVideoExtractor, true);
            iframeVideoExtractor.startTimeoutWatcher$app_release();
        } else {
            if (iframeVideoExtractor.webView != null) {
                Log.w("IframeExtractor", "⏰ Zaman aşımı! Etkileşimli web oynatıcı (Tier 3) devreye alınıyor...");
                String str = iframeVideoExtractor.currentPageUrl;
                if (StringsKt.isBlank(str)) {
                    str = iframeVideoExtractor.iframeUrl;
                }
                String string = iframeVideoExtractor.context.getString(R.string.iframe_extract_timeout);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                iframeVideoExtractor.deliverResult$app_release(new ExtractionResult.InteractiveFallback(str, string));
                return;
            }
            Log.e("IframeExtractor", "⏰ Zaman aşımı! Hiç video URL bulunamadı.");
            String string2 = iframeVideoExtractor.context.getString(R.string.iframe_extract_timeout);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            iframeVideoExtractor.deliverResult$app_release(new ExtractionResult.Error(string2));
        }
    }

    public final void startFunMessages$app_release() {
        if (this.progressCallback == null) {
            return;
        }
        this.funMessageIndex = RangesKt.random(RangesKt.until(0, getFunLoadingMessages$app_release().size()), Random.INSTANCE);
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.IframeVideoExtractor$startFunMessages$1
            @Override // java.lang.Runnable
            public void run() {
                if (this.this$0.getIsExtracted()) {
                    return;
                }
                String str = this.this$0.getFunLoadingMessages$app_release().get(this.this$0.getFunMessageIndex() % this.this$0.getFunLoadingMessages$app_release().size());
                Function1<String, Unit> progressCallback$app_release = this.this$0.getProgressCallback$app_release();
                if (progressCallback$app_release != null) {
                    Intrinsics.checkNotNull(str);
                    progressCallback$app_release.invoke(str);
                }
                this.this$0.setFunMessageIndex$app_release(this.this$0.getFunMessageIndex() + 1);
                this.this$0.getMainHandler().postDelayed(this, 4000L);
            }
        };
        this.funMessageRunnable = runnable;
        Handler handler = this.mainHandler;
        Intrinsics.checkNotNull(runnable);
        handler.postDelayed(runnable, C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS);
    }

    public final void stopFunMessages$app_release() {
        Runnable runnable = this.funMessageRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        this.funMessageRunnable = null;
    }

    public final void release() {
        this.isExtracted = true;
        this.resultCallback = null;
        this.progressCallback = null;
        this.capturedVideoUrls.clear();
        this.capturedSubtitles.clear();
        this.queuedFollowUpPages.clear();
        this.visitedPageUrls.clear();
        this.initialRequestHeaders = MapsKt.emptyMap();
        this.lastProxiedFrameUrl = null;
        this.detectedPlayerIframeUrl = null;
        this.javascriptScanningStarted = false;
        this.subtitleHintFetchStarted = false;
        Runnable runnable = this.timeoutRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        Runnable runnable2 = this.pendingDeliveryRunnable;
        if (runnable2 != null) {
            this.mainHandler.removeCallbacks(runnable2);
        }
        IframeVideoExtractorNavigationKt.cancelPendingPageNavigation(this);
        stopFunMessages$app_release();
        this.mainHandler.removeCallbacksAndMessages(null);
        GhostGeckoExtractor ghostGeckoExtractor = this.ghostGeckoExtractor;
        if (ghostGeckoExtractor != null) {
            ghostGeckoExtractor.release();
        }
        this.ghostGeckoExtractor = null;
        IframeVideoExtractorWebViewKt.cleanupWebView(this);
    }

    public final void loadPageSafely$app_release(String targetUrl, Map<String, String> rawHeaders) {
        Object next;
        String str;
        Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
        Intrinsics.checkNotNullParameter(rawHeaders, "rawHeaders");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<String, String> entry : rawHeaders.entrySet()) {
            String key = entry.getKey();
            if (!StringsKt.equals(key, HttpHeaders.COOKIE, true) && !StringsKt.equals(key, "User-Agent", true)) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        LinkedHashMap linkedHashMap2 = linkedHashMap;
        Iterator<T> it = rawHeaders.entrySet().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.COOKIE, true));
        Map.Entry entry2 = (Map.Entry) next;
        if (entry2 != null && (str = (String) entry2.getValue()) != null && !StringsKt.isBlank(str)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                IframeVideoExtractor iframeVideoExtractor = this;
                CookieManager cookieManager = CookieManager.getInstance();
                cookieManager.setCookie(targetUrl, str);
                cookieManager.flush();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
        if (!linkedHashMap2.isEmpty()) {
            Log.d("IframeExtractor", "Temiz navigasyon başlıkları ile sayfa yükleniyor (" + linkedHashMap2.keySet() + "): " + StringsKt.take(targetUrl, 120));
            WebView webView = this.webView;
            if (webView != null) {
                webView.loadUrl(targetUrl, linkedHashMap2);
                return;
            }
            return;
        }
        WebView webView2 = this.webView;
        if (webView2 != null) {
            webView2.loadUrl(targetUrl);
        }
    }
}
