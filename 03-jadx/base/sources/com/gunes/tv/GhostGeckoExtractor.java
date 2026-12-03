package com.gunes.tv;

import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.MotionEvent;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import androidx.core.view.InputDeviceCompat;
import androidx.media3.extractor.text.cea.Cea608Decoder;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.random.Random;
import kotlin.ranges.IntRange;
import kotlin.ranges.LongRange;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.AllowOrDeny;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoRuntime;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.GeckoSessionSettings;
import org.mozilla.geckoview.GeckoView;
import org.mozilla.geckoview.MediaSession;
import org.mozilla.geckoview.WebExtension;

/* JADX INFO: compiled from: GhostGeckoExtractor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0086\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0010#\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\r\n\u0002\u0010\u0007\n\u0002\b\u000e\b\u0001\u0018\u0000 E2\u00020\u0001:\u0001EB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007JN\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u00122\u0012\u0010,\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\u00192\u0016\b\u0002\u0010-\u001a\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020 \u0018\u00010\u001f2\u0012\u0010.\u001a\u000e\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020 0\u001fJ$\u0010/\u001a\u00020 2\u0006\u00100\u001a\u00020\u00122\u0012\u00101\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\u0019H\u0002J\u0010\u00102\u001a\u00020 2\u0006\u00103\u001a\u00020\rH\u0002J\u0010\u00104\u001a\u00020 2\u0006\u00105\u001a\u00020$H\u0002J0\u00106\u001a\u00020 2\u0006\u00107\u001a\u0002082\u0006\u00109\u001a\u0002082\u0006\u0010:\u001a\u0002082\u0006\u0010;\u001a\u0002082\u0006\u0010<\u001a\u00020\u0012H\u0002J\u0018\u0010=\u001a\u00020*2\u0006\u0010>\u001a\u00020\u00122\u0006\u0010?\u001a\u00020\u0012H\u0002J\u0010\u0010@\u001a\u00020\u001d2\u0006\u0010+\u001a\u00020\u0012H\u0002J\u0010\u0010A\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0012H\u0002J\u0012\u0010B\u001a\u0004\u0018\u00010\u00122\u0006\u0010+\u001a\u00020\u0012H\u0002J\u0006\u0010C\u001a\u00020 J\b\u0010D\u001a\u00020 H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00160\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\u0019X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u00120\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\u001e\u001a\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020 \u0018\u00010\u001fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010!\u001a\u0010\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020 \u0018\u00010\u001fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010#\u001a\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020 0\u001fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010'\u001a\u0004\u0018\u00010&X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020&X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006F"}, d2 = {"Lcom/gunes/tv/GhostGeckoExtractor;", "", "context", "Landroid/content/Context;", "parentView", "Landroid/view/ViewGroup;", "<init>", "(Landroid/content/Context;Landroid/view/ViewGroup;)V", "mainHandler", "Landroid/os/Handler;", "geckoView", "Lorg/mozilla/geckoview/GeckoView;", "geckoSession", "Lorg/mozilla/geckoview/GeckoSession;", "isFinished", "Ljava/util/concurrent/atomic/AtomicBoolean;", "extractorModeAcquired", "initialTargetUrl", "", "currentActiveUrl", "detectedSubtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "pendingChildIframeUrl", "pendingChildIframeHeaders", "", "visitedIframeUrls", "", "iframeHopCount", "", "onProgressCallback", "Lkotlin/Function1;", "", "onResultCallback", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;", "extensionListener", "Lorg/json/JSONObject;", "timeoutRunnable", "Ljava/lang/Runnable;", "pendingPassiveCandidateRunnable", "followUpChildIframeRunnable", "startExtraction", "", ImagesContract.URL, "initialHeaders", "onProgress", "onResult", "loadUrlInSession", "targetUrl", "headers", "setupSessionDelegates", "session", "handleExtensionEvent", "json", "dispatchHardwareTapOnGeckoView", "cssX", "", "cssY", "viewportW", "viewportH", "reason", "shouldPreferIframeCandidate", "newUrl", "existingUrl", "scorePlayerIframeUrl", "isIgnoredIframe", "extractOrigin", "release", "cleanup", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GhostGeckoExtractor {
    private static final long EXTRACTION_TIMEOUT_MS = 60000;
    private static final long FOLLOW_UP_IFRAME_DELAY_MS = 7500;
    private static final int MAX_IFRAME_HOPS = 2;
    private static final String TAG = "GhostGeckoExtractor";
    private final Context context;
    private String currentActiveUrl;
    private List<IframeVideoExtractor.ExtractedSubtitle> detectedSubtitles;
    private final Function1<JSONObject, Unit> extensionListener;
    private final AtomicBoolean extractorModeAcquired;
    private final Runnable followUpChildIframeRunnable;
    private GeckoSession geckoSession;
    private GeckoView geckoView;
    private int iframeHopCount;
    private String initialTargetUrl;
    private final AtomicBoolean isFinished;
    private final Handler mainHandler;
    private Function1<? super String, Unit> onProgressCallback;
    private Function1<? super IframeVideoExtractor.ExtractionResult, Unit> onResultCallback;
    private final ViewGroup parentView;
    private Map<String, String> pendingChildIframeHeaders;
    private String pendingChildIframeUrl;
    private Runnable pendingPassiveCandidateRunnable;
    private final Runnable timeoutRunnable;
    private final Set<String> visitedIframeUrls;
    public static final int $stable = 8;

    public GhostGeckoExtractor(Context context, ViewGroup parentView) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(parentView, "parentView");
        this.context = context;
        this.parentView = parentView;
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.isFinished = new AtomicBoolean(false);
        this.extractorModeAcquired = new AtomicBoolean(false);
        this.initialTargetUrl = "";
        this.currentActiveUrl = "";
        this.detectedSubtitles = new ArrayList();
        this.pendingChildIframeHeaders = MapsKt.emptyMap();
        this.visitedIframeUrls = new LinkedHashSet();
        this.extensionListener = new Function1() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GhostGeckoExtractor.extensionListener$lambda$0(this.f$0, (JSONObject) obj);
            }
        };
        this.timeoutRunnable = new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$timeoutRunnable$1
            @Override // java.lang.Runnable
            public void run() {
                if (this.this$0.isFinished.get()) {
                    return;
                }
                String str = this.this$0.pendingChildIframeUrl;
                String str2 = str;
                if (str2 == null || StringsKt.isBlank(str2) || this.this$0.visitedIframeUrls.contains(str) || this.this$0.iframeHopCount >= 2) {
                    if (this.this$0.isFinished.compareAndSet(false, true)) {
                        Log.w("GhostGeckoExtractor", "⏱️ GhostGeckoExtractor zaman aşımı: " + this.this$0.initialTargetUrl + " (aktif: " + this.this$0.currentActiveUrl + ")");
                        this.this$0.cleanup();
                        Function1 function1 = this.this$0.onResultCallback;
                        if (function1 != null) {
                            function1.invoke(new IframeVideoExtractor.ExtractionResult.Error("Video akışı bulunamadı (Zaman aşımı)"));
                            return;
                        }
                        return;
                    }
                    return;
                }
                this.this$0.visitedIframeUrls.add(str);
                this.this$0.iframeHopCount++;
                this.this$0.pendingChildIframeUrl = null;
                Log.d("GhostGeckoExtractor", "⏱️ Ana sayfada süre doldu, tespit edilen iç player iframe'ine doğrudan geçiliyor (" + this.this$0.iframeHopCount + "/2): " + str);
                GhostGeckoExtractor ghostGeckoExtractor = this.this$0;
                ghostGeckoExtractor.loadUrlInSession(str, ghostGeckoExtractor.pendingChildIframeHeaders);
                GhostGeckoExtractor$timeoutRunnable$1 ghostGeckoExtractor$timeoutRunnable$1 = this;
                this.this$0.mainHandler.removeCallbacks(ghostGeckoExtractor$timeoutRunnable$1);
                this.this$0.mainHandler.postDelayed(ghostGeckoExtractor$timeoutRunnable$1, Cea608Decoder.MIN_DATA_CHANNEL_TIMEOUT_MS);
            }
        };
        this.followUpChildIframeRunnable = new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                GhostGeckoExtractor.followUpChildIframeRunnable$lambda$0(this.f$0);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit extensionListener$lambda$0(GhostGeckoExtractor ghostGeckoExtractor, JSONObject json) {
        Intrinsics.checkNotNullParameter(json, "json");
        ghostGeckoExtractor.handleExtensionEvent(json);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void followUpChildIframeRunnable$lambda$0(GhostGeckoExtractor ghostGeckoExtractor) {
        String str;
        if (ghostGeckoExtractor.isFinished.get() || ghostGeckoExtractor.iframeHopCount >= 2 || (str = ghostGeckoExtractor.pendingChildIframeUrl) == null || ghostGeckoExtractor.visitedIframeUrls.contains(str)) {
            return;
        }
        ghostGeckoExtractor.visitedIframeUrls.add(str);
        int i = ghostGeckoExtractor.iframeHopCount + 1;
        ghostGeckoExtractor.iframeHopCount = i;
        ghostGeckoExtractor.pendingChildIframeUrl = null;
        Log.d(TAG, "🎯 İç player iframe'ine doğrudan geçiş yapılıyor (" + i + "/2): " + StringsKt.take(str, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
        Function1<? super String, Unit> function1 = ghostGeckoExtractor.onProgressCallback;
        if (function1 != null) {
            function1.invoke("Oynatıcı katmanı açılıyor...");
        }
        ghostGeckoExtractor.loadUrlInSession(str, ghostGeckoExtractor.pendingChildIframeHeaders);
        ghostGeckoExtractor.mainHandler.removeCallbacks(ghostGeckoExtractor.timeoutRunnable);
        ghostGeckoExtractor.mainHandler.postDelayed(ghostGeckoExtractor.timeoutRunnable, Cea608Decoder.MIN_DATA_CHANNEL_TIMEOUT_MS);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ boolean startExtraction$default(GhostGeckoExtractor ghostGeckoExtractor, String str, Map map, Function1 function1, Function1 function2, int i, Object obj) {
        if ((i & 4) != 0) {
            function1 = null;
        }
        return ghostGeckoExtractor.startExtraction(str, map, function1, function2);
    }

    public final boolean startExtraction(final String url, final Map<String, String> initialHeaders, final Function1<? super String, Unit> onProgress, final Function1<? super IframeVideoExtractor.ExtractionResult, Unit> onResult) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        Intrinsics.checkNotNullParameter(onResult, "onResult");
        this.initialTargetUrl = url;
        this.currentActiveUrl = url;
        this.onProgressCallback = onProgress;
        this.onResultCallback = onResult;
        this.visitedIframeUrls.add(url);
        synchronized (this.detectedSubtitles) {
            this.detectedSubtitles.clear();
            Unit unit = Unit.INSTANCE;
        }
        GhostGeckoRuntimeManager.INSTANCE.resetExtensionSession();
        if (this.extractorModeAcquired.compareAndSet(false, true)) {
            GhostGeckoRuntimeManager.INSTANCE.setAggressiveExtractorMode(true);
        }
        GhostGeckoRuntimeManager.INSTANCE.registerListener(this.extensionListener);
        return GhostGeckoRuntimeManager.INSTANCE.withExtensionReady(this.context, new Function2() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return GhostGeckoExtractor.startExtraction$lambda$1(this.f$0, onProgress, url, initialHeaders, onResult, (GeckoRuntime) obj, (WebExtension) obj2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit startExtraction$lambda$1(final GhostGeckoExtractor ghostGeckoExtractor, final Function1 function1, final String str, final Map map, final Function1 function2, final GeckoRuntime runtime, final WebExtension webExtension) {
        Intrinsics.checkNotNullParameter(runtime, "runtime");
        ghostGeckoExtractor.mainHandler.post(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                GhostGeckoExtractor.startExtraction$lambda$1$0(this.f$0, webExtension, runtime, function1, str, map, function2);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startExtraction$lambda$1$0(GhostGeckoExtractor ghostGeckoExtractor, WebExtension webExtension, GeckoRuntime geckoRuntime, Function1 function1, String str, Map map, Function1 function2) {
        if (ghostGeckoExtractor.isFinished.get()) {
            return;
        }
        try {
            GeckoSessionSettings geckoSessionSettingsBuild = new GeckoSessionSettings.Builder().usePrivateMode(false).userAgentMode(0).suspendMediaWhenInactive(false).build();
            Intrinsics.checkNotNullExpressionValue(geckoSessionSettingsBuild, "build(...)");
            GeckoSession geckoSession = new GeckoSession(geckoSessionSettingsBuild);
            geckoSession.getSettings().setUseTrackingProtection(false);
            ghostGeckoExtractor.setupSessionDelegates(geckoSession);
            GhostGeckoRuntimeManager.INSTANCE.attachSessionExtensionDelegate(webExtension);
            geckoSession.open(geckoRuntime);
            ghostGeckoExtractor.geckoSession = geckoSession;
            GeckoView geckoView = new GeckoView(ghostGeckoExtractor.context);
            geckoView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            geckoView.setVisibility(0);
            geckoView.setAlpha(0.005f);
            geckoView.setTranslationZ(-1.0f);
            geckoView.setClickable(false);
            geckoView.setFocusable(false);
            geckoView.setFocusableInTouchMode(false);
            geckoView.setSession(geckoSession);
            ghostGeckoExtractor.parentView.addView(geckoView, 0);
            ghostGeckoExtractor.geckoView = geckoView;
            if (function1 != null) {
                function1.invoke("Hayalet tarayıcı (Firefox Gecko) bağlanıyor...");
            }
            ghostGeckoExtractor.loadUrlInSession(str, map);
            ghostGeckoExtractor.mainHandler.removeCallbacks(ghostGeckoExtractor.timeoutRunnable);
            ghostGeckoExtractor.mainHandler.postDelayed(ghostGeckoExtractor.timeoutRunnable, 60000L);
        } catch (Throwable th) {
            Log.e(TAG, "GeckoSession başlatma hatası: " + th.getMessage(), th);
            if (ghostGeckoExtractor.isFinished.compareAndSet(false, true)) {
                ghostGeckoExtractor.cleanup();
                function2.invoke(new IframeVideoExtractor.ExtractionResult.Error("Gecko başlatılamadı: " + th.getMessage()));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void loadUrlInSession(String targetUrl, Map<String, String> headers) {
        GeckoSession geckoSession = this.geckoSession;
        if (geckoSession == null) {
            return;
        }
        this.currentActiveUrl = targetUrl;
        GhostGeckoRuntimeManager.INSTANCE.attachSessionExtensionDelegate(null);
        String str = headers.get(HttpHeaders.REFERER);
        if (str == null) {
            str = headers.get("referer");
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<String, String> entry : headers.entrySet()) {
            String key = entry.getKey();
            if (!StringsKt.equals(key, HttpHeaders.HOST, true) && !StringsKt.equals(key, "User-Agent", true) && !StringsKt.equals(key, HttpHeaders.REFERER, true)) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        LinkedHashMap linkedHashMap2 = linkedHashMap;
        Log.d(TAG, "🌐 GeckoSession sayfa yükleniyor: " + targetUrl + " (referer=" + str + ", headers=" + linkedHashMap2.keySet() + ")");
        GeckoSession.Loader loaderAdditionalHeaders = new GeckoSession.Loader().uri(targetUrl).headerFilter(2).additionalHeaders(linkedHashMap2);
        Intrinsics.checkNotNullExpressionValue(loaderAdditionalHeaders, "additionalHeaders(...)");
        String str2 = str;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            loaderAdditionalHeaders.referrer(str);
        }
        geckoSession.load(loaderAdditionalHeaders);
    }

    private final void setupSessionDelegates(GeckoSession session) {
        session.setProgressDelegate(new GeckoSession.ProgressDelegate() { // from class: com.gunes.tv.GhostGeckoExtractor.setupSessionDelegates.1
            @Override // org.mozilla.geckoview.GeckoSession.ProgressDelegate
            public void onPageStart(GeckoSession session2, String url) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(url, "url");
                Log.d(GhostGeckoExtractor.TAG, "⏳ Gecko onPageStart: " + StringsKt.take(url, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
            }

            @Override // org.mozilla.geckoview.GeckoSession.ProgressDelegate
            public void onPageStop(GeckoSession session2, boolean success) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Log.d(GhostGeckoExtractor.TAG, "🏁 Gecko onPageStop (success=" + success + "): " + StringsKt.take(GhostGeckoExtractor.this.currentActiveUrl, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
            }
        });
        session.setPermissionDelegate(new GeckoSession.PermissionDelegate() { // from class: com.gunes.tv.GhostGeckoExtractor.setupSessionDelegates.2
            @Override // org.mozilla.geckoview.GeckoSession.PermissionDelegate
            public GeckoResult<Integer> onContentPermissionRequest(GeckoSession session2, GeckoSession.PermissionDelegate.ContentPermission perm) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(perm, "perm");
                if (perm.permission == 4 || perm.permission == 5 || perm.permission == 6) {
                    return GeckoResult.fromValue(1);
                }
                return GeckoResult.fromValue(2);
            }
        });
        session.setNavigationDelegate(new GeckoSession.NavigationDelegate() { // from class: com.gunes.tv.GhostGeckoExtractor.setupSessionDelegates.3
            @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
            public /* bridge */ /* synthetic */ void onLocationChange(GeckoSession geckoSession, String str, List list, Boolean bool) {
                onLocationChange(geckoSession, str, (List<GeckoSession.PermissionDelegate.ContentPermission>) list, bool.booleanValue());
            }

            public void onLocationChange(GeckoSession session2, String url, List<GeckoSession.PermissionDelegate.ContentPermission> perms, boolean hasUserGesture) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(perms, "perms");
                String str = url;
                if (str == null || StringsKt.isBlank(str) || Intrinsics.areEqual(url, "about:blank")) {
                    return;
                }
                Log.d(GhostGeckoExtractor.TAG, "📍 Gecko onLocationChange: " + StringsKt.take(url, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
            }

            @Override // org.mozilla.geckoview.GeckoSession.NavigationDelegate
            public GeckoResult<AllowOrDeny> onLoadRequest(GeckoSession session2, GeckoSession.NavigationDelegate.LoadRequest request) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(request, "request");
                String str = request.uri;
                if (str == null) {
                    return GeckoResult.fromValue(AllowOrDeny.ALLOW);
                }
                String lowerCase = str.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (request.target == 2) {
                    Log.d(GhostGeckoExtractor.TAG, "🚫 Gecko popup sekme engellendi: " + StringsKt.take(str, 120));
                    return GeckoResult.fromValue(AllowOrDeny.DENY);
                }
                String str2 = lowerCase;
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "/404", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "adtrafficquality.google", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "doubleclick.net", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "exoclick", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "popads", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "adsterra", false, 2, (Object) null)) {
                    Log.d(GhostGeckoExtractor.TAG, "🚫 Gecko şüpheli yönlendirme engellendi: " + StringsKt.take(str, 120));
                    return GeckoResult.fromValue(AllowOrDeny.DENY);
                }
                if (!StringsKt.startsWith(str, "http://", true) && !StringsKt.startsWith(str, "https://", true) && !StringsKt.startsWith(str, "blob:", true) && !StringsKt.startsWith(str, "about:", true)) {
                    return GeckoResult.fromValue(AllowOrDeny.DENY);
                }
                return GeckoResult.fromValue(AllowOrDeny.ALLOW);
            }
        });
        session.setMediaSessionDelegate(new MediaSession.Delegate() { // from class: com.gunes.tv.GhostGeckoExtractor.setupSessionDelegates.4
            @Override // org.mozilla.geckoview.MediaSession.Delegate
            public void onActivated(GeckoSession session2, MediaSession mediaSession) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(mediaSession, "mediaSession");
                GhostGeckoRuntimeManager.notifyMediaSessionActive$default(GhostGeckoRuntimeManager.INSTANCE, GhostGeckoExtractor.this.currentActiveUrl, 0, 2, null);
            }

            @Override // org.mozilla.geckoview.MediaSession.Delegate
            public void onPlay(GeckoSession session2, MediaSession mediaSession) {
                Intrinsics.checkNotNullParameter(session2, "session");
                Intrinsics.checkNotNullParameter(mediaSession, "mediaSession");
                GhostGeckoRuntimeManager.notifyMediaSessionActive$default(GhostGeckoRuntimeManager.INSTANCE, GhostGeckoExtractor.this.currentActiveUrl, 0, 2, null);
            }
        });
    }

    private final void handleExtensionEvent(JSONObject json) {
        String strOptString;
        int i;
        List list;
        if (this.isFinished.get() || (strOptString = json.optString("type")) == null) {
            return;
        }
        int i2 = 2;
        boolean z = true;
        int i3 = 0;
        switch (strOptString) {
            case "subtitle_found":
                String strOptString2 = json.optString(ImagesContract.URL);
                Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                final String string = StringsKt.trim((CharSequence) strOptString2).toString();
                String strOptString3 = json.optString("lang");
                Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                String string2 = StringsKt.trim((CharSequence) strOptString3).toString();
                String strOptString4 = json.optString(Constants.ScionAnalytics.PARAM_LABEL);
                Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                String string3 = StringsKt.trim((CharSequence) strOptString4).toString();
                if (StringsKt.startsWith$default(string, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                    synchronized (this.detectedSubtitles) {
                        UnifiedNetworkInterceptor unifiedNetworkInterceptor = UnifiedNetworkInterceptor.INSTANCE;
                        List<IframeVideoExtractor.ExtractedSubtitle> list2 = this.detectedSubtitles;
                        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                        Iterator<T> it = list2.iterator();
                        while (it.hasNext()) {
                            arrayList.add(((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl());
                        }
                        if (unifiedNetworkInterceptor.isTruncatedPrefixOfExisting(string, arrayList)) {
                            return;
                        }
                        CollectionsKt.removeAll((List) this.detectedSubtitles, new Function1() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda3
                            @Override // kotlin.jvm.functions.Function1
                            public final Object invoke(Object obj) {
                                return Boolean.valueOf(GhostGeckoExtractor.handleExtensionEvent$lambda$0$1(string, (IframeVideoExtractor.ExtractedSubtitle) obj));
                            }
                        });
                        Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(string, string3, string2);
                        String strComponent1 = pairGuessSubtitleLanguage.component1();
                        String strComponent2 = pairGuessSubtitleLanguage.component2();
                        if (!StringsKt.isBlank(string3) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string3)) {
                            strComponent2 = IframeVideoExtractorNavigationKt.unescapeUnicode(string3);
                        }
                        String str = strComponent2;
                        Iterator<IframeVideoExtractor.ExtractedSubtitle> it2 = this.detectedSubtitles.iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                i3 = -1;
                            } else if (!StringsKt.equals(it2.next().getUrl(), string, true)) {
                                i3++;
                            }
                        }
                        if (i3 >= 0) {
                            IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = this.detectedSubtitles.get(i3);
                            if ((IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(extractedSubtitle.getLabel()) || Intrinsics.areEqual(extractedSubtitle.getLabel(), "Bilinmeyen")) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(str) && !Intrinsics.areEqual(str, "Bilinmeyen")) {
                                this.detectedSubtitles.set(i3, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle, null, str, strComponent1, 1, null));
                                Log.d(TAG, "📝 Gecko altyazı güncellendi: " + str + " (" + string + ")");
                            }
                            Unit unit = Unit.INSTANCE;
                        } else {
                            this.detectedSubtitles.add(new IframeVideoExtractor.ExtractedSubtitle(string, str, strComponent1));
                            Integer.valueOf(Log.d(TAG, "📝 Gecko altyazı yakalandı: " + str + " (" + string + ")"));
                        }
                        return;
                    }
                }
                return;
            case "tap_target":
                final float fOptDouble = (float) json.optDouble("x", -1.0d);
                final float fOptDouble2 = (float) json.optDouble("y", -1.0d);
                final float fCoerceAtLeast = RangesKt.coerceAtLeast((float) json.optDouble("vw", 1.0d), 1.0f);
                final float fCoerceAtLeast2 = RangesKt.coerceAtLeast((float) json.optDouble("vh", 1.0d), 1.0f);
                final String strOptString5 = json.optString("reason");
                if (fOptDouble <= 0.0f || fOptDouble2 <= 0.0f) {
                    return;
                }
                this.mainHandler.post(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda5
                    @Override // java.lang.Runnable
                    public final void run() {
                        GhostGeckoExtractor.handleExtensionEvent$lambda$5(this.f$0, fOptDouble, fOptDouble2, fCoerceAtLeast, fCoerceAtLeast2, strOptString5);
                    }
                });
                return;
            case "media_found":
                String strOptString6 = json.optString(ImagesContract.URL);
                Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
                String strSanitizeAndNormalizeMediaUrl = UnifiedNetworkInterceptor.INSTANCE.sanitizeAndNormalizeMediaUrl(StringsKt.trim((CharSequence) strOptString6).toString());
                if (strSanitizeAndNormalizeMediaUrl == null) {
                    return;
                }
                String strOptString7 = json.optString("format", "HLS");
                Intrinsics.checkNotNullExpressionValue(strOptString7, "optString(...)");
                String upperCase = strOptString7.toUpperCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                MediaSourceType mediaSourceType = Intrinsics.areEqual(upperCase, "DASH") ? MediaSourceType.DASH : Intrinsics.areEqual(upperCase, "PROGRESSIVE") ? MediaSourceType.PROGRESSIVE : MediaSourceType.HLS;
                JSONObject jSONObjectOptJSONObject = json.optJSONObject("headers");
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                if (jSONObjectOptJSONObject != null) {
                    Iterator<String> itKeys = jSONObjectOptJSONObject.keys();
                    while (itKeys.hasNext()) {
                        String next = itKeys.next();
                        String strOptString8 = jSONObjectOptJSONObject.optString(next);
                        Intrinsics.checkNotNull(next);
                        if (!StringsKt.isBlank(next)) {
                            Intrinsics.checkNotNull(strOptString8);
                            if (!StringsKt.isBlank(strOptString8) && !StringsKt.equals(next, HttpHeaders.HOST, true) && !StringsKt.equals(next, "Connection", true) && !StringsKt.equals(next, "Content-Length", true) && !StringsKt.equals(next, HttpHeaders.TRANSFER_ENCODING, true) && !StringsKt.equals(next, HttpHeaders.UPGRADE, true)) {
                                linkedHashMap.put(next, strOptString8);
                            }
                        }
                    }
                }
                String strOptString9 = json.optString("frameUrl");
                Intrinsics.checkNotNull(strOptString9);
                if (!StringsKt.startsWith$default(strOptString9, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                    strOptString9 = null;
                }
                String strOptString10 = json.optString("pageUrl");
                Intrinsics.checkNotNull(strOptString10);
                if (!StringsKt.startsWith$default(strOptString10, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                    strOptString10 = null;
                }
                if (strOptString10 == null) {
                    strOptString10 = this.currentActiveUrl;
                }
                String str2 = (String) linkedHashMap.get(HttpHeaders.REFERER);
                if (str2 != null || (str2 = (String) linkedHashMap.get("referer")) != null) {
                    strOptString10 = str2;
                } else if (strOptString9 != null) {
                    strOptString10 = strOptString9;
                }
                if (!StringsKt.isBlank(strOptString10)) {
                    String strExtractOrigin = extractOrigin(strOptString10);
                    if (strExtractOrigin != null && strOptString9 != null) {
                        strOptString10 = strExtractOrigin + "/";
                    }
                    linkedHashMap.put(HttpHeaders.REFERER, strOptString10);
                    if (strExtractOrigin != null && !linkedHashMap.containsKey(HttpHeaders.ORIGIN)) {
                        linkedHashMap.put(HttpHeaders.ORIGIN, strExtractOrigin);
                    }
                }
                if (!linkedHashMap.containsKey("User-Agent")) {
                    linkedHashMap.put("User-Agent", BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent());
                }
                JSONArray jSONArrayOptJSONArray = json.optJSONArray("subtitles");
                if (jSONArrayOptJSONArray != null) {
                    int length = jSONArrayOptJSONArray.length();
                    int i4 = 0;
                    while (i4 < length) {
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i4);
                        if (jSONObjectOptJSONObject2 != null) {
                            String strOptString11 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                            String strOptString12 = jSONObjectOptJSONObject2.optString(Constants.ScionAnalytics.PARAM_LABEL);
                            String strOptString13 = jSONObjectOptJSONObject2.optString("lang");
                            Intrinsics.checkNotNull(strOptString11);
                            if (StringsKt.startsWith$default(strOptString11, ProxyConfig.MATCH_HTTP, false, i2, (Object) null)) {
                                Pair<String, String> pairGuessSubtitleLanguage2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strOptString11, strOptString12, strOptString13);
                                String strComponent3 = pairGuessSubtitleLanguage2.component1();
                                String strComponent4 = pairGuessSubtitleLanguage2.component2();
                                Intrinsics.checkNotNull(strOptString12);
                                if (!StringsKt.isBlank(strOptString12) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(strOptString12)) {
                                    strComponent4 = IframeVideoExtractorNavigationKt.unescapeUnicode(strOptString12);
                                }
                                synchronized (this.detectedSubtitles) {
                                    Iterator<IframeVideoExtractor.ExtractedSubtitle> it3 = this.detectedSubtitles.iterator();
                                    int i5 = 0;
                                    while (true) {
                                        if (!it3.hasNext()) {
                                            i = -1;
                                        } else if (StringsKt.equals(it3.next().getUrl(), strOptString11, z)) {
                                            i = i5;
                                        } else {
                                            i5++;
                                        }
                                    }
                                    if (i >= 0) {
                                        IframeVideoExtractor.ExtractedSubtitle extractedSubtitle2 = this.detectedSubtitles.get(i);
                                        if ((IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(extractedSubtitle2.getLabel()) || Intrinsics.areEqual(extractedSubtitle2.getLabel(), "Bilinmeyen")) && !IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(strComponent4) && !Intrinsics.areEqual(strComponent4, "Bilinmeyen")) {
                                            String str3 = strComponent4;
                                            this.detectedSubtitles.set(i, IframeVideoExtractor.ExtractedSubtitle.copy$default(extractedSubtitle2, null, str3, strComponent3, 1, null));
                                            Log.d(TAG, "📝 Gecko altyazı güncellendi (payload): " + str3 + " (" + strOptString11 + ")");
                                        }
                                        Unit unit2 = Unit.INSTANCE;
                                    } else {
                                        String str4 = strComponent4;
                                        this.detectedSubtitles.add(new IframeVideoExtractor.ExtractedSubtitle(strOptString11, str4, strComponent3));
                                        Integer.valueOf(Log.d(TAG, "📝 Gecko altyazı yakalandı (payload): " + str4 + " (" + strOptString11 + ")"));
                                    }
                                }
                            } else {
                                continue;
                            }
                        }
                        i4++;
                        i2 = 2;
                        z = true;
                    }
                }
                String strOptString14 = json.optString("source");
                Intrinsics.checkNotNull(strOptString14);
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new AnonymousClass5(strSanitizeAndNormalizeMediaUrl, linkedHashMap, this, strOptString14, StringsKt.startsWith$default(strOptString14, "passive_script", false, 2, (Object) null) || StringsKt.startsWith$default(strOptString14, "unpacked_script", false, 2, (Object) null), mediaSourceType, null), 3, null);
                return;
            case "iframe_detected":
                String strOptString15 = json.optString(ImagesContract.URL);
                Intrinsics.checkNotNullExpressionValue(strOptString15, "optString(...)");
                String string4 = StringsKt.trim((CharSequence) strOptString15).toString();
                String strOptString16 = json.optString("parentUrl");
                Intrinsics.checkNotNullExpressionValue(strOptString16, "optString(...)");
                String string5 = StringsKt.trim((CharSequence) strOptString16).toString();
                if (StringsKt.isBlank(string5)) {
                    string5 = this.currentActiveUrl;
                }
                String str5 = string5;
                String strOptString17 = json.optString("source");
                if (!StringsKt.startsWith$default(string4, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) || isIgnoredIframe(string4) || this.visitedIframeUrls.contains(string4)) {
                    return;
                }
                String str6 = this.pendingChildIframeUrl;
                if (str6 == null || shouldPreferIframeCandidate(string4, str6)) {
                    Log.d(TAG, "🖼️ Gecko iç iframe tespit etti (" + strOptString17 + "): " + StringsKt.take(string4, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
                    Pair[] pairArr = new Pair[2];
                    pairArr[0] = TuplesKt.to(HttpHeaders.REFERER, str5);
                    String strExtractOrigin2 = extractOrigin(str5);
                    if (strExtractOrigin2 != null) {
                        str5 = strExtractOrigin2;
                    }
                    pairArr[1] = TuplesKt.to(HttpHeaders.ORIGIN, str5);
                    Map<String, String> mapMapOf = MapsKt.mapOf(pairArr);
                    this.pendingChildIframeUrl = string4;
                    this.pendingChildIframeHeaders = mapMapOf;
                    final ResolvedStreamCandidate resolvedStreamCandidateTryResolveNativeSync = IframeResolverPipeline.INSTANCE.tryResolveNativeSync(string4, mapMapOf);
                    if (resolvedStreamCandidateTryResolveNativeSync == null || StringsKt.isBlank(resolvedStreamCandidateTryResolveNativeSync.getStreamUrl())) {
                        this.mainHandler.removeCallbacks(this.followUpChildIframeRunnable);
                        this.mainHandler.postDelayed(this.followUpChildIframeRunnable, FOLLOW_UP_IFRAME_DELAY_MS);
                        return;
                    }
                    Log.i(TAG, "⚡ [GhostGecko] İç iframe yerel çözücü (" + resolvedStreamCandidateTryResolveNativeSync.getResolverId() + ") ile çözüldü: " + StringsKt.take(resolvedStreamCandidateTryResolveNativeSync.getStreamUrl(), 120));
                    if (this.isFinished.compareAndSet(false, true)) {
                        List<IframeVideoExtractor.ExtractedSubtitle> subtitles = resolvedStreamCandidateTryResolveNativeSync.getSubtitles();
                        synchronized (this.detectedSubtitles) {
                            list = CollectionsKt.toList(this.detectedSubtitles);
                        }
                        List listPlus = CollectionsKt.plus((Collection) subtitles, (Iterable) list);
                        HashSet hashSet = new HashSet();
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj : listPlus) {
                            String lowerCase = ((IframeVideoExtractor.ExtractedSubtitle) obj).getUrl().toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            if (hashSet.add(lowerCase)) {
                                arrayList2.add(obj);
                            }
                        }
                        final ArrayList arrayList3 = arrayList2;
                        this.mainHandler.post(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda4
                            @Override // java.lang.Runnable
                            public final void run() {
                                GhostGeckoExtractor.handleExtensionEvent$lambda$4(this.f$0, resolvedStreamCandidateTryResolveNativeSync, arrayList3);
                            }
                        });
                        return;
                    }
                    return;
                }
                return;
            default:
                return;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean handleExtensionEvent$lambda$0$1(String str, IframeVideoExtractor.ExtractedSubtitle it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return UnifiedNetworkInterceptor.INSTANCE.isMoreCompleteVersionOf(str, it.getUrl());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleExtensionEvent$lambda$4(GhostGeckoExtractor ghostGeckoExtractor, ResolvedStreamCandidate resolvedStreamCandidate, List list) {
        ghostGeckoExtractor.cleanup();
        Function1<? super IframeVideoExtractor.ExtractionResult, Unit> function1 = ghostGeckoExtractor.onResultCallback;
        if (function1 != null) {
            function1.invoke(new IframeVideoExtractor.ExtractionResult.Success(resolvedStreamCandidate.getStreamUrl(), resolvedStreamCandidate.getHeaders(), resolvedStreamCandidate.getDetectedReferer(), resolvedStreamCandidate.getDetectedFormat(), list));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleExtensionEvent$lambda$5(GhostGeckoExtractor ghostGeckoExtractor, float f, float f2, float f3, float f4, String str) {
        Intrinsics.checkNotNull(str);
        ghostGeckoExtractor.dispatchHardwareTapOnGeckoView(f, f2, f3, f4, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleExtensionEvent$finishWithResult(final GhostGeckoExtractor ghostGeckoExtractor, final String str, final Map<String, String> map, final MediaSourceType mediaSourceType, final List<IframeVideoExtractor.ExtractedSubtitle> list, String str2) {
        if (ghostGeckoExtractor.isFinished.compareAndSet(false, true)) {
            Runnable runnable = ghostGeckoExtractor.pendingPassiveCandidateRunnable;
            if (runnable != null) {
                ghostGeckoExtractor.mainHandler.removeCallbacks(runnable);
            }
            ghostGeckoExtractor.pendingPassiveCandidateRunnable = null;
            Log.i(TAG, "✅ [GhostGecko] Medya akışı yakalandı (" + str2 + "): " + StringsKt.take(str, 160) + " (Altyazı: " + list.size() + ")");
            ghostGeckoExtractor.mainHandler.post(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    GhostGeckoExtractor.handleExtensionEvent$finishWithResult$lambda$10(this.f$0, str, map, mediaSourceType, list);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleExtensionEvent$finishWithResult$lambda$10(GhostGeckoExtractor ghostGeckoExtractor, String str, Map map, MediaSourceType mediaSourceType, List list) {
        ghostGeckoExtractor.cleanup();
        Function1<? super IframeVideoExtractor.ExtractionResult, Unit> function1 = ghostGeckoExtractor.onResultCallback;
        if (function1 != null) {
            function1.invoke(new IframeVideoExtractor.ExtractionResult.Success(str, map, (String) map.get(HttpHeaders.REFERER), mediaSourceType, list));
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.GhostGeckoExtractor$handleExtensionEvent$5, reason: invalid class name */
    /* JADX INFO: compiled from: GhostGeckoExtractor.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.GhostGeckoExtractor$handleExtensionEvent$5", f = "GhostGeckoExtractor.kt", i = {}, l = {1003}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MediaSourceType $detectedFormat;
        final /* synthetic */ Map<String, String> $headersMap;
        final /* synthetic */ boolean $isPassiveGuess;
        final /* synthetic */ String $mediaUrl;
        final /* synthetic */ String $source;
        int label;
        final /* synthetic */ GhostGeckoExtractor this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass5(String str, Map<String, String> map, GhostGeckoExtractor ghostGeckoExtractor, String str2, boolean z, MediaSourceType mediaSourceType, Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
            this.$mediaUrl = str;
            this.$headersMap = map;
            this.this$0 = ghostGeckoExtractor;
            this.$source = str2;
            this.$isPassiveGuess = z;
            this.$detectedFormat = mediaSourceType;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass5(this.$mediaUrl, this.$headersMap, this.this$0, this.$source, this.$isPassiveGuess, this.$detectedFormat, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = StreamProbeValidator.INSTANCE.probeStream(this.$mediaUrl, this.$headersMap, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            final StreamProbeValidator.ValidationResult validationResult = (StreamProbeValidator.ValidationResult) obj;
            Handler handler = this.this$0.mainHandler;
            final GhostGeckoExtractor ghostGeckoExtractor = this.this$0;
            final String str = this.$mediaUrl;
            final String str2 = this.$source;
            final boolean z = this.$isPassiveGuess;
            final Map<String, String> map = this.$headersMap;
            final MediaSourceType mediaSourceType = this.$detectedFormat;
            handler.post(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    GhostGeckoExtractor.AnonymousClass5.invokeSuspend$lambda$0(ghostGeckoExtractor, validationResult, str, str2, z, map, mediaSourceType);
                }
            });
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0(final GhostGeckoExtractor ghostGeckoExtractor, StreamProbeValidator.ValidationResult validationResult, final String str, final String str2, boolean z, final Map map, final MediaSourceType mediaSourceType) {
            List list;
            List list2;
            List list3;
            if (ghostGeckoExtractor.isFinished.get()) {
                return;
            }
            if (validationResult instanceof StreamProbeValidator.ValidationResult.ValidLive) {
                StreamProbeValidator.ValidationResult.ValidLive validLive = (StreamProbeValidator.ValidationResult.ValidLive) validationResult;
                Log.i(GhostGeckoExtractor.TAG, "⚡ [Fast-Track] Canlı TV doğrulandı (" + validLive.getDetails() + ") -> Anında başlatılıyor: " + StringsKt.take(str, 120));
                synchronized (ghostGeckoExtractor.detectedSubtitles) {
                    list3 = CollectionsKt.toList(ghostGeckoExtractor.detectedSubtitles);
                }
                GhostGeckoExtractor.handleExtensionEvent$finishWithResult(ghostGeckoExtractor, str, map, mediaSourceType, list3, str2 + " [FastLive: " + validLive.getDetails() + "]");
                return;
            }
            if (validationResult instanceof StreamProbeValidator.ValidationResult.ValidVod) {
                StreamProbeValidator.ValidationResult.ValidVod validVod = (StreamProbeValidator.ValidationResult.ValidVod) validationResult;
                Log.i(GhostGeckoExtractor.TAG, "⚡ [Fast-Track] Dizi/Film VOD doğrulandı (" + validVod.getDetails() + ") -> Anında başlatılıyor: " + StringsKt.take(str, 120));
                synchronized (ghostGeckoExtractor.detectedSubtitles) {
                    list2 = CollectionsKt.toList(ghostGeckoExtractor.detectedSubtitles);
                }
                GhostGeckoExtractor.handleExtensionEvent$finishWithResult(ghostGeckoExtractor, str, map, mediaSourceType, list2, str2 + " [FastVod: " + validVod.getDetails() + "]");
                return;
            }
            if (validationResult instanceof StreamProbeValidator.ValidationResult.Invalid) {
                Log.w(GhostGeckoExtractor.TAG, "🚫 [Probe Reddedildi] " + ((StreamProbeValidator.ValidationResult.Invalid) validationResult).getReason() + ": " + StringsKt.take(str, 120));
                return;
            }
            if (!(validationResult instanceof StreamProbeValidator.ValidationResult.Indeterminate)) {
                throw new NoWhenBranchMatchedException();
            }
            if (!z) {
                synchronized (ghostGeckoExtractor.detectedSubtitles) {
                    list = CollectionsKt.toList(ghostGeckoExtractor.detectedSubtitles);
                }
                if (list.isEmpty()) {
                    ghostGeckoExtractor.mainHandler.postDelayed(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            GhostGeckoExtractor.AnonymousClass5.invokeSuspend$lambda$0$3(ghostGeckoExtractor, str2, str, map, mediaSourceType);
                        }
                    }, 350L);
                    return;
                } else {
                    Intrinsics.checkNotNull(str2);
                    GhostGeckoExtractor.handleExtensionEvent$finishWithResult(ghostGeckoExtractor, str, map, mediaSourceType, list, str2);
                    return;
                }
            }
            if (ghostGeckoExtractor.pendingPassiveCandidateRunnable != null || ghostGeckoExtractor.isFinished.get()) {
                return;
            }
            Runnable runnable = new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    GhostGeckoExtractor.AnonymousClass5.invokeSuspend$lambda$0$4(ghostGeckoExtractor, str2, str, map, mediaSourceType);
                }
            };
            ghostGeckoExtractor.pendingPassiveCandidateRunnable = runnable;
            ghostGeckoExtractor.mainHandler.postDelayed(runnable, 1200L);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0$3(GhostGeckoExtractor ghostGeckoExtractor, String str, String str2, Map map, MediaSourceType mediaSourceType) {
            List list;
            synchronized (ghostGeckoExtractor.detectedSubtitles) {
                list = CollectionsKt.toList(ghostGeckoExtractor.detectedSubtitles);
            }
            Intrinsics.checkNotNull(str);
            GhostGeckoExtractor.handleExtensionEvent$finishWithResult(ghostGeckoExtractor, str2, map, mediaSourceType, list, str);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0$4(GhostGeckoExtractor ghostGeckoExtractor, String str, String str2, Map map, MediaSourceType mediaSourceType) {
            List list;
            if (ghostGeckoExtractor.isFinished.get()) {
                return;
            }
            synchronized (ghostGeckoExtractor.detectedSubtitles) {
                list = CollectionsKt.toList(ghostGeckoExtractor.detectedSubtitles);
            }
            GhostGeckoExtractor.handleExtensionEvent$finishWithResult(ghostGeckoExtractor, str2, map, mediaSourceType, list, str + " (fallback)");
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0026 A[PHI: r0
      0x0026: PHI (r0v27 java.lang.Integer) = (r0v4 java.lang.Integer), (r0v8 java.lang.Integer) binds: [B:12:0x0024, B:18:0x0040] A[DONT_GENERATE, DONT_INLINE]] */
    private final void dispatchHardwareTapOnGeckoView(float cssX, float cssY, float viewportW, float viewportH, final String reason) {
        final GeckoView geckoView;
        int iIntValue;
        int iIntValue2;
        if (this.isFinished.get() || (geckoView = this.geckoView) == null) {
            return;
        }
        Integer numValueOf = Integer.valueOf(geckoView.getWidth());
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            iIntValue = numValueOf.intValue();
        } else {
            numValueOf = Integer.valueOf(this.parentView.getWidth());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                iIntValue = 1280;
            }
        }
        Integer numValueOf2 = Integer.valueOf(geckoView.getHeight());
        if (numValueOf2.intValue() <= 0) {
            numValueOf2 = null;
        }
        if (numValueOf2 != null) {
            iIntValue2 = numValueOf2.intValue();
        } else {
            Integer numValueOf3 = Integer.valueOf(this.parentView.getHeight());
            Integer num = numValueOf3.intValue() > 0 ? numValueOf3 : null;
            iIntValue2 = num != null ? num.intValue() : 720;
        }
        float fRandom = RangesKt.random(new IntRange(-2, 2), Random.INSTANCE);
        float fRandom2 = RangesKt.random(new IntRange(-2, 2), Random.INSTANCE);
        final float fCoerceIn = RangesKt.coerceIn(((cssX / viewportW) * iIntValue) + fRandom, 10.0f, iIntValue - 10);
        final float fCoerceIn2 = RangesKt.coerceIn(((cssY / viewportH) * iIntValue2) + fRandom2, 10.0f, iIntValue2 - 10);
        final long jUptimeMillis = SystemClock.uptimeMillis();
        long jRandom = RangesKt.random(new LongRange(45L, 80L), Random.INSTANCE);
        MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 0, fCoerceIn, fCoerceIn2, 0);
        motionEventObtain.setSource(InputDeviceCompat.SOURCE_TOUCHSCREEN);
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoExtractor ghostGeckoExtractor = this;
            Result.m11376constructorimpl(Boolean.valueOf(geckoView.dispatchTouchEvent(motionEventObtain)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        motionEventObtain.recycle();
        this.mainHandler.postDelayed(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                GhostGeckoExtractor.dispatchHardwareTapOnGeckoView$lambda$5(this.f$0, jUptimeMillis, fCoerceIn, fCoerceIn2, reason, geckoView);
            }
        }, jRandom);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void dispatchHardwareTapOnGeckoView$lambda$5(GhostGeckoExtractor ghostGeckoExtractor, long j, float f, float f2, String str, GeckoView geckoView) {
        if (ghostGeckoExtractor.isFinished.get()) {
            return;
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(j, SystemClock.uptimeMillis(), 1, f, f2, 0);
        motionEventObtain.setSource(InputDeviceCompat.SOURCE_TOUCHSCREEN);
        try {
            Result.Companion companion = Result.INSTANCE;
            Result.m11376constructorimpl(Boolean.valueOf(geckoView.dispatchTouchEvent(motionEventObtain)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        motionEventObtain.recycle();
    }

    private final boolean shouldPreferIframeCandidate(String newUrl, String existingUrl) {
        return scorePlayerIframeUrl(newUrl) >= scorePlayerIframeUrl(existingUrl);
    }

    private final int scorePlayerIframeUrl(String url) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoExtractor ghostGeckoExtractor = this;
            String host = Uri.parse(this.initialTargetUrl).getHost();
            if (host == null) {
                host = "";
            }
            String lowerCase2 = host.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            objM11376constructorimpl = Result.m11376constructorimpl(lowerCase2);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = "";
        }
        String str = (String) objM11376constructorimpl;
        try {
            Result.Companion companion3 = Result.INSTANCE;
            GhostGeckoExtractor ghostGeckoExtractor2 = this;
            String host2 = Uri.parse(url).getHost();
            if (host2 == null) {
                host2 = "";
            }
            String lowerCase3 = host2.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
            objM11376constructorimpl2 = Result.m11376constructorimpl(lowerCase3);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        String str2 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl2) ? "" : objM11376constructorimpl2);
        int i = (StringsKt.isBlank(str2) || StringsKt.isBlank(str) || Intrinsics.areEqual(str2, str)) ? 10 : 50;
        String str3 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/vod/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "molystream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "rapidvid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "vidmoly", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "closeload", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "pilavyer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "dplayer", false, 2, (Object) null)) {
            i += 50;
        }
        return StringsKt.contains$default((CharSequence) str3, (CharSequence) "/player/", false, 2, (Object) null) ? i + 20 : i;
    }

    private final boolean isIgnoredIframe(String url) {
        Object objM11376constructorimpl;
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "google.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "googlesyndication", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "adtrafficquality.google", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/sodar/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "doubleclick", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "facebook.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "yandex", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "cloudflare.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "challenge-platform", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "about:blank", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/m.php", false, 2, (Object) null)) {
            String lowerCase2 = this.initialTargetUrl.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            if (!Intrinsics.areEqual(lowerCase, lowerCase2)) {
                String lowerCase3 = this.currentActiveUrl.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                if (!Intrinsics.areEqual(lowerCase, lowerCase3)) {
                    if (StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube.com/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "youtube-nocookie.com/embed", false, 2, (Object) null)) {
                        String lowerCase4 = this.initialTargetUrl.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                        if (!StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) "youtube.com", false, 2, (Object) null)) {
                            String lowerCase5 = this.initialTargetUrl.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                            if (!StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "youtu.be", false, 2, (Object) null)) {
                                return true;
                            }
                        }
                    }
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        GhostGeckoExtractor ghostGeckoExtractor = this;
                        objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(url));
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    Uri uri = (Uri) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                    if (uri != null) {
                        String path = uri.getPath();
                        if (path == null) {
                            path = "";
                        }
                        String query = uri.getQuery();
                        String str2 = query != null ? query : "";
                        if ((path.length() == 0 || Intrinsics.areEqual(path, "/")) && str2.length() == 0) {
                            return true;
                        }
                    }
                    return false;
                }
            }
        }
        return true;
    }

    private final String extractOrigin(String url) {
        Object objM11376constructorimpl;
        String str;
        String host;
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoExtractor ghostGeckoExtractor = this;
            Uri uri = Uri.parse(url);
            String scheme = uri.getScheme();
            if (scheme == null || StringsKt.isBlank(scheme) || (host = uri.getHost()) == null || StringsKt.isBlank(host)) {
                str = null;
            } else {
                str = uri.getScheme() + "://" + uri.getHost();
            }
            objM11376constructorimpl = Result.m11376constructorimpl(str);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    public final void release() {
        this.isFinished.set(true);
        this.mainHandler.post(new Runnable() { // from class: com.gunes.tv.GhostGeckoExtractor$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.cleanup();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cleanup() {
        Unit unit;
        Unit unit2;
        this.mainHandler.removeCallbacks(this.timeoutRunnable);
        this.mainHandler.removeCallbacks(this.followUpChildIframeRunnable);
        Runnable runnable = this.pendingPassiveCandidateRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
        }
        this.pendingPassiveCandidateRunnable = null;
        if (this.extractorModeAcquired.compareAndSet(true, false)) {
            GhostGeckoRuntimeManager.INSTANCE.setAggressiveExtractorMode(false);
        }
        GhostGeckoRuntimeManager.INSTANCE.unregisterListener(this.extensionListener);
        synchronized (this.detectedSubtitles) {
            this.detectedSubtitles.clear();
            Unit unit3 = Unit.INSTANCE;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoExtractor ghostGeckoExtractor = this;
            GeckoSession geckoSession = this.geckoSession;
            if (geckoSession != null) {
                geckoSession.stop();
            }
            GeckoSession geckoSession2 = this.geckoSession;
            if (geckoSession2 != null) {
                geckoSession2.close();
                unit2 = Unit.INSTANCE;
            } else {
                unit2 = null;
            }
            Result.m11376constructorimpl(unit2);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        this.geckoSession = null;
        try {
            Result.Companion companion3 = Result.INSTANCE;
            GhostGeckoExtractor ghostGeckoExtractor2 = this;
            GeckoView geckoView = this.geckoView;
            if (geckoView != null) {
                geckoView.releaseSession();
            }
            GeckoView geckoView2 = this.geckoView;
            ViewParent parent = geckoView2 != null ? geckoView2.getParent() : null;
            ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
            if (viewGroup != null) {
                viewGroup.removeView(this.geckoView);
                unit = Unit.INSTANCE;
            } else {
                unit = null;
            }
            Result.m11376constructorimpl(unit);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        this.geckoView = null;
    }
}
